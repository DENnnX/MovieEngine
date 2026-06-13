package cn.edu.scnu.service;

import java.util.Map;

/**
 * Redis 实时播放量统计服务
 * 使用 Redis Hash 记录每日每部电影的播放次数
 */
public interface RedisPlayCountService {

    /**
     * 记录一次播放（Redis HINCRBY，原子操作）
     * @param movieId 电影ID
     */
    void recordPlay(Long movieId);

    /**
     * 获取某一天的播放量统计
     * @param date 日期，格式 yyyy-MM-dd
     * @return Map<电影ID, 播放次数>
     */
    Map<Long, Long> getDailyPlays(String date);

    /**
     * 获取最近 N 天每天的总播放量（用于折线图）
     * @param days 天数
     * @return Map<日期, 总播放量>
     */
    Map<String, Long> getDailyTotalPlays(int days);

    /**
     * 获取某部电影最近 N 天的播放量趋势
     * @param movieId 电影ID
     * @param days 天数
     * @return Map<日期, 播放量>
     */
    Map<String, Long> getMovieDailyTrend(Long movieId, int days);

    /**
     * 同步 Redis 数据到 MySQL（定时任务调用）
     */
    void syncToMySQL();
}
