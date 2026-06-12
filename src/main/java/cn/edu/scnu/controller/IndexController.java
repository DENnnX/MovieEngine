package cn.edu.scnu.controller;

import cn.edu.scnu.entity.Movie;
import cn.edu.scnu.service.MovieService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
@RequiredArgsConstructor
public class IndexController {

    private final MovieService movieService;

    @GetMapping({"/", "/index"})
    public String index(Model model) {
        // 热播 Top 12（按本周播放量）
        List<Movie> hotMovies = movieService.getTopByWeeklyPlays(12);
        // 好评 Top 12
        List<Movie> highScoreMovies = movieService.getTopMoviesByScore(12);

        model.addAttribute("hotMovies", hotMovies);
        model.addAttribute("highScoreMovies", highScoreMovies);
        return "index";
    }
}
