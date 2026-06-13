package cn.edu.scnu.controller;

import cn.edu.scnu.service.AiRecommendService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import reactor.core.publisher.Flux;

@Controller
@RequestMapping("/api/ai")
@RequiredArgsConstructor
public class AiController {

    private final AiRecommendService aiRecommendService;

    /**
     * AI 电影推荐（同步，返回纯文本）
     */
    @PostMapping("/recommend")
    @ResponseBody
    public String recommend(@RequestParam String preference) {
        return aiRecommendService.recommend(preference);
    }

    /**
     * AI 电影问答（同步，返回纯文本）
     */
    @PostMapping("/ask")
    @ResponseBody
    public String ask(@RequestParam String question) {
        return aiRecommendService.ask(question);
    }

    /**
     * AI 统一聊天（SSE 流式输出，自动判断推荐/问答意图）
     */
    @PostMapping(value = "/stream/chat", produces = MediaType.TEXT_EVENT_STREAM_VALUE)
    @ResponseBody
    public Flux<String> streamChat(@RequestParam String message) {
        return aiRecommendService.streamChat(message);
    }

    /**
     * AI 电影推荐（SSE 流式输出，打字机效果）
     */
    @PostMapping(value = "/stream/recommend", produces = MediaType.TEXT_EVENT_STREAM_VALUE)
    @ResponseBody
    public Flux<String> streamRecommend(@RequestParam String preference) {
        return aiRecommendService.streamRecommend(preference);
    }

    /**
     * AI 电影问答（SSE 流式输出，打字机效果）
     */
    @PostMapping(value = "/stream/ask", produces = MediaType.TEXT_EVENT_STREAM_VALUE)
    @ResponseBody
    public Flux<String> streamAsk(@RequestParam String question) {
        return aiRecommendService.streamAsk(question);
    }
}
