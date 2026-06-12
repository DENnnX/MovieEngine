package cn.edu.scnu.service.impl;

import cn.edu.scnu.entity.User;
import cn.edu.scnu.mapper.UserMapper;
import cn.edu.scnu.service.UserService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;

@Service
@RequiredArgsConstructor
public class UserServiceImpl extends ServiceImpl<UserMapper, User> implements UserService {

    @Override
    public boolean existsByUsername(String username) {
        return count(new LambdaQueryWrapper<User>().eq(User::getUsername, username)) > 0;
    }

    @Override
    public User getByUsername(String username) {
        return getOne(new LambdaQueryWrapper<User>().eq(User::getUsername, username));
    }

    @Override
    public long countVip() {
        return count(new LambdaQueryWrapper<User>()
                .eq(User::getRole, 1)
                .gt(User::getVipExpire, LocalDateTime.now()));
    }
}
