package com.chenchen.banjiguanli.service;

import com.chenchen.banjiguanli.dao.UserDao;
import com.chenchen.banjiguanli.entity.User;
import com.chenchen.banjiguanli.exception.ServiceException;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * 用户业务层：登录校验。密码使用 MD5 摘要比对（课程演示用，生产环境建议 BCrypt 等加盐算法）。
 */
public class UserService {

    private static final Logger LOG = Logger.getLogger(UserService.class.getName());

    private final UserDao userDao = new UserDao();

    public User login(String username, String password) {
        if (username == null || username.trim().isEmpty() || password == null || password.isEmpty()) {
            return null;
        }
        User user;
        try {
            user = userDao.findByUsername(username.trim());
        } catch (SQLException e) {
            LOG.log(Level.SEVERE, "用户服务数据访问失败：登录查询", e);
            throw new ServiceException("数据服务暂时不可用，请稍后重试", e);
        }
        if (user != null && user.getPassword().equals(md5(password))) {
            return user;
        }
        return null;
    }

    private String md5(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] bytes = md.digest(input.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : bytes) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (Exception e) {
            throw new RuntimeException("MD5 计算失败", e);
        }
    }
}
