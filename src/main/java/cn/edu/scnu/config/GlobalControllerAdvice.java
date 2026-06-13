package cn.edu.scnu.config;

import cn.edu.scnu.entity.User;
import cn.edu.scnu.service.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

/**
 * 全局 Model 注入：让所有 Thymeleaf 模板都能拿到当前登录用户信息
 */
@ControllerAdvice
@RequiredArgsConstructor
public class GlobalControllerAdvice {

    private final UserService userService;

    /**
     * 注入当前登录用户（数据库实时数据，非 SecurityContext 缓存）
     * 模板中用 ${currentUser} 访问，用完判空即可
     */
    @ModelAttribute("currentUser")
    public User currentUser() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !auth.isAuthenticated() || "anonymousUser".equals(auth.getPrincipal())) {
            return null;
        }
        return userService.getByUsername(auth.getName());
    }
}
