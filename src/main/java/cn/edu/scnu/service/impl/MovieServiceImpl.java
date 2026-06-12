package cn.edu.scnu.service.impl;

import cn.edu.scnu.entity.Movie;
import cn.edu.scnu.entity.MovieGenre;
import cn.edu.scnu.mapper.MovieCelebrityMapper;
import cn.edu.scnu.mapper.MovieGenreMapper;
import cn.edu.scnu.mapper.MovieMapper;
import cn.edu.scnu.service.MovieService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class MovieServiceImpl extends ServiceImpl<MovieMapper, Movie> implements MovieService {

    private final MovieGenreMapper movieGenreMapper;
    private final MovieCelebrityMapper movieCelebrityMapper;

    @Override
    public IPage<Movie> getMoviePage(int page, int size, Long genreId, String region, String sort) {
        Page<Movie> pageParam = new Page<>(page, size);
        LambdaQueryWrapper<Movie> wrapper = new LambdaQueryWrapper<Movie>()
                .eq(Movie::getStatus, 1);

        // 排序方式
        if ("score".equals(sort)) {
            wrapper.orderByDesc(Movie::getScore);
        } else {
            // 热播排行：按本周播放量排序
            wrapper.orderByDesc(Movie::getWeeklyPlays);
        }

        if (genreId != null) {
            List<Long> movieIds = movieGenreMapper.selectList(
                    new LambdaQueryWrapper<MovieGenre>().eq(MovieGenre::getGenreId, genreId)
            ).stream().map(MovieGenre::getMovieId).toList();
            if (movieIds.isEmpty()) {
                return new Page<>(page, size);
            }
            wrapper.in(Movie::getId, movieIds);
        }
        if (region != null && !region.isBlank()) {
            wrapper.eq(Movie::getRegion, region);
        }
        return baseMapper.selectPage(pageParam, wrapper);
    }

    @Override
    public List<Movie> getMoviesByCelebrityId(Long celebrityId) {
        List<Long> movieIds = movieCelebrityMapper.selectMovieIdsByCelebrityId(celebrityId);
        if (movieIds.isEmpty()) {
            return List.of();
        }
        return listByIds(movieIds);
    }

    @Override
    public List<Movie> getTopMovies(int limit) {
        return list(new LambdaQueryWrapper<Movie>()
                .eq(Movie::getStatus, 1)
                .orderByDesc(Movie::getPlayCount)
                .last("LIMIT " + limit));
    }

    @Override
    public List<Movie> getTopByWeeklyPlays(int limit) {
        return list(new LambdaQueryWrapper<Movie>()
                .eq(Movie::getStatus, 1)
                .orderByDesc(Movie::getWeeklyPlays)
                .last("LIMIT " + limit));
    }

    @Override
    public List<Movie> getTopMoviesByScore(int limit) {
        return list(new LambdaQueryWrapper<Movie>()
                .eq(Movie::getStatus, 1)
                .orderByDesc(Movie::getScore)
                .last("LIMIT " + limit));
    }
}
