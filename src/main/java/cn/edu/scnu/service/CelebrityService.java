package cn.edu.scnu.service;

import cn.edu.scnu.entity.Celebrity;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

public interface CelebrityService extends IService<Celebrity> {

    List<Celebrity> search(String keyword, String type);
}
