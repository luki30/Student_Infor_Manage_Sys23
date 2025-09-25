package com.factory.mapper;

import com.factory.entity.User;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface UserMapper {
    // 根据用户名和密码查询用户
    User findByUsernameAndPassword(@Param("username") String username, @Param("password") String password);
} 