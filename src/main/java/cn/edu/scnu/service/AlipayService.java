package cn.edu.scnu.service;

import jakarta.servlet.http.HttpServletRequest;

/**
 * 支付宝沙箱支付服务接口
 */
public interface AlipayService {

    /**
     * 生成支付宝支付表单 HTML（浏览器渲染后自动跳转到支付宝收银台）
     *
     * @param orderNo   商户订单号
     * @param amount    支付金额（元）
     * @param subject   订单标题
     * @return 自动提交的 HTML 表单字符串
     */
    String createPayForm(String orderNo, String amount, String subject);

    /**
     * 同步回调验签 + 处理（return_url）
     * 支付宝跳回商户页面时调用，验签通过后处理支付成功逻辑
     *
     * @return true=验签成功且支付成功，false=验签失败或金额异常
     */
    boolean verifyReturn(HttpServletRequest request);

    /**
     * 异步通知处理（notify_url）
     * 支付宝服务器主动调用，用于确认支付结果
     *
     * @return "success" 或 "failure"
     */
    String handleNotify(HttpServletRequest request);
}
