package cn.edu.scnu.controller;

import cn.edu.scnu.entity.Movie;
import cn.edu.scnu.service.MovieService;
import lombok.RequiredArgsConstructor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/api/ai")
@RequiredArgsConstructor
public class AiController {

    private final MovieService movieService;

    @Autowired(required = false)
    private ChatClient.Builder chatClientBuilder;

    @PostMapping("/recommend")
    @ResponseBody
    public String recommend(@RequestParam String preference) {
        if (chatClientBuilder == null) {
            return "AI 功能暂未配置，请在 application.yml 中设置 spring.ai.openai 相关参数";
        }
        List<String> movieNames = movieService.list().stream()
                .map(Movie::getTitle)
                .collect(Collectors.toList());

        String prompt = """
                你是一个电影推荐助手。以下是我们的电影库：%s
                用户偏好：%s
                请从电影库中推荐3部最合适的电影，并说明推荐理由。用中文回答。
                """.formatted(String.join("、", movieNames), preference);

        return chatClientBuilder.build().prompt(prompt).call().content();
    }

    @PostMapping("/ask")
    @ResponseBody
    public String ask(@RequestParam String question) {
        if (chatClientBuilder == null) {
            return "AI 功能暂未配置，请在 application.yml 中设置 spring.ai.openai 相关参数";
        }
        String prompt = "你是一个电影知识助手。请用中文回答以下电影相关问题：\n" + question;
        return chatClientBuilder.build().prompt(prompt).call().content();
    }
}
