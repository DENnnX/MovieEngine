package cn.edu.scnu.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDate;

@Data
@TableName("t_celebrity")
public class Celebrity {

    @TableId(type = IdType.AUTO)
    private Long id;

    private String name;

    private String englishName;

    private String avatar;

    /** 性别: 0-未知, 1-男, 2-女 */
    private Integer gender;

    private LocalDate birthday;

    private String description;
}
