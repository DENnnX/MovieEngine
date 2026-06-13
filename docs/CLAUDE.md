# MovieEngine - 电影网站项目

## 项目概述
基于 Spring Boot + MyBatis-Plus + Redis 的电影网站，前后端不分离，Thymeleaf 模板渲染。

## 技术栈
- **后端:** Spring Boot 3.5.15 + MyBatis-Plus 3.5.9 + Spring Security 6
- **前端:** Thymeleaf + Bootstrap 5.3.3 + ECharts 5（本地存放，无外部CDN依赖）
- **数据库:** MySQL 8.0（movie_engine）+ Redis 7.x + Neo4j 5.x（关系图谱）
- **构建:** Maven 3.9 + JDK 21
- **其他:** Apache POI（Excel导出）、Spring AI（大模型对话）、支付宝SDK（沙箱+Mock）

## 包结构
```
cn.edu.scnu
├── config/          SecurityConfig, RedisConfig, WebMvcConfig, MyMetaObjectHandler, AlipayConfig, GlobalControllerAdvice, ScheduledTasks
├── controller/      11个控制器（Index, User, Movie, Rank, Celebrity, Play, Order, Chart, Page, Ai, Neo4j）
├── entity/          10个实体（User, Movie, Genre, Celebrity, MovieGenre, MovieCelebrity, PlayRecord, Order, CelebrityNode, MovieNode）
├── mapper/          8个Mapper接口（含自定义@Select/@Update SQL）
├── repository/      CelebrityNodeRepository（Neo4j 仓库）
├── service/         10个接口 + 10个实现（含 AiRecommendService, AlipayService, Neo4jService, RedisPlayCountService）
├── dto/
└── util/
```

## 数据库
- 数据库名: `movie_engine`
- 用户密码: **明文存储**（NoOpPasswordEncoder，课程项目不需要加密）
- 测试账号: vip1/123456（VIP，到期2027-12-31）、user1/123456（普通）
- 电影: 51部（ID 1-51），含"给阿嬷的情书"（ID=51）
- SQL文件: `init.sql`（建表+账号）、`data.sql`（电影数据，用mysqldump导出）

## 关键设计决策

### 排行榜逻辑
- **本周排行:** 按 `weekly_plays` 字段降序
- **本月排行:** 按 `monthly_plays` 字段降序
- **全部排行:** 按 `play_count` 字段降序
- **好评排行:** 按 `score` 字段降序
- 影片库默认排序也是按 `weekly_plays`（热播）
- 用户点击播放时三个字段同时 +1

### VIP 权限
- `t_user.role`: 0=普通, 1=VIP
- VIP 判断: `role==1 && vipExpire!=null && vipExpire>now()`
- VIP 影片: `t_movie.is_vip=1`
- PlayController: 先增加播放量，再判断VIP权限；VIP 用户无播放限制
- 导航栏 VIP 徽章：`GlobalControllerAdvice` 注入 `currentUser`（数据库实时数据），悬停显示到期时间，点击续费

### 支付
- `AlipayConfig`（`config/`）读取 `application.yml` 中的 `alipay.*` 配置
- `AlipayService`（接口）+ `AlipayServiceImpl`（实现）：生成支付表单、验签、异步通知处理
- 支付宝未配置时自动降级为 Mock 支付（`/order/mock-pay/{orderNo}`）
- 流程：`/order/create`（POST）→ 支付宝收银台 → `/order/return`（同步回调）+ `/order/notify`（异步通知）→ VIP 开通
- 支付宝 SDK：`alipay-sdk-java`，签名算法 RSA2，`AlipayClient.pageExecute()` 生成表单
- 前端 `vip.html` 通过隐藏 form 提交到 `/order/create`，后端返回 HTML 自动跳转支付宝

### Spring AI
- 服务层：`AiRecommendService`（接口）+ `AiRecommendServiceImpl`（实现）
- Controller：`AiController` 提供 5 个端点（同步推荐/问答 + SSE 流式聊天/推荐/问答）
- 前端：`ai/recommend.html` 单输入框聊天界面，SSE 流式打字机效果 + 快捷推荐按钮
- 统一聊天：`/api/ai/stream/chat` 由 AI 自动判断用户意图（推荐 or 问答）
- Prompt 设计：将电影库片名列表注入上下文，AI 只推荐库中已有的电影
- `ChatClient.Builder` 用 `@Autowired(required = false)`，未配置 API Key 时返回友好提示不报错
- `application.yml` 中排除了 `OpenAiChatAutoConfiguration` 和 `ChatClientAutoConfiguration`，配好后移除即可启用

### ECharts 图表
- 类型分布饼图: `/api/chart/genre-distribution`
- 地区分布柱状图: `/api/chart/region-distribution`
- 播放趋势折线图: `/api/chart/play-trend`（数据来自 Redis，近 7 天每日总播放量）
- 15种不重复颜色的自定义调色板

### Redis 实时播放统计
- `RedisPlayCountService`（接口）+ `RedisPlayCountServiceImpl`（实现）
- Key 格式：`play:daily:{yyyy-MM-dd}`（Hash，field=movieId，value=播放次数）
- 每次播放时 `HINCRBY` 原子自增（PlayController 中调用，Redis 不可用时 try-catch 不影响播放）
- 折线图接口 `/api/chart/play-trend` 从 Redis 读最近 7 天数据
- 定时任务（`@EnableScheduling` + `ScheduledTasks`）：
  - 每天凌晨 2 点：Redis 播放数据同步到 MySQL `t_play_record`
  - 每周一凌晨 3 点：重置 `weekly_plays`
  - 每月 1 号凌晨 3 点：重置 `monthly_plays`
