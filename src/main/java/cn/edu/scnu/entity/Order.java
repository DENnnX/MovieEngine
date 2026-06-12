package cn.edu.scnu.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("t_order")
public class Order {

    @TableId(type = IdType.AUTO)
    private Long id;

    private String orderNo;

    private Long userId;

    private BigDecimal amount;

    /** 支付方式: 1-支付宝沙箱, 2-Mock */
    private Integer payType;

    /** 状态: 0-待支付, 1-已支付, 2-已取消 */
    private Integer status;

    /** 充值VIP天数 */
    private Integer vipDays;

    private String alipayTradeNo;

    private LocalDateTime payTime;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;
}
