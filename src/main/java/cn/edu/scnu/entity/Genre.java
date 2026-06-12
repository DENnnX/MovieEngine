package cn.edu.scnu.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

@Data
@TableName("t_genre")
public class Genre {

    @TableId(type = IdType.AUTO)
    private Long id;

    private String name;
}
