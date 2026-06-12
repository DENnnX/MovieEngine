package cn.edu.scnu.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

@Data
@TableName("t_movie_celebrity")
public class MovieCelebrity {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long movieId;

    private Long celebrityId;

    /** 角色: 1-演员, 2-导演 */
    private Integer roleType;

    /** 饰演角色名 */
    private String roleName;
}
