package cn.edu.scnu.service.impl;

import cn.edu.scnu.config.AlipayConfig;
import cn.edu.scnu.service.AlipayService;
import cn.edu.scnu.service.OrderService;
import com.alipay.api.AlipayApiException;
import com.alipay.api.AlipayClient;
import com.alipay.api.DefaultAlipayClient;
import com.alipay.api.internal.util.AlipaySignature;
import com.alipay.api.domain.AlipayTradePagePayModel;
import com.alipay.api.request.AlipayTradePagePayRequest;
import jakarta.annotation.PostConstruct;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

/**
 * 支付宝沙箱支付服务实现
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AlipayServiceImpl implements AlipayService {

    private final AlipayConfig alipayConfig;
    private final OrderService orderService;

    private AlipayClient alipayClient;

    @PostConstruct
    public void init() {
        if (alipayConfig.getAppId() != null && !alipayConfig.getAppId().isBlank()) {
            try {
                alipayClient = new DefaultAlipayClient(
                        alipayConfig.getGateway(),
                        alipayConfig.getAppId(),
                        alipayConfig.getPrivateKey(),
                        "json",
                        "UTF-8",
                        alipayConfig.getAlipayPublicKey(),
                        "RSA2"
                );
                log.info("支付宝沙箱客户端初始化成功，APPID={}", alipayConfig.getAppId());
            } catch (Exception e) {
                log.warn("支付宝沙箱客户端初始化失败: {}", e.getMessage());
            }
        } else {
            log.info("支付宝沙箱未配置，将使用 Mock 支付");
        }
    }

    @Override
    public String createPayForm(String orderNo, String amount, String subject) {
        if (alipayClient == null) {
            return null; // 未配置时返回 null，由 Controller 走 Mock 支付
        }
        try {
            AlipayTradePagePayRequest request = new AlipayTradePagePayRequest();
            request.setNotifyUrl(alipayConfig.getNotifyUrl());
            request.setReturnUrl(alipayConfig.getReturnUrl());

            AlipayTradePagePayModel model = new AlipayTradePagePayModel();
            model.setOutTradeNo(orderNo);
            model.setTotalAmount(amount);
            model.setSubject(subject);
            model.setProductCode("FAST_INSTANT_TRADE_PAY");
            request.setBizModel(model);

            return alipayClient.pageExecute(request).getBody();
        } catch (AlipayApiException e) {
            log.error("支付宝下单失败: {}", e.getMessage(), e);
            return null;
        }
    }

    @Override
    public boolean verifyReturn(HttpServletRequest request) {
        Map<String, String> params = extractParams(request);
        try {
            boolean verified = AlipaySignature.rsaCheckV1(
                    params, alipayConfig.getAlipayPublicKey(), "UTF-8", "RSA2");
            if (!verified) {
                log.warn("支付宝同步回调验签失败");
                return false;
            }
            // 验签通过，处理支付成功
            String orderNo = params.get("out_trade_no");
            String tradeNo = params.get("trade_no");
            log.info("支付宝同步回调验签成功，orderNo={}, tradeNo={}", orderNo, tradeNo);
            orderService.handlePaySuccess(orderNo);
            return true;
        } catch (AlipayApiException e) {
            log.error("支付宝验签异常: {}", e.getMessage(), e);
            return false;
        }
    }

    @Override
    public String handleNotify(HttpServletRequest request) {
        Map<String, String> params = extractParams(request);
        try {
            boolean verified = AlipaySignature.rsaCheckV1(
                    params, alipayConfig.getAlipayPublicKey(), "UTF-8", "RSA2");
            if (!verified) {
                log.warn("支付宝异步通知验签失败");
                return "failure";
            }
            String tradeStatus = params.get("trade_status");
            if ("TRADE_SUCCESS".equals(tradeStatus) || "TRADE_FINISHED".equals(tradeStatus)) {
                String orderNo = params.get("out_trade_no");
                String tradeNo = params.get("trade_no");
                log.info("支付宝异步通知支付成功，orderNo={}, tradeNo={}", orderNo, tradeNo);
                orderService.handlePaySuccess(orderNo);
                return "success";
            }
            return "success"; // 非成功状态也返回 success，避免支付宝重试
        } catch (AlipayApiException e) {
            log.error("支付宝异步通知处理异常: {}", e.getMessage(), e);
            return "failure";
        }
    }

    /**
     * 判断支付宝是否已配置可用
     */
    public boolean isAvailable() {
        return alipayClient != null;
    }

    /**
     * 从 request 中提取所有参数（含支付宝回调的 sign 等）
     */
    private Map<String, String> extractParams(HttpServletRequest request) {
        Map<String, String> params = new HashMap<>();
        Map<String, String[]> requestParams = request.getParameterMap();
        for (String name : requestParams.keySet()) {
            String[] values = requestParams.get(name);
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < values.length; i++) {
                sb.append(values[i]);
                if (i < values.length - 1) sb.append(",");
            }
            params.put(name, sb.toString());
        }
        return params;
    }
}
