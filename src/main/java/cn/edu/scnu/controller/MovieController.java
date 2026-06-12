package cn.edu.scnu.controller;

import cn.edu.scnu.entity.Genre;
import cn.edu.scnu.entity.Movie;
import cn.edu.scnu.mapper.GenreMapper;
import cn.edu.scnu.mapper.MovieMapper;
import cn.edu.scnu.service.MovieService;
import com.baomidou.mybatisplus.core.metadata.IPage;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
@RequestMapping("/movie")
@RequiredArgsConstructor
public class MovieController {

    private final MovieService movieService;
    private final GenreMapper genreMapper;
    private final MovieMapper movieMapper;

    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1") Integer page,
                       @RequestParam(required = false) Long genreId,
                       @RequestParam(required = false) String region,
                       @RequestParam(required = false) String sort,
                       Model model) {
        IPage<Movie> moviePage = movieService.getMoviePage(page, 12, genreId, region, sort);
        List<Genre> genres = genreMapper.selectList(null);
        List<String> regions = movieMapper.getDistinctRegions();

        model.addAttribute("page", moviePage);
        model.addAttribute("genres", genres);
        model.addAttribute("regions", regions);
        model.addAttribute("genreId", genreId);
        model.addAttribute("region", region);
        model.addAttribute("sort", sort);
        return "movie/list";
    }

    @GetMapping("/detail/{id}")
    public String detail(@PathVariable Long id, Model model) {
        Movie movie = movieService.getById(id);
        model.addAttribute("movie", movie);
        return "movie/detail";
    }
}
