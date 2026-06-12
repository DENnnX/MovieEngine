"""
豆瓣电影 Top250 爬虫
爬取电影名称、评分、导演、演员、类型、地区等信息
生成 MySQL INSERT 语句，导入 movie_engine 数据库

依赖: pip install requests beautifulsoup4 lxml
用法: python crawler.py > data.sql
"""

import requests
from bs4 import BeautifulSoup
import re
import time
import random
import sys
import os

# Windows 控制台默认 GBK，强制 UTF-8 输出
sys.stdout.reconfigure(encoding='utf-8')

HEADERS = {
    'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 '
                  '(KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
    'Referer': 'https://movie.douban.com/top250'
}

# 地区映射
REGION_MAP = {
    '中国大陆': '中国大陆', '中国香港': '中国香港', '中国台湾': '中国台湾',
    '美国': '美国', '日本': '日本', '韩国': '韩国', '英国': '英国',
    '法国': '法国', '德国': '德国', '意大利': '意大利', '印度': '印度',
    '加拿大': '加拿大', '澳大利亚': '澳大利亚', '西班牙': '西班牙',
}

# 类型映射（与数据库 t_genre 对应）
GENRE_MAP = {
    '动作': 1, '喜剧': 2, '剧情': 3, '科幻': 4, '恐怖': 5,
    '爱情': 6, '动画': 7, '悬疑': 8, '犯罪': 9, '奇幻': 10,
    '冒险': 11, '战争': 12, '历史': 13, '纪录片': 14, '家庭': 15,
}


def parse_info(info_text):
    """解析 info 文本，提取导演、演员、年份、地区、类型"""
    lines = [l.strip() for l in info_text.strip().split('\n') if l.strip()]

    director = ''
    actors = []
    region = ''
    genres = []

    for line in lines:
        # 导演行: "导演: 弗兰克·德拉邦特   主演: 蒂姆·罗宾斯..."
        if '导演:' in line or '导演：' in line:
            dir_match = re.search(r'导演:\s*([^/\n]+?)(?:\s{3}|$)', line)
            if not dir_match:
                dir_match = re.search(r'导演：\s*([^/\n]+?)(?:\s{3}|$)', line)
            if dir_match:
                director = dir_match.group(1).strip().rstrip('.')
            act_match = re.search(r'主演:\s*(.+?)(?:\s{3}|$)', line)
            if not act_match:
                act_match = re.search(r'主演：\s*(.+?)(?:\s{3}|$)', line)
            if act_match:
                actors = [a.strip().rstrip('.') for a in act_match.group(1).split('/') if a.strip()][:3]

        # 年份/地区/类型行: "1994 / 美国 / 犯罪 剧情"
        elif re.match(r'\d{4}', line):
            parts = [p.strip() for p in line.split('/')]
            if len(parts) >= 2:
                for p in parts:
                    p = p.strip()
                    if p in REGION_MAP:
                        region = p
                    elif p in GENRE_MAP:
                        genres.append(p)
                    # 多个类型用空格分隔
                    for g in p.split():
                        if g in GENRE_MAP and g not in genres:
                            genres.append(g)

    return director, actors, region, genres


def crawl_page(start):
    """爬取一页（25部电影）"""
    url = f'https://movie.douban.com/top250?start={start}&filter='
    resp = requests.get(url, headers=HEADERS, timeout=10)
    resp.encoding = 'utf-8'
    soup = BeautifulSoup(resp.text, 'lxml')

    movies = []
    items = soup.select('.item')

    for item in items:
        try:
            # 电影名称
            title_tag = item.select_one('.hd a .title')
            title = title_tag.text.strip() if title_tag else ''

            # 评分
            score_tag = item.select_one('.rating_num')
            score = score_tag.text.strip() if score_tag else '0'

            # 封面图
            img_tag = item.select_one('.pic img')
            cover = img_tag['src'] if img_tag else ''

            # 详细信息
            info_tag = item.select_one('.bd p:first-child')
            info_text = info_tag.text if info_tag else ''

            director, actors, region, genres = parse_info(info_text)

            # 简介（第二段 p）
            quote_tag = item.select_one('.inq')
            description = quote_tag.text.strip() if quote_tag else ''

            # 评语
            star_tag = item.select_one('.star span:last-child')
            rating_count_text = star_tag.text if star_tag else ''

            movies.append({
                'title': title,
                'score': float(score) if score else 0,
                'cover': cover,
                'director': director,
                'actors': actors,
                'region': region,
                'genres': genres,
                'description': description,
            })

        except Exception as e:
            print(f"-- 解析错误: {e}", flush=True)
            continue

    return movies


