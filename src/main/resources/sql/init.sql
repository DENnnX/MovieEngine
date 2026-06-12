-- =============================================
-- MovieEngine 数据库初始化脚本
-- 数据库: movie_engine
-- 字符集: utf8mb4
-- =============================================

CREATE DATABASE IF NOT EXISTS movie_engine DEFAULT CHARSET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE movie_engine;
SET NAMES utf8mb4;

-- ----------------------------
-- 用户表
-- ----------------------------
DROP TABLE IF EXISTS t_user;
CREATE TABLE t_user (
    id          BIGINT PRIMARY KEY AUTO_INCREMENT,
    username    VARCHAR(50)  NOT NULL UNIQUE COMMENT '用户名',
    password    VARCHAR(255) NOT NULL COMMENT '密码（BCrypt加密）',
    nickname    VARCHAR(50)  DEFAULT '' COMMENT '昵称',
    email       VARCHAR(100) DEFAULT '' COMMENT '邮箱',
    avatar      VARCHAR(255) DEFAULT '' COMMENT '头像URL',
    role        TINYINT      NOT NULL DEFAULT 0 COMMENT '角色: 0-普通用户, 1-VIP用户, 2-管理员',
    vip_expire  DATETIME     DEFAULT NULL COMMENT 'VIP到期时间',
    status      TINYINT      NOT NULL DEFAULT 1 COMMENT '状态: 0-禁用, 1-正常',
    create_time DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ----------------------------
-- 电影类型表
-- ----------------------------
DROP TABLE IF EXISTS t_genre;
CREATE TABLE t_genre (
    id   BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE COMMENT '类型名称'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='电影类型表';

-- ----------------------------
-- 电影表
-- ----------------------------
DROP TABLE IF EXISTS t_movie;
CREATE TABLE t_movie (
    id            BIGINT PRIMARY KEY AUTO_INCREMENT,
    title         VARCHAR(200) NOT NULL COMMENT '电影名称',
    cover_url     VARCHAR(500) DEFAULT '' COMMENT '封面图URL',
    description   TEXT COMMENT '电影简介',
    director      VARCHAR(100) DEFAULT '' COMMENT '导演',
    region        VARCHAR(50)  DEFAULT '' COMMENT '地区',
    language      VARCHAR(50)  DEFAULT '' COMMENT '语言',
    release_date  DATE         DEFAULT NULL COMMENT '上映日期',
    duration      INT          DEFAULT 0 COMMENT '时长（分钟）',
    score         DECIMAL(3,1) DEFAULT 0.0 COMMENT '评分',
    play_count    BIGINT       DEFAULT 0 COMMENT '全部播放量',
    weekly_plays  BIGINT       DEFAULT 0 COMMENT '本周播放量',
    monthly_plays BIGINT       DEFAULT 0 COMMENT '本月播放量',
    is_vip        TINYINT      NOT NULL DEFAULT 0 COMMENT '是否VIP影片: 0-否, 1-是',
    video_url     VARCHAR(500) DEFAULT '' COMMENT '本地视频地址',
    external_url  VARCHAR(500) DEFAULT '' COMMENT '外部视频链接',
    status        TINYINT      NOT NULL DEFAULT 1 COMMENT '状态: 0-下架, 1-上架',
    create_time   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_time   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_title (title),
    INDEX idx_region (region),
    INDEX idx_score (score),
    INDEX idx_play_count (play_count),
    INDEX idx_is_vip (is_vip)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='电影表';

-- ----------------------------
-- 电影-类型关联表
-- ----------------------------
DROP TABLE IF EXISTS t_movie_genre;
CREATE TABLE t_movie_genre (
    id       BIGINT PRIMARY KEY AUTO_INCREMENT,
    movie_id BIGINT NOT NULL,
    genre_id BIGINT NOT NULL,
    UNIQUE KEY uk_movie_genre (movie_id, genre_id),
    INDEX idx_genre_id (genre_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='电影-类型关联表';

-- ----------------------------
-- 主创表
-- ----------------------------
DROP TABLE IF EXISTS t_celebrity;
CREATE TABLE t_celebrity (
    id           BIGINT PRIMARY KEY AUTO_INCREMENT,
    name         VARCHAR(100) NOT NULL COMMENT '姓名',
    english_name VARCHAR(200) DEFAULT '' COMMENT '英文名',
    avatar       VARCHAR(500) DEFAULT '' COMMENT '头像',
    gender       TINYINT DEFAULT 0 COMMENT '性别: 0-未知, 1-男, 2-女',
    birthday     DATE DEFAULT NULL,
    description  TEXT COMMENT '简介',
    INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='主创表';

-- ----------------------------
-- 电影-主创关联表
-- ----------------------------
DROP TABLE IF EXISTS t_movie_celebrity;
CREATE TABLE t_movie_celebrity (
    id           BIGINT PRIMARY KEY AUTO_INCREMENT,
    movie_id     BIGINT NOT NULL,
    celebrity_id BIGINT NOT NULL,
    role_type    TINYINT NOT NULL DEFAULT 1 COMMENT '角色: 1-演员, 2-导演',
    role_name    VARCHAR(100) DEFAULT '' COMMENT '饰演角色名',
    UNIQUE KEY uk_movie_celeb (movie_id, celebrity_id, role_type),
    INDEX idx_celebrity_id (celebrity_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='电影-主创关联表';

-- ----------------------------
-- 播放记录表
-- ----------------------------
DROP TABLE IF EXISTS t_play_record;
CREATE TABLE t_play_record (
    id        BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id   BIGINT NOT NULL,
    movie_id  BIGINT NOT NULL,
    play_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    progress  INT DEFAULT 0 COMMENT '播放进度（秒）',
    INDEX idx_user_id (user_id),
    INDEX idx_movie_id (movie_id),
    INDEX idx_play_time (play_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='播放记录表';

-- ----------------------------
-- 订单表
-- ----------------------------
DROP TABLE IF EXISTS t_order;
CREATE TABLE t_order (
    id               BIGINT PRIMARY KEY AUTO_INCREMENT,
    order_no         VARCHAR(64) NOT NULL UNIQUE COMMENT '订单号',
    user_id          BIGINT NOT NULL,
    amount           DECIMAL(10,2) NOT NULL COMMENT '金额（元）',
    pay_type         TINYINT DEFAULT 2 COMMENT '支付方式: 1-支付宝沙箱, 2-Mock',
    status           TINYINT NOT NULL DEFAULT 0 COMMENT '0-待支付, 1-已支付, 2-已取消',
    vip_days         INT NOT NULL DEFAULT 30 COMMENT '充值VIP天数',
    alipay_trade_no  VARCHAR(64) DEFAULT '' COMMENT '支付宝交易号',
    pay_time         DATETIME DEFAULT NULL,
    create_time      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_id (user_id),
    INDEX idx_order_no (order_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

-- ----------------------------
-- 初始数据：电影类型
-- ----------------------------
INSERT INTO t_genre (name) VALUES
('动作'), ('喜剧'), ('剧情'), ('科幻'), ('恐怖'),
('爱情'), ('动画'), ('悬疑'), ('犯罪'), ('奇幻'),
('冒险'), ('战争'), ('历史'), ('纪录片'), ('家庭');

-- ----------------------------
-- 初始数据：测试账号（明文密码）
-- ----------------------------
INSERT INTO t_user (username, password, nickname, email, role, vip_expire, status) VALUES
('vip1',  '123456', 'VIP用户', 'vip1@movie.com', 1, '2027-12-31 23:59:59', 1),
('user1', '123456', '普通用户', 'user1@movie.com', 0, NULL, 1);
