"""
下载豆瓣电影封面图到本地 static/images/ 目录
更新数据库中的 cover_url 为本地路径

依赖: pip install requests
用法: python download_covers.py
"""

import requests
import os
import sys
import time
import random
import mysql.connector

sys.stdout.reconfigure(encoding='utf-8')

DB_CONFIG = {
    'host': 'localhost',
    'port': 3306,
    'user': 'root',
    'password': '123456',
    'database': 'movie_engine',
    'charset': 'utf8mb4'
}

HEADERS = {
    'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
    'Referer': 'https://movie.douban.com/'
}

SAVE_DIR = os.path.join(os.path.dirname(__file__), '..', 'src', 'main', 'resources', 'static', 'images', 'covers')


def main():
    os.makedirs(SAVE_DIR, exist_ok=True)

    conn = mysql.connector.connect(**DB_CONFIG)
    cursor = conn.cursor()
    cursor.execute("SELECT id, cover_url FROM t_movie WHERE cover_url != '' AND cover_url IS NOT NULL")

    movies = cursor.fetchall()
    print(f"共 {len(movies)} 部电影需要下载封面")

    success = 0
    fail = 0

    for movie_id, cover_url in movies:
        filename = f"{movie_id}.jpg"
        filepath = os.path.join(SAVE_DIR, filename)
        local_url = f"/images/covers/{filename}"

        # 已下载过则跳过
        if os.path.exists(filepath) and os.path.getsize(filepath) > 1000:
            cursor.execute("UPDATE t_movie SET cover_url = %s WHERE id = %s", (local_url, movie_id))
            success += 1
            continue

        try:
            resp = requests.get(cover_url, headers=HEADERS, timeout=10)
            if resp.status_code == 200 and len(resp.content) > 1000:
                with open(filepath, 'wb') as f:
                    f.write(resp.content)
                cursor.execute("UPDATE t_movie SET cover_url = %s WHERE id = %s", (local_url, movie_id))
                success += 1
                if success % 20 == 0:
                    print(f"  已下载 {success}/{len(movies)}")
            else:
                fail += 1
        except Exception as e:
            fail += 1

        time.sleep(random.uniform(0.3, 0.8))

    conn.commit()
    cursor.close()
    conn.close()

    print(f"完成！成功: {success}, 失败: {fail}")


if __name__ == '__main__':
    main()
