package cn.edu.scnu.service;

import cn.edu.scnu.entity.Movie;
import java.util.List;

public interface RankService {

    List<Movie> getWeeklyTop(int n);
    List<Movie> getMonthlyTop(int n);
    List<Movie> getAllTimeTop(int n);
    List<Movie> getTopByScore(int n);
}
