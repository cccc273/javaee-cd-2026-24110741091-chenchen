package com.chenchen.banjiguanli.service;

import com.chenchen.banjiguanli.dao.StudentDao;
import com.chenchen.banjiguanli.entity.Student;
import com.chenchen.banjiguanli.exception.ServiceException;

import java.sql.SQLException;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * 学生业务层：包含业务校验，例如姓名/学号不能为空、学号不能重复。
 */
public class StudentService {

    private static final Logger LOG = Logger.getLogger(StudentService.class.getName());
    private static final String DATA_ERROR = "数据服务暂时不可用，请稍后重试";

    private final StudentDao studentDao = new StudentDao();

    public List<Student> list() {
        try {
            return studentDao.findAll();
        } catch (SQLException e) {
            throw dataAccess("查询学生列表", e);
        }
    }

    /** 有搜索词时按学号/姓名/班级模糊查询，否则返回全部学生。 */
    public List<Student> search(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return list();
        }
        try {
            return studentDao.search(keyword.trim());
        } catch (SQLException e) {
            throw dataAccess("搜索学生", e);
        }
    }

    public void add(Student s) {
        if (s.getName() == null || s.getName().trim().isEmpty()) {
            throw new IllegalArgumentException("姓名不能为空");
        }
        if (s.getStudentNo() == null || s.getStudentNo().trim().isEmpty()) {
            throw new IllegalArgumentException("学号不能为空");
        }
        String studentNo = s.getStudentNo().trim();
        try {
            if (studentDao.existsByStudentNo(studentNo)) {
                throw new IllegalArgumentException("学号已存在：" + studentNo);
            }
            s.setStudentNo(studentNo);
            studentDao.insert(s);
        } catch (SQLException e) {
            throw dataAccess("新增学生", e);
        }
    }

    public Student findById(int id) {
        try {
            return studentDao.findById(id);
        } catch (SQLException e) {
            throw dataAccess("查询学生", e);
        }
    }

    public void update(Student s) {
        if (s.getId() == null) {
            throw new IllegalArgumentException("学生 ID 不能为空");
        }
        if (s.getName() == null || s.getName().trim().isEmpty()) {
            throw new IllegalArgumentException("姓名不能为空");
        }
        if (s.getStudentNo() == null || s.getStudentNo().trim().isEmpty()) {
            throw new IllegalArgumentException("学号不能为空");
        }
        String studentNo = s.getStudentNo().trim();
        try {
            if (studentDao.existsByStudentNoExcludeId(studentNo, s.getId())) {
                throw new IllegalArgumentException("学号已被其他学生占用：" + studentNo);
            }
            s.setStudentNo(studentNo);
            studentDao.update(s);
        } catch (SQLException e) {
            throw dataAccess("修改学生", e);
        }
    }

    /**
     * 删除学生：先检查是否有关联成绩，有则拒绝删除并提示。
     */
    public void delete(int id, ScoreService scoreService) {
        // 引用 ScoreService 来判断是否存在关联成绩
        long relatedCount = scoreService.countByStudentId(id);
        if (relatedCount > 0) {
            throw new IllegalArgumentException("该学生存在 " + relatedCount + " 条成绩记录，请先删除所有成绩后再删除学生");
        }
        try {
            studentDao.deleteById(id);
        } catch (SQLException e) {
            throw dataAccess("删除学生", e);
        }
    }

    private ServiceException dataAccess(String action, SQLException e) {
        LOG.log(Level.SEVERE, "学生服务数据访问失败：" + action, e);
        return new ServiceException(DATA_ERROR, e);
    }
}
