package cn.edu.scnu.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("t_play_record")
public class PlayRecord {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long userId;
    private Long movieId;
    private LocalDateTime playTime;
    private Integer progress;
}
