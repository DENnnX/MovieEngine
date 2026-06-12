package cn.edu.scnu.service;

import cn.edu.scnu.entity.User;
import com.baomidou.mybatisplus.extension.service.IService;

public interface UserService extends IService<User> {

    boolean existsByUsername(String username);

    User getByUsername(String username);

    long countVip();
}
