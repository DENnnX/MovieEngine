package cn.edu.scnu.mapper;

import cn.edu.scnu.entity.Movie;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.List;
import java.util.Map;

@Mapper
public interface MovieMapper extends BaseMapper<Movie> {

    @Update("UPDATE t_movie SET play_count = play_count + 1 WHERE id = #{id}")
    void incrementPlayCount(Long id);

    @Update("UPDATE t_movie SET weekly_plays = weekly_plays + 1 WHERE id = #{id}")
    void incrementWeeklyPlays(Long id);

    @Update("UPDATE t_movie SET monthly_plays = monthly_plays + 1 WHERE id = #{id}")
    void incrementMonthlyPlays(Long id);

    @Update("UPDATE t_movie SET weekly_plays = 0")
    void resetWeeklyPlays();

    @Update("UPDATE t_movie SET monthly_plays = 0")
    void resetMonthlyPlays();

    /** 获取所有不重复的地区列表 */
    @Select("SELECT DISTINCT region FROM t_movie WHERE region IS NOT NULL AND region != '' ORDER BY region")
    List<String> getDistinctRegions();

    /** 各类型电影数量分布（用于 ECharts 饼图） */
    @Select("""
        SELECT g.name AS name, COUNT(mg.movie_id) AS value
        FROM t_genre g
        LEFT JOIN t_movie_genre mg ON g.id = mg.genre_id
        GROUP BY g.name
        """)
    List<Map<String, Object>> getGenreDistribution();

    /** 各地区电影数量分布 */
    @Select("""
        SELECT region, COUNT(*) AS count
        FROM t_movie
        WHERE region IS NOT NULL AND region != '' AND status = 1
        GROUP BY region
        ORDER BY count DESC
        """)
    List<Map<String, Object>> getRegionDistribution();

    /** 近 N 天每日播放量趋势 */
    @Select("""
        SELECT DATE(play_time) AS date, COUNT(*) AS count
        FROM t_play_record
        WHERE play_time >= DATE_SUB(CURDATE(), INTERVAL #{days} DAY)
        GROUP BY DATE(play_time)
        ORDER BY date
        """)
    List<Map<String, Object>> getPlayTrend(int days);
}
