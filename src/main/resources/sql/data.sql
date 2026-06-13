-- MySQL dump 10.13  Distrib 8.0.18, for Win64 (x86_64)
--
-- Host: localhost    Database: movie_engine
-- ------------------------------------------------------
-- Server version	8.0.18

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `t_movie`
--

DROP TABLE IF EXISTS `t_movie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_movie` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL COMMENT '电影名称',
  `cover_url` varchar(500) DEFAULT '' COMMENT '封面图URL',
  `description` text COMMENT '电影简介',
  `director` varchar(100) DEFAULT '' COMMENT '导演',
  `region` varchar(50) DEFAULT '' COMMENT '地区',
  `language` varchar(50) DEFAULT '' COMMENT '语言',
  `release_date` date DEFAULT NULL COMMENT '上映日期',
  `duration` int(11) DEFAULT '0' COMMENT '时长（分钟）',
  `score` decimal(3,1) DEFAULT '0.0' COMMENT '评分',
  `play_count` bigint(20) DEFAULT '0' COMMENT '播放次数',
  `is_vip` tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否VIP影片: 0-否, 1-是',
  `video_url` varchar(500) DEFAULT '' COMMENT '本地视频地址',
  `external_url` varchar(500) DEFAULT '' COMMENT '外部视频链接',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态: 0-下架, 1-上架',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `weekly_plays` bigint(20) DEFAULT '0' COMMENT '本周播放量',
  `monthly_plays` bigint(20) DEFAULT '0' COMMENT '本月播放量',
  PRIMARY KEY (`id`),
  KEY `idx_title` (`title`),
  KEY `idx_region` (`region`),
  KEY `idx_score` (`score`),
  KEY `idx_play_count` (`play_count`),
  KEY `idx_is_vip` (`is_vip`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='电影表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_movie`
--

LOCK TABLES `t_movie` WRITE;
/*!40000 ALTER TABLE `t_movie` DISABLE KEYS */;
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (1,'肖申克的救赎','/images/covers/1.jpg','','弗兰克·德拉邦特 Frank Darabont','美国','汉语普通话',NULL,0,9.7,418992,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',79245,147672);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (2,'霸王别姬','/images/covers/2.jpg','','陈凯歌 Kaige Chen','中国香港','汉语普通话',NULL,0,9.6,488710,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',33449,189899);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (3,'泰坦尼克号','/images/covers/3.jpg','','詹姆斯·卡梅隆 James Cameron','美国','汉语普通话',NULL,0,9.5,25468,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',5048,10463);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (4,'阿甘正传','/images/covers/4.jpg','','罗伯特·泽米吉斯 Robert Zemeckis','美国','汉语普通话',NULL,0,9.5,485016,1,'','https://samplelib.com/lib/preview/mp4/sample-15s.mp4',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',73064,247006);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (5,'千与千寻','/images/covers/5.jpg','','宫崎骏 Hayao Miyazaki','日本','汉语普通话',NULL,0,9.4,232663,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',41406,134571);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (6,'美丽人生','/images/covers/6.jpg','','罗伯托·贝尼尼 Roberto Benigni','意大利','汉语普通话',NULL,0,9.5,195574,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',14784,40304);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (7,'星际穿越','/images/covers/7.jpg','','克里斯托弗·诺兰 Christopher Nolan','美国','汉语普通话',NULL,0,9.4,280783,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',37799,143209);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (8,'这个杀手不太冷','/images/covers/8.jpg','','吕克·贝松 Luc Besson','法国','汉语普通话',NULL,0,9.4,81794,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',6335,35657);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (9,'盗梦空间','/images/covers/9.jpg','','克里斯托弗·诺兰 Christopher Nolan','美国','汉语普通话',NULL,0,9.4,96224,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',10586,28142);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (10,'楚门的世界','/images/covers/10.jpg','','彼得·威尔 Peter Weir','美国','汉语普通话',NULL,0,9.4,232834,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',45012,54381);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (11,'辛德勒的名单','/images/covers/11.jpg','','史蒂文·斯皮尔伯格 Steven Spielberg','美国','汉语普通话',NULL,0,9.5,205697,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',27350,83404);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (12,'忠犬八公的故事','/images/covers/12.jpg','','莱塞·霍尔斯道姆 Lasse Hallström','日本','汉语普通话',NULL,0,9.4,10386,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',1935,2097);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (13,'海上钢琴师','/images/covers/13.jpg','','朱塞佩·托纳多雷 Giuseppe Tornatore','意大利','汉语普通话',NULL,0,9.3,283738,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',26801,109823);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (14,'疯狂动物城','/images/covers/14.jpg','','','美国','汉语普通话',NULL,0,9.3,132329,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',15529,71048);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (15,'机器人总动员','/images/covers/15.jpg','','安德鲁·斯坦顿 Andrew Stanton','美国','汉语普通话',NULL,0,9.3,381334,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',68500,197426);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (16,'放牛班的春天','/images/covers/16.jpg','','克里斯托夫·巴拉蒂 Christophe Barratier','法国','汉语普通话',NULL,0,9.3,107283,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',11461,43410);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (17,'无间道','/images/covers/17.jpg','','','中国香港','汉语普通话',NULL,0,9.3,84213,1,'','',1,'2026-06-12 20:54:27','2026-06-12 23:51:11',9531,36090);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (18,'控方证人','/images/covers/18.jpg','','比利·怀尔德 Billy Wilder','美国','汉语普通话',NULL,0,9.6,487713,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',67786,146722);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (19,'熔炉','/images/covers/19.jpg','','黄东赫 Dong-hyuk Hwang','韩国','汉语普通话',NULL,0,9.3,451724,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',55158,207303);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (20,'触不可及','/images/covers/20.jpg','','','法国','汉语普通话',NULL,0,9.3,88784,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',15017,18809);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (21,'教父','/images/covers/21.jpg','','弗朗西斯·福特·科波拉 Francis Ford Coppola','美国','汉语普通话',NULL,0,9.3,457249,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',75353,226362);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (22,'末代皇帝','/images/covers/22.jpg','','贝纳尔多·贝托鲁奇 Bernardo Bertolucci','中国','汉语普通话',NULL,0,9.3,315092,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',34292,157318);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (23,'活着','/images/covers/23.jpg','','张艺谋 Yimou Zhang','中国','汉语普通话',NULL,0,9.3,464716,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',62575,200216);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (24,'指环王3：王者无敌','/images/covers/24.jpg','','彼得·杰克逊 Peter Jackson','美国','汉语普通话',NULL,0,9.3,40597,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',3201,11867);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (25,'乱世佳人','/images/covers/25.jpg','','','美国','汉语普通话',NULL,0,9.3,167844,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',22916,46458);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (26,'十二怒汉','/images/covers/26.jpg','','西德尼·吕美特 Sidney Lumet','美国','汉语普通话',NULL,0,9.4,135725,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',11454,58114);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (27,'海蒂和爷爷','/images/covers/27.jpg','','阿兰·葛斯彭纳 Alain Gsponer','瑞士','汉语普通话',NULL,0,9.3,348691,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',26030,85132);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (28,'素媛','/images/covers/28.jpg','','李濬益 Jun-ik Lee','韩国','汉语普通话',NULL,0,9.3,76283,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',4487,44646);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (29,'鬼子来了','/images/covers/29.jpg','','姜文 Wen Jiang','中国大陆','汉语普通话',NULL,0,9.3,451443,1,'','',1,'2026-06-12 20:54:27','2026-06-12 23:51:11',65865,145747);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (30,'钢琴家','/images/covers/30.jpg','','罗曼·波兰斯基 Roman Polanski','法国','汉语普通话',NULL,0,9.3,316264,1,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',45112,84336);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (31,'大闹天宫','/images/covers/31.jpg','','万籁鸣 Laiming Wan','中国大陆','汉语普通话',NULL,0,9.4,31091,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',6127,11223);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (32,'教父2','/images/covers/32.jpg','','弗朗西斯·福特·科波拉 Francis Ford Coppola','美国','汉语普通话',NULL,0,9.3,181364,0,'','',1,'2026-06-12 20:54:27','2026-06-12 23:51:11',10997,46948);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (33,'辩护人','/images/covers/33.jpg','','杨宇硕 Woo-seok Yang','韩国','汉语普通话',NULL,0,9.2,350648,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',45043,94500);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (34,'穿条纹睡衣的男孩','/images/covers/34.jpg','','马克·赫尔曼 Mark Herman','英国','汉语普通话',NULL,0,9.2,69547,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',6603,41084);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (35,'窃听风暴','/images/covers/35.jpg','','弗洛里安·亨克尔·冯·多纳斯马尔克 Florian Henckel von Donnersmarck  &n','德国','汉语普通话',NULL,0,9.2,351292,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',69487,210258);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (36,'小鞋子','/images/covers/36.jpg','','马基德·马基迪 Majid Majidi','伊朗','汉语普通话',NULL,0,9.2,460022,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',24760,117481);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (37,'还有明天','/images/covers/37.jpg','','宝拉·柯特莱西 Paola Cortellesi','意大利','汉语普通话',NULL,0,9.3,372925,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',53093,173587);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (38,'摩登时代','/images/covers/38.jpg','','查理·卓别林 Charles Chaplin','美国','汉语普通话',NULL,0,9.3,88962,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',10733,30747);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (39,'海豚湾','/images/covers/39.jpg','','路易·西霍尤斯 Louie Psihoyos','美国','汉语普通话',NULL,0,9.3,499535,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:57:06',100,288535);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (40,'天书奇谭','/images/covers/40.jpg','','','中国大陆','汉语普通话',NULL,0,9.2,119388,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',14894,55387);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (41,'茶馆','/images/covers/41.jpg','','谢添 Tian Xie','中国大陆','汉语普通话',NULL,0,9.5,26738,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',4561,5780);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (42,'哪吒闹海','/images/covers/42.jpg','','','中国大陆','汉语普通话',NULL,0,9.2,184123,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',31039,98040);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (43,'七武士','/images/covers/43.jpg','','黑泽明 Akira Kurosawa','日本','汉语普通话',NULL,0,9.3,221601,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',37150,82250);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (44,'惊魂记','/images/covers/44.jpg','','阿尔弗雷德·希区柯克 Alfred Hitchcock','美国','汉语普通话',NULL,0,9.0,230334,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',38696,105919);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (45,'背靠背，脸对脸','/images/covers/45.jpg','','','中国','汉语普通话',NULL,0,9.5,187866,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:44:10',34421,74532);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (46,'高山下的花环','/images/covers/46.jpg','','谢晋 Jin Xie','中国大陆','汉语普通话',NULL,0,9.5,444232,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',75166,177346);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (47,'电锯惊魂','/images/covers/47.jpg','','詹姆斯·温 James Wan','美国','汉语普通话',NULL,0,8.7,29461,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',1942,6322);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (48,'芙蓉镇','/images/covers/48.jpg','','谢晋 Jin Xie','中国大陆','汉语普通话',NULL,0,9.3,80909,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',14531,23005);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (49,'忠犬八公物语','/images/covers/49.jpg','','神山征二郎 Seijirô Kôyama','日本','汉语普通话',NULL,0,9.2,185561,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',22137,87401);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (50,'城市之光','/images/covers/50.jpg','','查理·卓别林 Charles Chaplin','美国','汉语普通话',NULL,0,9.3,299077,0,'','',1,'2026-06-12 20:54:27','2026-06-12 22:43:19',15026,176512);
INSERT INTO `t_movie` (`id`, `title`, `cover_url`, `description`, `director`, `region`, `language`, `release_date`, `duration`, `score`, `play_count`, `is_vip`, `video_url`, `external_url`, `status`, `create_time`, `update_time`, `weekly_plays`, `monthly_plays`) VALUES (51,'给阿嬷的情书','/images/covers/51.jpg','一段跨越时空的温情故事，讲述孙女发现外婆年轻时的情书，揭开一段尘封的爱情往事。','未知','中国台湾','',NULL,0,8.5,286703,0,'','',1,'2026-06-12 21:36:39','2026-06-12 23:51:11',99999,107379);
/*!40000 ALTER TABLE `t_movie` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_genre`
--

DROP TABLE IF EXISTS `t_genre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_genre` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL COMMENT '类型名称',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='电影类型表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_genre`
--

LOCK TABLES `t_genre` WRITE;
/*!40000 ALTER TABLE `t_genre` DISABLE KEYS */;
INSERT INTO `t_genre` (`id`, `name`) VALUES (11,'冒险');
INSERT INTO `t_genre` (`id`, `name`) VALUES (3,'剧情');
INSERT INTO `t_genre` (`id`, `name`) VALUES (1,'动作');
INSERT INTO `t_genre` (`id`, `name`) VALUES (7,'动画');
INSERT INTO `t_genre` (`id`, `name`) VALUES (13,'历史');
INSERT INTO `t_genre` (`id`, `name`) VALUES (2,'喜剧');
INSERT INTO `t_genre` (`id`, `name`) VALUES (10,'奇幻');
INSERT INTO `t_genre` (`id`, `name`) VALUES (15,'家庭');
INSERT INTO `t_genre` (`id`, `name`) VALUES (5,'恐怖');
INSERT INTO `t_genre` (`id`, `name`) VALUES (8,'悬疑');
INSERT INTO `t_genre` (`id`, `name`) VALUES (12,'战争');
INSERT INTO `t_genre` (`id`, `name`) VALUES (6,'爱情');
INSERT INTO `t_genre` (`id`, `name`) VALUES (9,'犯罪');
INSERT INTO `t_genre` (`id`, `name`) VALUES (4,'科幻');
INSERT INTO `t_genre` (`id`, `name`) VALUES (14,'纪录片');
/*!40000 ALTER TABLE `t_genre` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_celebrity`
--

DROP TABLE IF EXISTS `t_celebrity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_celebrity` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL COMMENT '姓名',
  `english_name` varchar(200) DEFAULT '' COMMENT '英文名',
  `avatar` varchar(500) DEFAULT '' COMMENT '头像',
  `gender` tinyint(4) DEFAULT '0' COMMENT '性别: 0-未知, 1-男, 2-女',
  `birthday` date DEFAULT NULL,
  `description` text COMMENT '简介',
  PRIMARY KEY (`id`),
  KEY `idx_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=480 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='主创表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_celebrity`
--

LOCK TABLES `t_celebrity` WRITE;
/*!40000 ALTER TABLE `t_celebrity` DISABLE KEYS */;
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (4,'万籁鸣 Laiming Wan','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (14,'克里斯托夫·巴拉蒂 Christophe Barratier','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (16,'克里斯托弗·诺兰 Christopher Nolan','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (21,'史蒂文·斯皮尔伯格 Steven Spielberg','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (22,'吕克·贝松 Luc Besson','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (31,'姜文 Wen Jiang','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (37,'安德鲁·斯坦顿 Andrew Stanton','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (38,'宝拉·柯特莱西 Paola Cortellesi','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (39,'宫崎骏 Hayao Miyazaki','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (46,'弗兰克·德拉邦特 Frank Darabont','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (47,'弗朗西斯·福特·科波拉 Francis Ford Coppola','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (48,'弗洛里安·亨克尔·冯·多纳斯马尔克 Florian Henckel von Donnersmarck  &n','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (49,'张艺谋 Yimou Zhang','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (50,'彼得·威尔 Peter Weir','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (51,'彼得·杰克逊 Peter Jackson','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (69,'朱塞佩·托纳多雷 Giuseppe Tornatore','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (76,'李濬益 Jun-ik Lee','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (78,'杨宇硕 Woo-seok Yang','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (83,'查理·卓别林 Charles Chaplin','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (87,'比利·怀尔德 Billy Wilder','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (100,'神山征二郎 Seijirô Kôyama','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (105,'罗伯托·贝尼尼 Roberto Benigni','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (107,'罗伯特·泽米吉斯 Robert Zemeckis','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (109,'罗曼·波兰斯基 Roman Polanski','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (113,'莱塞·霍尔斯道姆 Lasse Hallström','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (116,'西德尼·吕美特 Sidney Lumet','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (117,'詹姆斯·卡梅隆 James Cameron','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (120,'詹姆斯·温 James Wan','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (123,'谢晋 Jin Xie','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (124,'谢添 Tian Xie','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (125,'贝纳尔多·贝托鲁奇 Bernardo Bertolucci','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (127,'路易·西霍尤斯 Louie Psihoyos','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (135,'阿兰·葛斯彭纳 Alain Gsponer','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (136,'阿尔弗雷德·希区柯克 Alfred Hitchcock','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (139,'陈凯歌 Kaige Chen','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (145,'马克·赫尔曼 Mark Herman','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (146,'马基德·马基迪 Majid Majidi','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (147,'黄东赫 Dong-hyuk Hwang','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (149,'黑泽明 Akira Kurosawa','','',0,NULL,NULL);
-- 删除脏数据：空名字主创 ID 150（爬虫错误生成）
-- INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (150,'','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (157,'丁建华 Jianhua Din','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (159,'三船敏郎 Toshirô Mifune','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (161,'严志媛 Ji-won Uhm ','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (171,'于是之 Shizhi Yu','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (173,'亨利·方达 Henry Fonda','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (175,'仲代达矢 Tatsuya Nakadai','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (179,'伊利亚·伍德 Elijah Wood','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (187,'何','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (196,'入野自由 Miy','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (204,'刘德华 Andy Lau','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (205,'刘晓庆 Xiaoqing Liu','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (207,'加利·艾','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (208,'劳拉·琳妮 Lau','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (214,'吕晓禾 Xiaohe Lü','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (225,'唐国强 Guoqiang Tang','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (237,'姜武 Wu Jiang','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (239,'娜塔莉·波特曼 ','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (241,'孔侑 Yoo Gong','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (245,'安东尼·博金斯 Antho','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (248,'宋康昊 Kang-ho Song','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (249,'宝拉·柯特莱西 Paola Corte','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (250,'富润生 Runsheng Fu','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (251,'尊龙 John Lone','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (259,'巩俐 Li Gong','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (270,'张丰毅 Fengyi Zha','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (272,'张国荣 Leslie Cheung','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (279,'志村乔 ','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (294,'本·贝尔特 Ben Burtt','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (326,'柊瑠美 Rumi Hîragi','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (327,'查理·卓别林 Charles Chaplin ','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (334,'梁朝伟 Tony Leung Chiu W','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (336,'梁正晖 Zhenghui ','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (344,'汤姆·汉克斯 Tom Hanks','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (349,'泰隆·鲍华 Tyrone Power','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (354,'牛振华 Zhenhua N','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (361,'玛琳·','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (362,'理查·基尔 Richard Ger','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (379,'罗伯托·贝尼尼 Roberto Beni','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (387,'艾丽','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (389,'艾德里安·布洛迪 Adrien Brod','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (400,'莱昂纳多·迪卡普里奥 Le','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (401,'莱昂纳多·迪卡普里奥 Leonardo','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (409,'葛优 You Ge','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (410,'蒂姆·罗宾斯 Tim Robbins','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (411,'蒂姆·罗斯 Tim Roth','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (413,'蓝天野 T','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (415,'薛景求 Kyung-gu Sol','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (416,'西恩','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (417,'让-巴蒂斯特·莫尼','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (418,'让·雷诺 Jean Reno','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (419,'费','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (423,'路易·西霍尤斯 Louie Psihoyo','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (428,'连姆·尼森 Liam Neeson','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (430,'邱岳峰 Yuefeng Qiu','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (433,'郑在石','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (434,'郑有美 Yu-mi Jung','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (435,'郑榕 Rong Zhen','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (437,'金·凯瑞 Jim Carrey','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (439,'金妮弗·','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (444,'金英爱 Yeong-ae','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (449,'阿努克·斯特芬 Anuk Steffen','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (450,'阿尔·帕西诺 A','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (453,'阿萨·巴特菲尔德 Asa Butterfield ','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (456,'陈','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (462,'雷·沃纳尔 Leigh Whannell','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (464,'香川照之 Teruyuki Kagawa','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (466,'马丁','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (468,'马修·麦康纳 Matthew Mc','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (474,'马龙·白兰度 M','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (478,'默罕默德·阿米尔·纳吉 Mohamma','','',0,NULL,NULL);
-- INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (479,'未知导演','','',0,NULL,NULL);
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (480,'拜伦·霍华德','Byron Howard','',1,NULL,'美国动画导演，代表作《疯狂动物城》《魔发奇缘》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (481,'刘伟强','Andrew Lau','',1,NULL,'中国香港导演、摄影师，代表作《无间道》系列');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (482,'麦兆辉','Alan Mak','',1,NULL,'中国香港导演、编剧，代表作《无间道》系列');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (483,'奥利维·纳卡什','Olivier Nakache','',1,NULL,'法国导演、编剧，代表作《触不可及》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (484,'维克多·弗莱明','Victor Fleming','',1,NULL,'美国导演，代表作《乱世佳人》《绿野仙踪》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (485,'弗洛里安·亨克尔·冯·多纳斯马尔克','Florian Henckel von Donnersmarck','',1,NULL,'德国导演、编剧，代表作《窃听风暴》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (486,'王树忱','Wang Shuchen','',1,NULL,'中国动画导演，代表作《天书奇谭》《哪吒闹海》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (487,'严定宪','Yan Dingxian','',1,NULL,'中国动画导演，代表作《哪吒闹海》《大闹天宫》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (488,'黄建新','Huang Jianxin','',1,NULL,'中国导演，代表作《背靠背，脸对脸》《黑炮事件》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (489,'金妮弗·古德温','Ginnifer Goodwin','',2,NULL,'美国演员，配音《疯狂动物城》朱迪');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (490,'杰森·贝特曼','Jason Bateman','',1,NULL,'美国演员，配音《疯狂动物城》尼克');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (491,'刘德华','Andy Lau','',1,NULL,'中国香港演员、歌手，代表作《无间道》《天下无贼》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (492,'梁朝伟','Tony Leung','',1,NULL,'中国香港演员，代表作《无间道》《花样年华》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (493,'黄秋生','Anthony Wong','',1,NULL,'中国香港演员，代表作《无间道》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (494,'弗朗索瓦·克鲁塞','François Cluzet','',1,NULL,'法国演员，代表作《触不可及》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (495,'奥玛·希','Omar Sy','',1,NULL,'法国演员，代表作《触不可及》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (496,'费雯·丽','Vivien Leigh','',2,NULL,'英国演员，代表作《乱世佳人》《欲望号街车》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (497,'克拉克·盖博','Clark Gable','',1,NULL,'美国演员，代表作《乱世佳人》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (498,'乌尔里希·穆埃','Ulrich Mühe','',1,NULL,'德国演员，代表作《窃听风暴》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (499,'牛振华','Niu Zhenhua','',1,NULL,'中国演员，代表作《背靠背，脸对脸》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (500,'汤姆·汉克斯','Tom Hanks','',1,NULL,'美国演员，代表作《阿甘正传》《费城故事》《拯救大兵瑞恩》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (501,'罗宾·怀特','Robin Wright','',2,NULL,'美国演员，代表作《阿甘正传》《纸牌屋》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (502,'丹尼尔·雷德克里夫','Daniel Radcliffe','',1,NULL,'英国演员，代表作《哈利·波特》系列');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (503,'周星驰','Stephen Chow','',1,NULL,'中国香港演员、导演，代表作《大话西游》《功夫》《喜剧之王》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (504,'朱茵','Athena Chu','',2,NULL,'中国香港演员，代表作《大话西游》紫霞仙子');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (505,'林青霞','Brigitte Lin','',2,NULL,'中国台湾演员，代表作《笑傲江湖》《东邪西毒》');
INSERT INTO `t_celebrity` (`id`, `name`, `english_name`, `avatar`, `gender`, `birthday`, `description`) VALUES (506,'张国荣','Leslie Cheung','',1,NULL,'中国香港演员、歌手，代表作《霸王别姬》《阿飞正传》《春光乍泄》');
/*!40000 ALTER TABLE `t_celebrity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_movie_genre`
--

DROP TABLE IF EXISTS `t_movie_genre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_movie_genre` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `movie_id` bigint(20) NOT NULL,
  `genre_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_movie_genre` (`movie_id`,`genre_id`),
  KEY `idx_genre_id` (`genre_id`)
) ENGINE=InnoDB AUTO_INCREMENT=604 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='电影-类型关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_movie_genre`
--

LOCK TABLES `t_movie_genre` WRITE;
/*!40000 ALTER TABLE `t_movie_genre` DISABLE KEYS */;
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (2,1,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (1,1,9);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (3,2,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (4,2,6);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (5,3,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (6,3,6);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (7,4,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (8,4,6);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (9,5,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (10,5,7);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (11,5,10);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (13,6,2);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (12,6,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (14,6,6);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (15,6,12);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (16,7,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (17,7,4);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (18,7,11);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (20,8,1);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (19,8,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (21,8,9);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (22,9,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (23,9,4);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (24,9,8);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (25,9,11);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (26,10,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (27,10,4);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (28,11,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (30,11,12);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (29,11,13);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (31,12,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (32,13,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (33,14,2);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (34,14,7);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (35,14,11);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (39,15,4);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (40,15,7);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (41,15,11);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (42,16,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (43,17,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (44,17,9);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (45,18,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (47,18,8);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (46,18,9);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (54,19,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (56,20,2);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (55,20,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (57,21,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (58,21,9);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (59,22,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (60,22,13);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (68,23,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (69,23,13);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (70,23,15);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (79,24,1);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (78,24,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (80,24,10);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (81,24,11);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (84,25,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (86,25,6);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (87,25,12);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (85,25,13);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (99,26,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (100,27,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (101,27,11);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (102,27,15);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (103,28,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (110,29,2);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (109,29,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (116,30,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (117,30,12);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (130,31,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (131,31,7);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (132,31,10);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (142,32,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (143,32,9);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (150,33,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (158,34,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (159,34,12);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (167,35,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (168,35,8);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (189,36,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (190,36,15);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (198,37,2);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (197,37,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (199,37,13);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (225,38,2);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (224,38,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (226,38,6);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (232,39,14);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (250,40,7);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (251,40,10);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (264,41,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (265,41,13);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (344,42,7);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (345,42,10);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (343,42,11);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (371,43,1);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (373,43,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (372,43,11);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (385,44,5);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (384,44,8);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (392,45,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (412,46,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (413,46,12);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (421,47,5);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (420,47,8);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (478,48,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (479,48,6);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (486,49,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (516,50,2);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (517,50,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (518,50,6);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (602,51,3);
INSERT INTO `t_movie_genre` (`id`, `movie_id`, `genre_id`) VALUES (603,51,6);
/*!40000 ALTER TABLE `t_movie_genre` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_movie_celebrity`
--

DROP TABLE IF EXISTS `t_movie_celebrity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_movie_celebrity` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `movie_id` bigint(20) NOT NULL,
  `celebrity_id` bigint(20) NOT NULL,
  `role_type` tinyint(4) NOT NULL DEFAULT '1' COMMENT '角色: 1-演员, 2-导演',
  `role_name` varchar(100) DEFAULT '' COMMENT '饰演角色名',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_movie_celeb` (`movie_id`,`celebrity_id`,`role_type`),
  KEY `idx_celebrity_id` (`celebrity_id`)
) ENGINE=InnoDB AUTO_INCREMENT=644 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='电影-主创关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_movie_celebrity`
--

LOCK TABLES `t_movie_celebrity` WRITE;
/*!40000 ALTER TABLE `t_movie_celebrity` DISABLE KEYS */;
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (1,1,46,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (2,2,139,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (3,3,117,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (4,4,107,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (5,5,39,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (6,6,105,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (7,7,16,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (8,8,22,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (9,9,16,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (10,10,50,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (11,11,21,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (12,12,113,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (13,13,69,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (15,15,37,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (16,16,14,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (17,18,87,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (19,19,147,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (20,21,47,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (21,22,125,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (25,23,49,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (28,24,51,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (32,26,116,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (33,27,135,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (34,28,76,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (37,29,31,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (40,30,109,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (47,31,4,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (50,32,47,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (53,33,78,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (57,34,145,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (61,35,48,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (70,36,146,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (72,37,38,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (83,38,83,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (86,39,127,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (97,41,124,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (136,43,149,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (141,44,136,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (150,46,123,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (154,47,120,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (172,48,123,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (174,49,100,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (187,50,83,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (221,1,410,1,'');
-- INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (222,1,150,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (223,2,272,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (224,2,270,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (225,3,401,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (226,4,344,1,'');
-- INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (227,4,150,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (228,5,326,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (229,5,196,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (230,6,379,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (231,7,468,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (232,8,418,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (233,8,239,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (234,9,400,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (235,10,437,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (236,10,208,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (237,11,428,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (238,12,362,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (239,13,411,1,'');
-- INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (240,13,150,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (241,14,439,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (244,15,294,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (245,15,387,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (246,16,417,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (247,17,204,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (248,17,334,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (249,18,349,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (250,18,361,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (254,19,241,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (255,19,434,1,'');
-- INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (256,19,150,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (257,21,474,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (258,22,251,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (259,22,456,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (266,23,409,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (267,23,259,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (268,23,237,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (272,24,179,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (273,24,416,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (277,25,419,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (284,26,173,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (285,26,466,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (286,27,449,1,'');
-- INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (287,27,150,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (288,28,415,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (289,28,161,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (293,29,31,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (294,29,464,1,'');
-- INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (295,29,150,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (300,30,389,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (313,31,430,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (314,31,250,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (319,32,450,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (325,33,248,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (326,33,444,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (333,34,453,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (352,36,478,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (355,37,249,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (375,38,327,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (380,39,423,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (397,40,157,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (402,41,171,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (403,41,435,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (404,41,413,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (458,42,336,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (480,43,159,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (481,43,279,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (487,44,245,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (491,45,354,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (507,46,214,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (508,46,225,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (509,46,187,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (514,47,462,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (515,47,207,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (553,48,205,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (554,48,31,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (555,48,433,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (558,49,175,1,'');
-- INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (559,49,150,1,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (586,50,327,1,'');
-- INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (643,51,479,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (644,14,480,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (645,17,481,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (646,17,482,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (647,20,483,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (648,25,484,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (649,35,485,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (650,40,486,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (651,42,487,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (652,45,488,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (653,14,489,1,'朱迪·霍普斯');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (654,14,490,1,'尼克·王尔德');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (655,17,491,1,'刘建明');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (656,17,492,1,'陈永仁');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (657,17,493,1,'黄志诚');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (658,20,494,1,'菲利普');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (659,20,495,1,'德瑞斯');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (660,25,496,1,'斯嘉丽');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (661,25,497,1,'瑞德');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (662,35,498,1,'维斯勒');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (663,45,499,1,'王双立');
-- 补全原本关联到空名字 ID 150 的电影
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (664,4,500,1,'阿甘');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (665,4,501,1,'珍妮');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (666,13,502,1,'哈利·波特');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (667,19,503,1,'至尊宝');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (668,19,504,1,'紫霞仙子');
-- 给阿嬷的情书
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (669,51,505,2,'');
INSERT INTO `t_movie_celebrity` (`id`, `movie_id`, `celebrity_id`, `role_type`, `role_name`) VALUES (670,51,506,1,'');
/*!40000 ALTER TABLE `t_movie_celebrity` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- ============ 补全缺失的导演文本字段 ============
UPDATE `t_movie` SET `director` = '拜伦·霍华德、里奇·摩尔' WHERE `id` = 14;
UPDATE `t_movie` SET `director` = '刘伟强、麦兆辉' WHERE `id` = 17;
UPDATE `t_movie` SET `director` = '奥利维·纳卡什、艾力克·托兰达' WHERE `id` = 20;
UPDATE `t_movie` SET `director` = '维克多·弗莱明' WHERE `id` = 25;
UPDATE `t_movie` SET `director` = '弗洛里安·亨克尔·冯·多纳斯马尔克' WHERE `id` = 35;
UPDATE `t_movie` SET `director` = '王树忱、钱运达' WHERE `id` = 40;
UPDATE `t_movie` SET `director` = '严定宪、徐景达' WHERE `id` = 42;
UPDATE `t_movie` SET `director` = '黄建新、杨亚洲' WHERE `id` = 45;
UPDATE `t_movie` SET `director` = '林青霞' WHERE `id` = 51;
UPDATE `t_movie` SET `is_vip` = 1 WHERE `id` = 51;

-- ============ 补全视频路径 ============
UPDATE `t_movie` SET `video_url` = CONCAT('/videos/', id, '.mp4');

-- ============ 清洗主创名字：去掉英文，只保留中文 ============
-- 找到第一个 ASCII 字母的位置，从此处切分
UPDATE `t_celebrity` SET
  `name` = TRIM(SUBSTRING(`name`, 1,
    REGEXP_INSTR(`name`, '[a-zA-Z]') - 1
  )),
  `english_name` = TRIM(SUBSTRING(`name`,
    REGEXP_INSTR(`name`, '[a-zA-Z]')
  ))
WHERE `name` REGEXP '[a-zA-Z]' AND `name` REGEXP '^[^a-zA-Z]';

-- 修复被截断的单字名字（爬虫提取错误）
UPDATE `t_celebrity` SET `name` = '何伟', `english_name` = 'He Wei' WHERE `id` = 187;
UPDATE `t_celebrity` SET `name` = '艾丽·范塔', `english_name` = 'Elissa Knight' WHERE `id` = 387;
UPDATE `t_celebrity` SET `name` = '西恩·奥斯汀', `english_name` = 'Sean Astin' WHERE `id` = 416;
UPDATE `t_celebrity` SET `name` = '费雯·丽', `english_name` = 'Vivien Leigh' WHERE `id` = 419;
UPDATE `t_celebrity` SET `name` = '陈冲', `english_name` = 'Joan Chen' WHERE `id` = 456;
UPDATE `t_celebrity` SET `name` = '马丁·鲍尔萨姆', `english_name` = 'Martin Balsam' WHERE `id` = 466;

