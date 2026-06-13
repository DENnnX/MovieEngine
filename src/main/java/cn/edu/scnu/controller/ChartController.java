package cn.edu.scnu.controller;

import cn.edu.scnu.entity.Movie;
import cn.edu.scnu.mapper.MovieMapper;
import cn.edu.scnu.service.MovieService;
import cn.edu.scnu.service.RedisPlayCountService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/chart")
@RequiredArgsConstructor
public class ChartController {

    private final MovieMapper movieMapper;
    private final MovieService movieService;
    private final RedisPlayCountService redisPlayCountService;

    /** 各类型电影数量分布（饼图数据） */
    @GetMapping("/genre-distribution")
    public Map<String, Object> genreDistribution() {
        List<Map<String, Object>> data = movieMapper.getGenreDistribution();
        Map<String, Object> result = new HashMap<>();
        result.put("names", data.stream().map(d -> d.get("name")).toList());
        result.put("values", data.stream().map(d -> d.get("value")).toList());
        return result;
    }

    /** 各地区电影数量分布（柱状图数据） */
    @GetMapping("/region-distribution")
    public Map<String, Object> regionDistribution() {
        List<Map<String, Object>> data = movieMapper.getRegionDistribution();
        Map<String, Object> result = new HashMap<>();
        result.put("regions", data.stream().map(d -> d.get("region")).toList());
        result.put("counts", data.stream().map(d -> d.get("count")).toList());
        return result;
    }

    /** 最近 N 天每日总播放量趋势（折线图，数据来自 Redis） */
    @GetMapping("/play-trend")
    public Map<String, Object> playTrend() {
        Map<String, Object> result = new HashMap<>();
        try {
            Map<String, Long> trend = redisPlayCountService.getDailyTotalPlays(7);
            result.put("dates", new ArrayList<>(trend.keySet()));
            result.put("counts", new ArrayList<>(trend.values()));
        } catch (Exception e) {
            // Redis 不可用时返回空数据
            result.put("dates", List.of());
            result.put("counts", List.of());
        }
        return result;
    }
}