def escape_sql(s):
    """SQL 转义"""
    if s is None:
        return ''
    return s.replace("\\", "\\\\").replace("'", "\\'").replace('"', '\\"')


def generate_sql(all_movies):
    """生成 SQL INSERT 语句"""
    print("-- =============================================")
    print("-- 豆瓣 Top250 电影数据")
    print(f"-- 共 {len(all_movies)} 部电影")
    print("-- =============================================")
    print()
    print("USE movie_engine;")
    print()

    # 电影数据
    print("-- 电影数据")
    for i, m in enumerate(all_movies, 1):
        title = escape_sql(m['title'])
        cover = escape_sql(m['cover'])
        desc = escape_sql(m['description'])
        director = escape_sql(m['director'])
        region = escape_sql(m['region'])
        # 标记部分为 VIP 影片（Top 50 为 VIP）
        is_vip = 1 if i <= 50 else 0

        print(f"INSERT INTO t_movie (title, cover_url, description, director, region, "
              f"language, score, play_count, is_vip, status) VALUES "
              f"('{title}', '{cover}', '{desc}', '{director}', '{region}', "
              f"'汉语普通话', {m['score']}, {random.randint(1000, 500000)}, {is_vip}, 1);")

    print()

    # 电影-类型关联
    print("-- 电影-类型关联")
    for i, m in enumerate(all_movies, 1):
        for g in m['genres']:
            genre_id = GENRE_MAP.get(g)
            if genre_id:
                print(f"INSERT INTO t_movie_genre (movie_id, genre_id) VALUES ({i}, {genre_id});")

    print()

    # 主创数据（去重）
    print("-- 主创数据")
    all_directors = set()
    all_actors = set()
    for m in all_movies:
        if m['director']:
            all_directors.add(m['director'])
        for a in m['actors']:
            all_actors.add(a)

    celeb_id = 1
    celeb_map = {}  # name -> id

    for d in sorted(all_directors):
        print(f"INSERT INTO t_celebrity (id, name, gender) VALUES ({celeb_id}, '{escape_sql(d)}', 0);")
        celeb_map[d] = celeb_id
        celeb_id += 1

    for a in sorted(all_actors):
        if a not in celeb_map:
            print(f"INSERT INTO t_celebrity (id, name, gender) VALUES ({celeb_id}, '{escape_sql(a)}', 0);")
            celeb_map[a] = celeb_id
            celeb_id += 1

    print()

    # 电影-主创关联
    print("-- 电影-主创关联（导演）")
    for i, m in enumerate(all_movies, 1):
        if m['director'] and m['director'] in celeb_map:
            cid = celeb_map[m['director']]
            print(f"INSERT INTO t_movie_celebrity (movie_id, celebrity_id, role_type) VALUES ({i}, {cid}, 2);")

    print()
    print("-- 电影-主创关联（演员）")
    for i, m in enumerate(all_movies, 1):
        for a in m['actors']:
            if a in celeb_map:
                cid = celeb_map[a]
                print(f"INSERT INTO t_movie_celebrity (movie_id, celebrity_id, role_type, role_name) "
                      f"VALUES ({i}, {cid}, 1, '');")


def main():
    all_movies = []
    for start in range(0, 250, 25):
        print(f"-- 正在爬取第 {start // 25 + 1}/10 页...", flush=True)
        movies = crawl_page(start)
        all_movies.extend(movies)
        print(f"-- 本页获取 {len(movies)} 部，累计 {len(all_movies)} 部", flush=True)
        time.sleep(random.uniform(2, 4))  # 随机延时，避免被封

    print(f"-- 爬取完成，共 {len(all_movies)} 部电影\n", flush=True)

    # 写入文件，避免 PowerShell 重定向的编码问题
    output_path = os.path.join(os.path.dirname(__file__), '..', 'src', 'main', 'resources', 'sql', 'data.sql')
    with open(output_path, 'w', encoding='utf-8') as f:
        import io
        buf = io.StringIO()
        _stdout = sys.stdout
        sys.stdout = buf
        generate_sql(all_movies)
        sys.stdout = _stdout
        f.write(buf.getvalue())

    print(f"SQL 文件已生成: {os.path.abspath(output_path)}")


if __name__ == '__main__':
    main()
