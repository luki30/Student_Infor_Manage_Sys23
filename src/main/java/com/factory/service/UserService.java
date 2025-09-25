package com.factory.service;

import com.factory.entity.User;

public interface UserService {
    // 用户登录
    User login(String username, String password);
} 