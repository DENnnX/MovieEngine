package cn.edu.scnu.config;

import cn.edu.scnu.mapper.MovieMapper;
import cn.edu.scnu.service.RedisPlayCountService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

/**
 * 定时任务：Redis 播放数据同步 + 每周/每月排行榜重置
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class ScheduledTasks {

    private final RedisPlayCountService redisPlayCountService;
    private final MovieMapper movieMapper;

    /** 每天凌晨 2 点：同步前一天的 Redis 播放数据到 MySQL */
    @Scheduled(cron = "0 0 2 * * ?")
    public void syncRedisToMySQL() {
        log.info("开始同步 Redis 播放数据到 MySQL...");
        redisPlayCountService.syncToMySQL();
    }

    /** 每周一凌晨 3 点：重置本周播放量 */
    @Scheduled(cron = "0 0 3 ? * MON")
    public void resetWeekly() {
        movieMapper.resetWeeklyPlays();
        log.info("本周播放量已重置");
    }

    /** 每月 1 号凌晨 3 点：重置本月播放量 */
    @Scheduled(cron = "0 0 3 1 * ?")
    public void resetMonthly() {
        movieMapper.resetMonthlyPlays();
        log.info("本月播放量已重置");
    }
}
