# 豆瓣 Top250 爬虫

## 依赖安装
```bash
pip install requests beautifulsoup4 lxml
```

## 使用方法
```bash
cd crawler
python crawler.py > ../src/main/resources/sql/data.sql
```

## 说明
- 爬取豆瓣电影 Top250 基本信息
- 生成 SQL INSERT 语句，包含：电影、类型关联、主创、主创关联
- Top 50 自动标记为 VIP 影片
- 每页随机延时 2~4 秒，避免请求过快被封
- 仅供学习使用，请遵守豆瓣 robots.txt