- 定时任务只在项目运行期间生效，项目停止则不执行

### Neo4j 关系图谱
- `spring-boot-starter-data-neo4j`，连接 `bolt://localhost:7687`
- 节点：`Celebrity`（主创）、`Movie`（电影）；关系：`ACTED_IN`、`DIRECTED`
- `Neo4jServiceImpl.syncFromMySQL()`：应用启动时自动同步（`@PostConstruct`），也可手动 `POST /api/neo4j/sync`
- `CelebrityNodeRepository`：用 `Neo4jClient` 直接查询 Cypher，返回原始数据避免实体映射问题
- 前端：`celebrity/detail.html` 左侧主创信息 + 右侧 ECharts force graph（当前主创/合作主创/电影三类节点）
- 电影详情页：导演/主演名字可点击，跳转主创详情页（含关系图谱）

### 搜索
- 导航栏搜索框：输入关键词自动同时搜电影名和主创名，支持模糊/精确切换
- 输入时实时下拉（`/movie/search/json`，最多 8 条），点击跳转详情页
- 搜索按钮或回车跳转搜索结果页（`/movie/search`，电影卡片网格展示）
- `MovieController.searchMovies()` 为公共搜索逻辑，页面和 JSON 接口复用

## 静态资源
- 封面图: `static/images/covers/{ID}.jpg`（全部 51 部电影）
- 视频文件: `static/videos/{ID}.mp4`，`data.sql` 中自动设置 `video_url = '/videos/{ID}.mp4'`
- CSS: `static/css/style.css`（白色主题 + 红色点缀 #e50914）
- 前端框架: `static/vendor/`（Bootstrap 5.3.3 CSS/JS、Bootstrap Icons 字体、ECharts 5，全部本地存放）
- 播放器: HTML5 video 标签，VIP 影片在 Controller 层拦截

## 需要注意的坑
- Spring Boot 3.5.15 对应 Spring Security 6，`thymeleaf-extras-springsecurity6` 命名空间是 `sec:`
- MyBatis-Plus 用 `mybatis-plus-spring-boot3-starter`（不是 boot2）
- MySQL JDBC URL 用 `characterEncoding=UTF-8`（不是 utf8mb4，驱动不认）
- ECharts 在 Thymeleaf 中 `data-bs-target="#xxx"` 的 `#` 会被当表达式解析，用静态属性不用 `th:`
- 轮播图是自定义 JS 实现（非 Bootstrap carousel），避免点击按钮触发切片
- Bootstrap/ECharts 全部本地存放（`static/vendor/`），不使用外部 CDN——国内网络环境下 `cdn.jsdelivr.net` 经常被墙或被广告拦截插件拦截
- Neo4j 实体的 `@Id` 需加 `@Property("id")` 才能映射自定义属性，否则返回 null
- Spring Data Neo4j 的 `@Query` 多列返回 `List<Map>` 会报错，改用 `Neo4jClient.fetch().all()` 直接取原始数据
- `Map.of()` 不允许 null 值，主创/电影名字可能为空，需用 HashMap 或做 null 检查
- 导航栏搜索 JS 必须在 `DOMContentLoaded` 后绑定事件，否则 navbar 未渲染时 `getElementById` 返回 null

## 运行步骤
1. MySQL 执行 `init.sql`（建表+账号）
2. MySQL 执行 `data.sql`（电影数据 + 主创数据 + 视频路径 + 名字清洗）
3. 启动 Redis
4. 启动 Neo4j（`neo4j.bat console`，bolt://localhost:7687）
5. 确认 `application.yml` 中数据库密码、Redis 地址、Neo4j 密码正确
6. `mvn spring-boot:run` 或 IDEA 运行 `MovieEngineApplication`
7. 访问 `http://localhost:8080`

## 前端页面清单（22个模板）
```
index.html              首页（轮播图 + 热播/好评卡片）
login.html              登录
register.html           注册
movie/list.html         影片库（类型+地区筛选 + 热播/好评排序 + 分页）
movie/detail.html       电影详情（导演/主演可点击 → 主创详情页）
movie/search.html       搜索结果页（电影卡片网格展示）
rank/index.html         排行榜（本周/本月/全部/好评 + Excel导出）
celebrity/detail.html   主创详情（左侧信息 + 右侧 ECharts 关系图谱）
play/player.html        播放器
play/need_vip.html      VIP提示页
order/vip.html          VIP充值（月卡/季卡/年卡）
order/result.html       支付结果
chart/index.html        数据图表（ECharts 饼图+柱状图）
ai/recommend.html       AI推荐/问答（SSE 流式打字机效果 + 快捷推荐）
fragments/header.html   公共导航栏片段（含搜索框 + VIP 徽章）
```

## 已删除/不需要的
- 管理员后台（AdminController + admin模板 + SQL中的admin账号）— 已全部清理
- Redis 排行榜逻辑 — 已改为数据库字段
- PasswordGenerator.java — 明文存储不需要
