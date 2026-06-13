package cn.edu.scnu.controller;

import cn.edu.scnu.entity.Movie;
import cn.edu.scnu.entity.User;
import cn.edu.scnu.mapper.MovieMapper;
import cn.edu.scnu.service.MovieService;
import cn.edu.scnu.service.RedisPlayCountService;
import cn.edu.scnu.service.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import java.time.LocalDateTime;

@Controller
@RequestMapping("/play")
@RequiredArgsConstructor
public class PlayController {

    private final MovieService movieService;
    private final UserService userService;
    private final MovieMapper movieMapper;
    private final RedisPlayCountService redisPlayCountService;

    @GetMapping("/{movieId}")
    public String play(@PathVariable Long movieId,
                       Authentication auth,
                       Model model) {
        Movie movie = movieService.getById(movieId);
        if (movie == null) return "redirect:/movie/list";
        model.addAttribute("movie", movie);

        // 无论是否VIP，先增加播放量（MySQL 排行榜字段）
        movieMapper.incrementPlayCount(movieId);
        movieMapper.incrementWeeklyPlays(movieId);
        movieMapper.incrementMonthlyPlays(movieId);

        // Redis 实时播放量统计（用于折线图，Redis 不可用时不影响播放）
        try {
            redisPlayCountService.recordPlay(movieId);
        } catch (Exception ignored) {}

        // VIP 影片权限拦截：非VIP用户看VIP电影→跳转充值页
        if (movie.getIsVip() == 1) {
            if (auth == null) return "redirect:/login";
            User user = userService.getByUsername(auth.getName());
            boolean isVip = user.getRole() == 1
                    && user.getVipExpire() != null
                    && user.getVipExpire().isAfter(LocalDateTime.now());
            if (!isVip) {
                model.addAttribute("needVip", true);
                return "play/need_vip";
            }
        }

        return "play/player";
    }
}
