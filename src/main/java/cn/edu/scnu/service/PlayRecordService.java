package cn.edu.scnu.service;

import cn.edu.scnu.entity.PlayRecord;
import com.baomidou.mybatisplus.extension.service.IService;

public interface PlayRecordService extends IService<PlayRecord> {

    /** 记录播放 + 更新电影播放量 */
    void recordPlay(Long userId, Long movieId);
}
