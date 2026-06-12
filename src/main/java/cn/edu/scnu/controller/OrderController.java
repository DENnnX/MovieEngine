package cn.edu.scnu.controller;

import cn.edu.scnu.entity.Order;
import cn.edu.scnu.entity.User;
import cn.edu.scnu.service.OrderService;
import cn.edu.scnu.service.UserService;
import lombok.RequiredArgsConstructor;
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

    /** 创建订单（Mock 支付） */
    @PostMapping("/create")
    @ResponseBody
    public Order createOrder(@RequestParam Integer vipDays,
                             Authentication auth) {
        User user = userService.getByUsername(auth.getName());
        BigDecimal amount = switch (vipDays) {
            case 90  -> new BigDecimal("25.00");
            case 365 -> new BigDecimal("88.00");
            default  -> new BigDecimal("9.90");
        };
        return orderService.createOrder(user.getId(), vipDays, amount);
    }

    /** Mock 支付回调（模拟支付成功） */
    @GetMapping("/mock-pay/{orderNo}")
    public String mockPay(@PathVariable String orderNo, Model model) {
        orderService.handlePaySuccess(orderNo);
        model.addAttribute("success", true);
        model.addAttribute("message", "充值成功！");
        return "order/result";
    }

    /** 支付宝同步回调（后期替换） */
    @GetMapping("/return")
    public String payReturn(@RequestParam String out_trade_no, Model model) {
        orderService.handlePaySuccess(out_trade_no);
        model.addAttribute("success", true);
        return "order/result";
    }
}
