# MovieEngine 后端 API 文档

> 基础路径：`http://localhost:8080`
> 未标注返回类型的接口均为 Thymeleaf 页面渲染（返回 String 视图名）
> 标注 `@ResponseBody` 的接口返回 JSON

---

## 一、用户模块（UserController）

### 1. 登录页

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/login` |
| 返回 | 页面 `login.html` |
| 说明 | Spring Security 表单登录，失败带 `?error=true`，注册成功带 `?registered=true` |

### 2. 登录提交（Spring Security 自动处理）

| 项目 | 说明 |
|------|------|
| 请求方式 | POST |
| 路径 | `/login` |
| 参数 | `username`（String, 必填）、`password`（String, 必填） |
| 成功 | 重定向 `/` |
| 失败 | 重定向 `/login?error=true` |

### 3. 注册页

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/register` |
| 返回 | 页面 `register.html` |

### 4. 注册提交

| 项目 | 说明 |
|------|------|
| 请求方式 | POST |
| 路径 | `/register` |
| 参数 | `username`（必填）、`password`（必填）、`email`（必填） |
| 成功 | 重定向 `/login?registered=true` |
| 失败 | 返回 `register.html`，Model 中 `error` = "用户名已存在" |

### 5. 退出登录

| 项目 | 说明 |
|------|------|
| 请求方式 | POST |
| 路径 | `/logout` |
| 成功 | 重定向 `/`，清除 Session 和 Cookie |

---

## 二、首页（IndexController）

### 1. 首页

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/` 或 `/index` |
| 返回 | 页面 `index.html` |
| Model | `hotMovies`（List\<Movie\>，本周播放 Top5 轮播 + Top12）、`highScoreMovies`（List\<Movie\>，评分 Top12） |

---

## 三、电影模块（MovieController）

### 1. 电影列表

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/movie/list` |
| 参数 | `page`（默认 1）、`genreId`（可选，按类型）、`region`（可选，按地区）、`sort`（可选，hot/score） |
| 返回 | 页面 `movie/list.html` |
| Model | `page`（IPage\<Movie\>，每页 12 条）、`genres`（全部类型）、`regions`（全部地区）、`genreId`、`region`、`sort` |

**排序逻辑：**
- `sort=hot` 或默认：按 `weekly_plays`（本周播放量）降序
- `sort=score`：按 `score`（评分）降序

**筛选可组合：** 类型 + 地区 + 排序，三个条件同时生效

### 2. 电影详情

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/movie/detail/{id}` |
| 返回 | 页面 `movie/detail.html` |
| Model | `movie`（Movie 对象） |

**Movie 对象字段：**

```json
{
  "id": 1,
  "title": "肖申克的救赎",
  "coverUrl": "/images/covers/1.jpg",
  "description": "简介",
  "director": "弗兰克·德拉邦特",
  "region": "美国",
  "score": 9.7,
  "playCount": 418900,
  "weeklyPlays": 79245,
  "monthlyPlays": 247004,
  "isVip": 1,
  "videoUrl": "/videos/1.mp4",
  "externalUrl": "",
  "status": 1
}
```

---

## 四、排行榜模块（RankController）

### 1. 排行榜页面

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/rank` |
| 参数 | `type`（默认 "weekly"） |
| 返回 | 页面 `rank/index.html` |

**type 可选值及排序逻辑：**

| 值 | 排序字段 | 列名显示 |
|----|----------|----------|
| `weekly` | `weekly_plays` 降序 | 本周播放量 |
| `monthly` | `monthly_plays` 降序 | 本月播放量 |
| `all` | `play_count` 降序 | 全部播放量 |
| `score` | `score` 降序 | 全部播放量 |

### 2. 导出 Excel

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/rank/export` |
| 参数 | `type`（默认 "all"） |
| 返回 | 文件下载 `movie_rank.xlsx` |
| Excel 列 | 排名、电影名称、评分、对应播放量、地区、是否VIP |

---

## 五、主创模块（CelebrityController）

### 1. 主创搜索

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/celebrity/search` |
| 参数 | `keyword`（必填）、`type`（默认 "fuzzy"，可选 "exact"） |
| 返回 | 页面 `celebrity/search.html` |

