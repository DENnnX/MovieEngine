package cn.edu.scnu.mapper;

import cn.edu.scnu.entity.MovieCelebrity;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface MovieCelebrityMapper extends BaseMapper<MovieCelebrity> {

    /** 查询某主创参与的所有电影ID */
    @Select("SELECT movie_id FROM t_movie_celebrity WHERE celebrity_id = #{celebrityId}")
    List<Long> selectMovieIdsByCelebrityId(Long celebrityId);
}
