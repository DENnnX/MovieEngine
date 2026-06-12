package cn.edu.scnu.service.impl;

import cn.edu.scnu.entity.Movie;
import cn.edu.scnu.entity.PlayRecord;
import cn.edu.scnu.mapper.MovieMapper;
import cn.edu.scnu.mapper.PlayRecordMapper;
import cn.edu.scnu.service.PlayRecordService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;

@Service
@RequiredArgsConstructor
public class PlayRecordServiceImpl extends ServiceImpl<PlayRecordMapper, PlayRecord> implements PlayRecordService {

    private final MovieMapper movieMapper;

    @Override
    @Transactional
    public void recordPlay(Long userId, Long movieId) {
        // 1. 保存播放记录
        PlayRecord record = new PlayRecord();
        record.setUserId(userId);
        record.setMovieId(movieId);
        record.setPlayTime(LocalDateTime.now());
        record.setProgress(0);
        save(record);

        // 2. 更新电影播放量：全部 +1，本周 +1，本月 +1
        movieMapper.incrementPlayCount(movieId);
        movieMapper.incrementWeeklyPlays(movieId);
        movieMapper.incrementMonthlyPlays(movieId);
    }
}
