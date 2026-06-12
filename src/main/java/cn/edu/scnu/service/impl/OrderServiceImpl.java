package cn.edu.scnu.service.impl;

import cn.edu.scnu.entity.Order;
import cn.edu.scnu.entity.User;
import cn.edu.scnu.mapper.OrderMapper;
import cn.edu.scnu.mapper.UserMapper;
import cn.edu.scnu.service.OrderService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.concurrent.ThreadLocalRandom;

@Service
@RequiredArgsConstructor
public class OrderServiceImpl extends ServiceImpl<OrderMapper, Order> implements OrderService {

    private final UserMapper userMapper;

    @Override
    public Order createOrder(Long userId, int vipDays, BigDecimal amount) {
        Order order = new Order();
        order.setOrderNo(generateOrderNo());
        order.setUserId(userId);
        order.setAmount(amount);
        order.setPayType(2); // Mock支付
        order.setStatus(0);  // 待支付
        order.setVipDays(vipDays);
        save(order);
        return order;
    }

    @Override
    @Transactional
    public void handlePaySuccess(String orderNo) {
        Order order = getOne(new LambdaQueryWrapper<Order>().eq(Order::getOrderNo, orderNo));
        if (order == null || order.getStatus() != 0) {
            return;
        }
        // 更新订单状态
        order.setStatus(1);
        order.setPayTime(LocalDateTime.now());
        updateById(order);

        // 开通/延期 VIP
        User user = userMapper.selectById(order.getUserId());
        LocalDateTime now = LocalDateTime.now();
        if (user.getVipExpire() != null && user.getVipExpire().isAfter(now)) {
            // VIP 未过期，累加天数
            user.setVipExpire(user.getVipExpire().plusDays(order.getVipDays()));
        } else {
            // VIP 已过期或从未开通过
            user.setVipExpire(now.plusDays(order.getVipDays()));
        }
        user.setRole(1); // 设为VIP
        userMapper.updateById(user);
    }

    private String generateOrderNo() {
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        int random = ThreadLocalRandom.current().nextInt(100000, 999999);
        return timestamp + random;
    }
}
