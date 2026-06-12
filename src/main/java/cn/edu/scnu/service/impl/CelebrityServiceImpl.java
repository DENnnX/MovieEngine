package cn.edu.scnu.service.impl;

import cn.edu.scnu.entity.Celebrity;
import cn.edu.scnu.mapper.CelebrityMapper;
import cn.edu.scnu.service.CelebrityService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CelebrityServiceImpl extends ServiceImpl<CelebrityMapper, Celebrity> implements CelebrityService {

    @Override
    public List<Celebrity> search(String keyword, String type) {
        LambdaQueryWrapper<Celebrity> wrapper = new LambdaQueryWrapper<>();
        if ("exact".equals(type)) {
            wrapper.eq(Celebrity::getName, keyword);
        } else {
            wrapper.like(Celebrity::getName, keyword);
        }
        return list(wrapper);
    }
}
