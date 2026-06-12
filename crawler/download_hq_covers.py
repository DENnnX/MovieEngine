"""
重新下载高清封面图
从 data.sql 提取原始豆瓣 URL，替换 s_ratio_poster 为 l_ratio_poster（大图）
"""
import requests
import os
import sys
import re
import time
import random
import mysql.connector

sys.stdout.reconfigure(encoding='utf-8')

DB_CONFIG = {
    'host': 'localhost', 'port': 3306,
    'user': 'root', 'password': '123456',
    'database': 'movie_engine', 'charset': 'utf8mb4'
}

HEADERS = {
    'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
    'Referer': 'https://movie.douban.com/'
}

SAVE_DIR = os.path.join(os.path.dirname(__file__), '..', 'src', 'main', 'resources', 'static', 'images', 'covers')
DATA_SQL = os.path.join(os.path.dirname(__file__), '..', 'src', 'main', 'resources', 'sql', 'data.sql')


def extract_urls_from_sql():
    """从 data.sql 提取每个电影的原始封面 URL"""
    urls = {}
    with open(DATA_SQL, 'r', encoding='utf-8') as f:
        for line in f:
            if 'INSERT INTO t_movie' in line and 'doubanio.com' in line:
                # 提取 URL 和 title 来匹配
                match = re.search(r"'(https?://img\d\.doubanio\.com/[^']+)'", line)
                if match:
                    url = match.group(1)
                    # 用 URL 中的文件名部分作为 key（去掉尺寸前缀）
                    # 例如: /view/photo/s_ratio_poster/public/p480747492.jpg
                    file_part = url.split('/public/')[-1] if '/public/' in url else ''
                    if file_part:
                        urls[file_part] = url
    return urls


def main():
    os.makedirs(SAVE_DIR, exist_ok=True)

    # 从 data.sql 提取原始 URL
    original_urls = extract_urls_from_sql()
    print(f"从 data.sql 提取到 {len(original_urls)} 个原始 URL")

    conn = mysql.connector.connect(**DB_CONFIG)
    cursor = conn.cursor()
    cursor.execute("SELECT id, cover_url FROM t_movie")
    movies = cursor.fetchall()

    success = 0
    fail = 0

    for movie_id, local_url in movies:
        filename = f"{movie_id}.jpg"
        filepath = os.path.join(SAVE_DIR, filename)

        # 尝试从 data.sql 找到对应的原始 URL
        # 通过文件名匹配（data.sql 中的 URL 包含电影对应的图片文件名）
        # 简单方法：用 movie_id 对应的 data.sql 中的 URL
        # 由于 data.sql 中电影按 id 顺序排列，直接用 id 匹配
        original_url = None
        for file_part, url in original_urls.items():
            # 检查 URL 是否包含该电影的图片标识
            pass

        # 换一种方式：直接从 data.sql 按顺序提取
        # 但我们不知道 id 对应关系，所以改用数据库备份
        pass

    # 换一种更直接的方式：重新解析 data.sql 按 INSERT 顺序
    movie_urls = []
    with open(DATA_SQL, 'r', encoding='utf-8') as f:
        for line in f:
            if 'INSERT INTO t_movie' in line:
                match = re.search(r"'(https?://img\d\.doubanio\.com/[^']+)'", line)
                if match:
                    movie_urls.append(match.group(1))

    print(f"从 data.sql 提取到 {len(movie_urls)} 个电影封面 URL")

    for i, original_url in enumerate(movie_urls):
        movie_id = i + 1
        # 替换为大图 URL: s_ratio_poster -> l_ratio_poster
        large_url = original_url.replace('s_ratio_poster', 'l_ratio_poster')
        filename = f"{movie_id}.jpg"
        filepath = os.path.join(SAVE_DIR, filename)

        try:
            resp = requests.get(large_url, headers=HEADERS, timeout=10)
            if resp.status_code == 200 and len(resp.content) > 1000:
                with open(filepath, 'wb') as f:
                    f.write(resp.content)
                success += 1
                if success % 20 == 0:
                    print(f"  已下载 {success}/{len(movie_urls)}")
            else:
                fail += 1
        except Exception as e:
            fail += 1

        time.sleep(random.uniform(0.3, 0.6))

    cursor.close()
    conn.close()
    print(f"完成！成功: {success}, 失败: {fail}")


if __name__ == '__main__':
    main()
