package cn.edu.scnu.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@TableName("t_movie")
public class Movie {

    @TableId(type = IdType.AUTO)
    private Long id;

    private String title;

    private String coverUrl;

    private String description;

    private String director;

    private String region;

    private String language;

    private LocalDate releaseDate;

    /** 时长（分钟） */
    private Integer duration;

    /** 评分 */
    private BigDecimal score;

    /** 全部播放量 */
    private Long playCount;

    /** 本周播放量 */
    private Long weeklyPlays;

    /** 本月播放量 */
    private Long monthlyPlays;

    /** 是否VIP影片: 0-否, 1-是 */
    private Integer isVip;

    private String videoUrl;

    /** 外部视频链接（B站/腾讯视频嵌入地址） */
    private String externalUrl;

    /** 状态: 0-下架, 1-上架 */
    private Integer status;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}
