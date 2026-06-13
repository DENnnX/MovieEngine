package cn.edu.scnu.controller;

import cn.edu.scnu.entity.Order;
import cn.edu.scnu.entity.User;
import cn.edu.scnu.service.AlipayService;
import cn.edu.scnu.service.OrderService;
import cn.edu.scnu.service.UserService;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.Map;

@Controller
@RequestMapping("/order")
@RequiredArgsConstructor
public class OrderController {

    private final OrderService orderService;
    private final UserService userService;
    private final AlipayService alipayService;

    /** VIP 充值页面 */
    @GetMapping("/vip")
    public String vipPage(Model model) {
        model.addAttribute("plans", Map.of(
                30, new BigDecimal("9.90"),
                90, new BigDecimal("25.00"),
                365, new BigDecimal("88.00")
        ));
        return "order/vip";
    }

    /**
     * 创建订单并跳转支付
     * - 支付宝已配置：返回 HTML 表单（浏览器自动跳转支付宝收银台）
     * - 支付宝未配置：返回 JSON（前端跳转 Mock 支付）
     */
    @PostMapping(value = "/create", produces = MediaType.TEXT_HTML_VALUE)
    @ResponseBody
    public String createOrder(@RequestParam Integer vipDays,
                              Authentication auth) {
        User user = userService.getByUsername(auth.getName());
        BigDecimal amount = switch (vipDays) {
            case 90  -> new BigDecimal("25.00");
            case 365 -> new BigDecimal("88.00");
            default  -> new BigDecimal("9.90");
        };

        Order order = orderService.createOrder(user.getId(), vipDays, amount);

        // 尝试调用支付宝
        String alipayForm = alipayService.createPayForm(
                order.getOrderNo(),
                amount.toPlainString(),
                "MovieEngine VIP充值" + vipDays + "天"
        );
        if (alipayForm != null) {
            return alipayForm; // 返回 HTML，浏览器自动提交到支付宝
        }

        // 支付宝未配置，返回 JSON 走 Mock
        return """
                <script>
                    window.location.href = '/order/mock-pay/%s';
                </script>
                """.formatted(order.getOrderNo());
    }

    /** Mock 支付回调（模拟支付成功） */
    @GetMapping("/mock-pay/{orderNo}")
    public String mockPay(@PathVariable String orderNo, Model model) {
        orderService.handlePaySuccess(orderNo);
        model.addAttribute("success", true);
        model.addAttribute("message", "充值成功！");
        return "order/result";
    }

    /** 支付宝同步回调（return_url） */
    @GetMapping("/return")
    public String payReturn(HttpServletRequest request, Model model) {
        boolean success = alipayService.verifyReturn(request);
        model.addAttribute("success", success);
        model.addAttribute("message", success ? "充值成功！" : "支付验证失败，请联系客服");
        return "order/result";
    }

    /** 支付宝异步通知（notify_url，支付宝服务器调用） */
    @PostMapping("/notify")
    @ResponseBody
    public String payNotify(HttpServletRequest request) {
        return alipayService.handleNotify(request);
    }
}
