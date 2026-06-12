package cn.edu.scnu.service;

import cn.edu.scnu.entity.Movie;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

public interface MovieService extends IService<Movie> {

    IPage<Movie> getMoviePage(int page, int size, Long genreId, String region, String sort);

    List<Movie> getMoviesByCelebrityId(Long celebrityId);

    List<Movie> getTopMovies(int limit);

    List<Movie> getTopByWeeklyPlays(int limit);

    List<Movie> getTopMoviesByScore(int limit);
}
