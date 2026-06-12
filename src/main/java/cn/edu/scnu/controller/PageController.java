package cn.edu.scnu.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

/**
 * 纯页面路由（无业务逻辑，只返回模板名）
 */
@Controller
public class PageController {

    @GetMapping("/chart")
    public String chartPage() {
        return "chart/index";
    }

    @GetMapping("/ai/recommend")
    public String aiRecommendPage() {
        return "ai/recommend";
    }
}
