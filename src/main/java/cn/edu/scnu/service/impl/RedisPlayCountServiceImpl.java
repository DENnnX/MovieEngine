package cn.edu.scnu.service.impl;

import cn.edu.scnu.entity.PlayRecord;
import cn.edu.scnu.mapper.PlayRecordMapper;
import cn.edu.scnu.service.RedisPlayCountService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * Redis 实时播放量统计实现
 * Key 格式: play:daily:{yyyy-MM-dd} (Hash, field=movieId, value=count)
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class RedisPlayCountServiceImpl implements RedisPlayCountService {

    private final StringRedisTemplate redisTemplate;
    private final PlayRecordMapper playRecordMapper;

    private static final String KEY_PREFIX = "play:daily:";
    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd");

    @Override
    public void recordPlay(Long movieId) {
        String key = KEY_PREFIX + LocalDate.now().format(FMT);
        redisTemplate.opsForHash().increment(key, movieId.toString(), 1);
    }

    @Override
    @SuppressWarnings("unchecked")
    public Map<Long, Long> getDailyPlays(String date) {
        String key = KEY_PREFIX + date;
        Map<Object, Object> entries = redisTemplate.opsForHash().entries(key);
        Map<Long, Long> result = new LinkedHashMap<>();
        entries.forEach((k, v) -> {
            try {
                result.put(Long.parseLong(k.toString()), Long.parseLong(v.toString()));
            } catch (NumberFormatException ignored) {}
        });
        return result;
    }

    @Override
    public Map<String, Long> getDailyTotalPlays(int days) {
        Map<String, Long> result = new LinkedHashMap<>();
        LocalDate today = LocalDate.now();
        for (int i = days - 1; i >= 0; i--) {
            String date = today.minusDays(i).format(FMT);
            Map<Long, Long> daily = getDailyPlays(date);
            long total = daily.values().stream().mapToLong(Long::longValue).sum();
            result.put(date, total);
        }
        return result;
    }

    @Override
    public Map<String, Long> getMovieDailyTrend(Long movieId, int days) {
        Map<String, Long> result = new LinkedHashMap<>();
        LocalDate today = LocalDate.now();
        for (int i = days - 1; i >= 0; i--) {
            String date = today.minusDays(i).format(FMT);
            String key = KEY_PREFIX + date;
            Object val = redisTemplate.opsForHash().get(key, movieId.toString());
            long count = val != null ? Long.parseLong(val.toString()) : 0;
            result.put(date, count);
        }
        return result;
    }

    @Override
    public void syncToMySQL() {
        // 同步昨天及之前的数据（今天的数据还在增长，不同步）
        LocalDate yesterday = LocalDate.now().minusDays(1);
        String date = yesterday.format(FMT);
        Map<Long, Long> daily = getDailyPlays(date);
        if (daily.isEmpty()) return;

        int count = 0;
        for (Map.Entry<Long, Long> entry : daily.entrySet()) {
            for (long i = 0; i < entry.getValue(); i++) {
                PlayRecord record = new PlayRecord();
                record.setUserId(0L); // 匿名播放
                record.setMovieId(entry.getKey());
                record.setPlayTime(yesterday.atStartOfDay());
                record.setProgress(0);
                playRecordMapper.insert(record);
                count++;
            }
        }
        log.info("Redis 播放数据同步到 MySQL: 日期={}, 记录数={}", date, count);
    }
}
