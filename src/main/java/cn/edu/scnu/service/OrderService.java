package cn.edu.scnu.service;

import cn.edu.scnu.entity.Order;
import com.baomidou.mybatisplus.extension.service.IService;

import java.math.BigDecimal;

public interface OrderService extends IService<Order> {

    /** 创建订单 */
    Order createOrder(Long userId, int vipDays, BigDecimal amount);

    /** 支付成功回调处理 */
    void handlePaySuccess(String orderNo);
}
