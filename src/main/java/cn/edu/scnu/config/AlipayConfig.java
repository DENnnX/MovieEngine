package cn.edu.scnu.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

/**
 * 支付宝沙箱配置（读取 application.yml 中的 alipay.* 属性）
 */
@Data
@Configuration
@ConfigurationProperties(prefix = "alipay")
public class AlipayConfig {

    /** 应用ID */
    private String appId;

    /** 网关地址 */
    private String gateway;

    /** 应用私钥（RSA2） */
    private String privateKey;

    /** 支付宝公钥（RSA2） */
    private String alipayPublicKey;

    /** 同步回调地址 */
    private String returnUrl;

    /** 异步通知地址 */
    private String notifyUrl;
}
