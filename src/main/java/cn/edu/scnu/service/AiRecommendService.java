package cn.edu.scnu.service;

import reactor.core.publisher.Flux;

/**
 * AI 电影推荐与问答服务接口
 */
public interface AiRecommendService {

    /**
     * 判断 AI 是否已配置可用
     */
    boolean isAiAvailable();

    /**
     * AI 电影推荐（同步，返回完整文本）
     */
    String recommend(String preference);

    /**
     * AI 电影问答（同步，返回完整文本）
     */
    String ask(String question);

    /**
     * AI 统一聊天（SSE 流式输出，自动判断推荐/问答意图）
     */
    Flux<String> streamChat(String message);

    /**
     * AI 电影推荐（SSE 流式输出）
     */
    Flux<String> streamRecommend(String preference);

    /**
     * AI 电影问答（SSE 流式输出）
     */
    Flux<String> streamAsk(String question);
}
