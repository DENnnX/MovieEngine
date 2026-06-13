package cn.edu.scnu.service.impl;

import cn.edu.scnu.entity.Movie;
import cn.edu.scnu.service.AiRecommendService;
import cn.edu.scnu.service.MovieService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import reactor.core.publisher.Flux;

import java.util.List;
import java.util.stream.Collectors;

/**
 * AI 电影推荐与问答服务实现
 */
@Slf4j
@Service
public class AiRecommendServiceImpl implements AiRecommendService {

    private final MovieService movieService;

    @Autowired(required = false)
    private ChatClient.Builder chatClientBuilder;

    public AiRecommendServiceImpl(MovieService movieService) {
        this.movieService = movieService;
    }

    @Override
    public boolean isAiAvailable() {
        return chatClientBuilder != null;
    }

    /**
     * 获取电影库片名列表，注入 prompt 作为上下文
     */
    private String getMovieNamesContext() {
        List<String> names = movieService.list().stream()
                .map(Movie::getTitle)
                .collect(Collectors.toList());
        return String.join("、", names);
    }

    @Override
    public String recommend(String preference) {
        if (!isAiAvailable()) {
            return "AI 功能暂未配置，请联系管理员设置 API Key。";
        }
        String prompt = buildRecommendPrompt(preference);
        try {
            return chatClientBuilder.build().prompt(prompt).call().content();
        } catch (Exception e) {
            log.error("AI 推荐调用失败", e);
            return "抱歉，AI 服务暂时不可用，请稍后再试。";
        }
    }

    @Override
    public String ask(String question) {
        if (!isAiAvailable()) {
            return "AI 功能暂未配置，请联系管理员设置 API Key。";
        }
        String prompt = buildAskPrompt(question);
        try {
            return chatClientBuilder.build().prompt(prompt).call().content();
        } catch (Exception e) {
            log.error("AI 问答调用失败", e);
            return "抱歉，AI 服务暂时不可用，请稍后再试。";
        }
    }

    @Override
    public Flux<String> streamChat(String message) {
        if (!isAiAvailable()) {
            return Flux.just("AI 功能暂未配置，请联系管理员设置 API Key。");
        }
        String prompt = buildChatPrompt(message);
        return chatClientBuilder.build().prompt(prompt).stream().content();
    }

    @Override
    public Flux<String> streamRecommend(String preference) {
        if (!isAiAvailable()) {
            return Flux.just("AI 功能暂未配置，请联系管理员设置 API Key。");
        }
        String prompt = buildRecommendPrompt(preference);
        return chatClientBuilder.build().prompt(prompt).stream().content();
    }

    @Override
    public Flux<String> streamAsk(String question) {
        if (!isAiAvailable()) {
            return Flux.just("AI 功能暂未配置，请联系管理员设置 API Key。");
        }
        String prompt = buildAskPrompt(question);
        return chatClientBuilder.build().prompt(prompt).stream().content();
    }

    private String buildChatPrompt(String message) {
        return """
                你是电影推荐助手"小影"。你根据用户的问题，灵活判断是推荐电影还是回答电影问题。

                电影库：%s

                规则：
                - 如果用户想要推荐，从电影库中推荐3部并说明理由
                - 如果用户问电影相关问题，给出简洁有条理的回答
                - 只推荐电影库中存在的电影，不要编造
                - 用中文回答，语气友好热情

                用户消息：%s
                """.formatted(getMovieNamesContext(), message);
    }

    private String buildRecommendPrompt(String preference) {
        return """
                你是一个专业的电影推荐助手，名叫"小影"。你的任务是从电影库中为用户推荐合适的电影。

                我们的电影库共有以下影片：%s

                用户的偏好描述：%s

                请完成以下任务：
                1. 从电影库中挑选 3 部最符合用户偏好的电影
                2. 对每部电影简要说明推荐理由（2-3句话）
                3. 最后给一个总结性推荐语

                注意：只能推荐电影库中存在的电影，不要编造电影名。用中文回答，语气友好热情。
                """.formatted(getMovieNamesContext(), preference);
    }

    private String buildAskPrompt(String question) {
        return """
                你是一个电影知识助手，名叫"小影"。你对电影有丰富的知识储备。

                我们的电影库包含以下影片：%s

                请用中文回答以下电影相关问题。如果问题涉及到电影库中的影片，可以重点介绍。
                回答要简洁明了，有条理。

                用户问题：%s
                """.formatted(getMovieNamesContext(), question);
    }
}
