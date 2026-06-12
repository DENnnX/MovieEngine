package cn.edu.scnu.controller;

import cn.edu.scnu.entity.Celebrity;
import cn.edu.scnu.entity.Movie;
import cn.edu.scnu.service.CelebrityService;
import cn.edu.scnu.service.MovieService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
@RequestMapping("/celebrity")
@RequiredArgsConstructor
public class CelebrityController {

    private final CelebrityService celebrityService;
    private final MovieService movieService;

    @GetMapping("/search")
    public String search(@RequestParam String keyword,
                         @RequestParam(defaultValue = "fuzzy") String type,
                         Model model) {
        List<Celebrity> celebrities = celebrityService.search(keyword, type);
        model.addAttribute("celebrities", celebrities);
        model.addAttribute("keyword", keyword);
        model.addAttribute("type", type);
        return "celebrity/search";
    }

    @GetMapping("/{id}")
    public String detail(@PathVariable Long id, Model model) {
        Celebrity celebrity = celebrityService.getById(id);
        List<Movie> movies = movieService.getMoviesByCelebrityId(id);
        model.addAttribute("celebrity", celebrity);
        model.addAttribute("movies", movies);
        return "celebrity/detail";
    }
}
