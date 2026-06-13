package cn.edu.scnu.controller;

import cn.edu.scnu.entity.Celebrity;
import cn.edu.scnu.entity.Genre;
import cn.edu.scnu.entity.Movie;
import cn.edu.scnu.entity.MovieCelebrity;
import cn.edu.scnu.mapper.CelebrityMapper;
import cn.edu.scnu.mapper.GenreMapper;
import cn.edu.scnu.mapper.MovieCelebrityMapper;
import cn.edu.scnu.mapper.MovieMapper;
import cn.edu.scnu.service.MovieService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/movie")
@RequiredArgsConstructor
public class MovieController {

    private final MovieService movieService;
    private final GenreMapper genreMapper;
    private final MovieMapper movieMapper;
    private final CelebrityMapper celebrityMapper;
    private final MovieCelebrityMapper movieCelebrityMapper;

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

    /**
     * 搜索结果页（展示电影卡片）
     */
    @GetMapping("/search")
    public String searchPage(@RequestParam String keyword,
                             @RequestParam(defaultValue = "fuzzy") String mode,
                             Model model) {
        List<Movie> results = searchMovies(keyword, mode);
        model.addAttribute("keyword", keyword);
        model.addAttribute("mode", mode);
        model.addAttribute("movies", results);
        return "movie/search";
    }

    @GetMapping("/detail/{id}")
    public String detail(@PathVariable Long id, Model model) {
        Movie movie = movieService.getById(id);
        model.addAttribute("movie", movie);

        // 查询该电影的主创关联
        List<MovieCelebrity> relations = movieCelebrityMapper.selectList(
                new LambdaQueryWrapper<MovieCelebrity>().eq(MovieCelebrity::getMovieId, id));

        // 导演（role_type=2）
        List<Celebrity> directors = relations.stream()
                .filter(r -> r.getRoleType() == 2)
                .map(r -> celebrityMapper.selectById(r.getCelebrityId()))
                .filter(c -> c != null)
                .collect(Collectors.toList());

        // 主演（role_type=1，最多显示5位）
        List<Celebrity> actors = relations.stream()
                .filter(r -> r.getRoleType() == 1)
                .map(r -> celebrityMapper.selectById(r.getCelebrityId()))
                .filter(c -> c != null)
                .limit(5)
                .collect(Collectors.toList());

        model.addAttribute("directors", directors);
        model.addAttribute("actors", actors);
        return "movie/detail";
    }

    /**
     * 搜索 API（返回 JSON，供导航栏下拉使用）
     */
    @GetMapping("/search/json")
    @ResponseBody
    public List<Map<String, Object>> searchJson(@RequestParam String keyword,
                                                @RequestParam(defaultValue = "fuzzy") String mode) {
        return searchMovies(keyword, mode).stream().map(m -> {
            Map<String, Object> map = new HashMap<>();
            map.put("id", m.getId());
            map.put("title", m.getTitle() != null ? m.getTitle() : "");
            map.put("score", m.getScore() != null ? m.getScore().toString() : "0");
            map.put("region", m.getRegion() != null ? m.getRegion() : "");
            map.put("isVip", m.getIsVip() != null ? m.getIsVip() : 0);
            return map;
        }).collect(Collectors.toList());
    }

    /**
     * 搜索核心逻辑（电影名 + 主创名，自动识别）
     */
    private List<Movie> searchMovies(String keyword, String mode) {
        List<Movie> results = new ArrayList<>();

        // 1. 按电影名搜索
        LambdaQueryWrapper<Movie> mw = new LambdaQueryWrapper<Movie>().eq(Movie::getStatus, 1);
        if ("exact".equals(mode)) {
            mw.eq(Movie::getTitle, keyword);
        } else {
            mw.like(Movie::getTitle, keyword);
        }
        results.addAll(movieMapper.selectList(mw));

        // 2. 按主创名搜索，找到关联电影
        LambdaQueryWrapper<Celebrity> cw = new LambdaQueryWrapper<>();
        if ("exact".equals(mode)) {
            cw.eq(Celebrity::getName, keyword);
        } else {
            cw.like(Celebrity::getName, keyword);
        }
        for (Celebrity c : celebrityMapper.selectList(cw)) {
            for (Long mid : movieCelebrityMapper.selectMovieIdsByCelebrityId(c.getId())) {
                if (results.stream().noneMatch(r -> r.getId().equals(mid))) {
                    Movie m = movieService.getById(mid);
                    if (m != null) results.add(m);
                }
            }
        }
        return results;
    }
}