### 2. 主创详情

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/celebrity/{id}` |
| 返回 | 页面 `celebrity/detail.html` |
| Model | `celebrity`、`movies`（该主创参演/执导的电影列表） |

---

## 六、播放模块（PlayController）

### 1. 播放电影

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/play/{movieId}` |
| 返回 | `play/player.html`、`play/need_vip.html` 或重定向 `/login` |

**播放逻辑：**
1. 无论是否登录/VIP，**先增加播放量**（`play_count`、`weekly_plays`、`monthly_plays` 各 +1）
2. 如果是 VIP 影片：未登录→跳转登录，非VIP→显示充值提示页
3. 如果是免费影片：直接播放

**视频播放规则：**
- 优先使用 `videoUrl`（本地视频，`/videos/{ID}.mp4`）
- 其次使用 `externalUrl`（外部链接）
- 都没有则显示"暂无播放资源"

---

## 七、订单/充值模块（OrderController）

### 1. VIP 充值页面

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/order/vip` |
| 返回 | 页面 `order/vip.html` |

**套餐方案：**

| 天数 | 价格 |
|------|------|
| 30 | ¥9.90 |
| 90 | ¥25.00 |
| 365 | ¥88.00 |

### 2. 创建订单

| 项目 | 说明 |
|------|------|
| 请求方式 | POST |
| 路径 | `/order/create` |
| 参数 | `vipDays`（30/90/365） |
| 返回 | @ResponseBody JSON（Order 对象） |
| 权限 | 需登录 |

### 3. Mock 支付

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/order/mock-pay/{orderNo}` |
| 返回 | 页面 `order/result.html` |
| 副作用 | 更新订单状态 + 开通/延期 VIP |

### 4. 支付宝同步回调（后期替换）

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/order/return` |
| 参数 | `out_trade_no` |

---

## 八、图表数据接口（ChartController）

> @RestController，所有接口返回 JSON

### 1. 类型分布（饼图）

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/api/chart/genre-distribution` |

```json
{ "names": ["动作","喜剧","剧情"], "values": [3,7,44] }
```

### 2. 地区分布（柱状图）

| 项目 | 说明 |
|------|------|
| 请求方式 | GET |
| 路径 | `/api/chart/region-distribution` |

```json
{ "regions": ["中国","美国","法国"], "counts": [15,8,5] }
```

---

## 九、AI 推荐接口（AiController）

### 1. AI 电影推荐

| 项目 | 说明 |
|------|------|
| 请求方式 | POST |
| 路径 | `/api/ai/recommend` |
| 参数 | `preference`（String） |
| 返回 | @ResponseBody 纯文本 |

### 2. AI 问答

| 项目 | 说明 |
|------|------|
| 请求方式 | POST |
| 路径 | `/api/ai/ask` |
| 参数 | `question`（String） |
| 返回 | @ResponseBody 纯文本 |

---

## 附录：页面模板路径映射

| 视图名 | 模板文件 |
|--------|----------|
| `index` | `templates/index.html` |
| `login` | `templates/login.html` |
| `register` | `templates/register.html` |
| `movie/list` | `templates/movie/list.html` |
| `movie/detail` | `templates/movie/detail.html` |
| `rank/index` | `templates/rank/index.html` |
| `celebrity/search` | `templates/celebrity/search.html` |
| `celebrity/detail` | `templates/celebrity/detail.html` |
| `play/player` | `templates/play/player.html` |
| `play/need_vip` | `templates/play/need_vip.html` |
| `order/vip` | `templates/order/vip.html` |
| `order/result` | `templates/order/result.html` |
| `chart/index` | `templates/chart/index.html` |
| `ai/recommend` | `templates/ai/recommend.html` |

## 附录：静态资源路径

| 资源类型 | 路径 |
|----------|------|
| CSS | `/css/style.css` |
| 电影封面 | `/images/covers/{ID}.jpg` |
| 视频资源 | `/videos/{ID}.mp4` |
| ECharts | CDN `echarts@5` |
| Bootstrap | CDN `bootstrap@5.3.3` |
