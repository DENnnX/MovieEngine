package cn.edu.scnu.service.impl;

import cn.edu.scnu.entity.Movie;
import cn.edu.scnu.mapper.MovieMapper;
import cn.edu.scnu.service.RankService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class RankServiceImpl implements RankService {

    private final MovieMapper movieMapper;

    @Override
    public List<Movie> getWeeklyTop(int n) {
        return movieMapper.selectList(new LambdaQueryWrapper<Movie>()
                .eq(Movie::getStatus, 1)
                .orderByDesc(Movie::getWeeklyPlays)
                .last("LIMIT " + n));
    }

    @Override
    public List<Movie> getMonthlyTop(int n) {
        return movieMapper.selectList(new LambdaQueryWrapper<Movie>()
                .eq(Movie::getStatus, 1)
                .orderByDesc(Movie::getMonthlyPlays)
                .last("LIMIT " + n));
    }

    @Override
    public List<Movie> getAllTimeTop(int n) {
        return movieMapper.selectList(new LambdaQueryWrapper<Movie>()
                .eq(Movie::getStatus, 1)
                .orderByDesc(Movie::getPlayCount)
                .last("LIMIT " + n));
    }

    @Override
    public List<Movie> getTopByScore(int n) {
        return movieMapper.selectList(new LambdaQueryWrapper<Movie>()
                .eq(Movie::getStatus, 1)
                .orderByDesc(Movie::getScore)
                .last("LIMIT " + n));
    }
}
