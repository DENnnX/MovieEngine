# MovieEngine - 电影网站项目

## 项目概述
基于 Spring Boot + MyBatis-Plus + Redis 的电影网站，前后端不分离，Thymeleaf 模板渲染。
华南师范大学 Java 框架技术期末作品。

## 技术栈
- **后端:** Spring Boot 3.5.15 + MyBatis-Plus 3.5.9 + Spring Security 6
- **前端:** Thymeleaf + Bootstrap 5.3.3 + ECharts 5（CDN）
- **数据库:** MySQL 8.0（movie_engine）+ Redis 7.x
- **构建:** Maven 3.9 + JDK 21
- **其他:** Apache POI（Excel导出）、Spring AI（骨架代码）、支付宝SDK（Mock模式）

## 包结构
```
cn.edu.scnu
├── config/          SecurityConfig, RedisConfig, WebMvcConfig, MyMetaObjectHandler
├── controller/      10个控制器（Index, User, Movie, Rank, Celebrity, Play, Order, Chart, Page, Ai）
├── entity/          8个实体（User, Movie, Genre, Celebrity, MovieGenre, MovieCelebrity, PlayRecord, Order）
├── mapper/          8个Mapper接口（含自定义@Select/@Update SQL）
├── service/         6个接口 + 6个实现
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
- PlayController: 先增加播放量，再判断VIP权限

### 支付
- 当前使用 Mock 支付（`/order/mock-pay/{orderNo}`）
- 后期替换为支付宝沙箱（`OrderController` 已预留接口）
- 支付成功后自动开通/延期 VIP

### Spring AI
- 骨架代码已写好（`AiController`）
- `application.yml` 中 URL/密钥用环境变量占位
- `OpenAiChatAutoConfiguration` 和 `ChatClientAutoConfiguration` 在 yml 中排除
- 配好后删除 `spring.autoconfigure.exclude` 即可启用

### ECharts 图表
- 类型分布饼图: `/api/chart/genre-distribution`
- 地区分布柱状图: `/api/chart/region-distribution`
- 15种不重复颜色的自定义调色板

## 静态资源
- 封面图: `static/images/covers/{ID}.jpg`（47部有真实封面，4部由用户手动补充）
- 视频文件: `static/videos/{ID}.mp4`（用户自行准备10秒片段）
- CSS: `static/css/style.css`（白色主题 + 红色点缀 #e50914）
- 播放器: HTML5 video 标签 + 10秒试看限制（JS timeupdate 事件）

## 需要注意的坑
- Spring Boot 3.5.15 对应 Spring Security 6，`thymeleaf-extras-springsecurity6` 命名空间是 `sec:`
- MyBatis-Plus 用 `mybatis-plus-spring-boot3-starter`（不是 boot2）
- MySQL JDBC URL 用 `characterEncoding=UTF-8`（不是 utf8mb4，驱动不认）
- ECharts 在 Thymeleaf 中 `data-bs-target="#xxx"` 的 `#` 会被当表达式解析，用静态属性不用 `th:`
- 轮播图是自定义 JS 实现（非 Bootstrap carousel），避免点击按钮触发切片
- `application.yml` 中 Spring AI 的自动配置需要排除，否则无 URL 时启动报错
- `Neo4jDataAutoConfiguration` 也需要排除（未配置 Neo4j）

## 运行步骤
1. MySQL 执行 `init.sql`（建表+账号）
2. MySQL 执行 `data.sql`（电影数据）
3. 启动 Redis
4. 确认 `application.yml` 中数据库密码和 Redis 地址正确
5. `mvn spring-boot:run` 或 IDEA 运行 `MovieEngineApplication`
6. 访问 `http://localhost:8080`

## 前端页面清单（21个模板）
```
index.html              首页（轮播图 + 热播/好评卡片）
login.html              登录
register.html           注册
movie/list.html         影片库（类型+地区筛选 + 热播/好评排序 + 分页）
movie/detail.html       电影详情（播放按钮）
rank/index.html         排行榜（本周/本月/全部/好评 + Excel导出）
celebrity/search.html   主创搜索
celebrity/detail.html   主创详情（关联电影）
play/player.html        播放器（10秒试看）
play/need_vip.html      VIP提示页
order/vip.html          VIP充值（月卡/季卡/年卡）
order/result.html       支付结果
chart/index.html        数据图表（ECharts 饼图+柱状图）
ai/recommend.html       AI推荐/问答
fragments/header.html   公共导航栏片段
```

## 已删除/不需要的
- 管理员后台（AdminController + admin模板 + SQL中的admin账号）— 已全部清理
- Redis 排行榜逻辑 — 已改为数据库字段
- PasswordGenerator.java — 明文存储不需要
