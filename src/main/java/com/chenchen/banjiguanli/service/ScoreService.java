package com.chenchen.banjiguanli.service;

import com.chenchen.banjiguanli.dao.ScoreDao;
import com.chenchen.banjiguanli.entity.Score;
import com.chenchen.banjiguanli.exception.ServiceException;

import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * 成绩业务层：包含业务规则，例如分数必须在 0~100、同一学生同一门课程不能重复录入。
 */
public class ScoreService {

    private static final Logger LOG = Logger.getLogger(ScoreService.class.getName());
    private static final String DATA_ERROR = "数据服务暂时不可用，请稍后重试";

    private final ScoreDao scoreDao = new ScoreDao();

    public List<Score> list() {
        try {
            return scoreDao.findAll();
        } catch (SQLException e) {
            throw dataAccess("查询成绩列表", e);
        }
    }

    /** 有搜索词时按学号/姓名/课程模糊查询，否则返回全部成绩。 */
    public List<Score> search(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return list();
        }
        try {
            return scoreDao.search(keyword.trim());
        } catch (SQLException e) {
            throw dataAccess("搜索成绩", e);
        }
    }

    /** 返回已录入课程名列表，供录入表单的 datalist 联想使用。 */
    public List<String> listCourseNames() {
        try {
            return scoreDao.findDistinctCourseNames();
        } catch (SQLException e) {
            throw dataAccess("查询课程名称", e);
        }
    }

    public Score findById(int id) {
        try {
            return scoreDao.findById(id);
        } catch (SQLException e) {
            throw dataAccess("查询成绩", e);
        }
    }

    public void add(Score sc) {
        if (sc.getCourseName() == null || sc.getCourseName().trim().isEmpty()) {
            throw new IllegalArgumentException("课程名称不能为空");
        }
        validateScore(sc.getScore());
        String courseName = sc.getCourseName().trim();
        try {
            if (scoreDao.existsByStudentAndCourse(sc.getStudentId(), courseName)) {
                throw new IllegalArgumentException("该学生此门课程的成绩已录入，不能重复");
            }
            sc.setCourseName(courseName);
            scoreDao.insert(sc);
        } catch (SQLException e) {
            throw dataAccess("录入成绩", e);
        }
    }

    public void update(int id, BigDecimal score, String modifier) {
        validateScore(score);
        if (modifier == null || modifier.trim().isEmpty()) {
            throw new IllegalArgumentException("修改人不能为空");
        }
        try {
            scoreDao.updateScore(id, score, modifier);
        } catch (SQLException e) {
            throw dataAccess("修改成绩", e);
        }
    }

    public void delete(int id) {
        try {
            scoreDao.deleteById(id);
        } catch (SQLException e) {
            throw dataAccess("删除成绩", e);
        }
    }

    public int countByStudentId(int studentId) {
        try {
            return scoreDao.countByStudentId(studentId);
        } catch (SQLException e) {
            throw dataAccess("统计学生成绩", e);
        }
    }

    private void validateScore(BigDecimal score) {
        if (score == null) {
            throw new IllegalArgumentException("分数不能为空");
        }
        if (score.compareTo(BigDecimal.ZERO) < 0 || score.compareTo(new BigDecimal("100")) > 0) {
            throw new IllegalArgumentException("分数必须在 0 到 100 之间");
        }
    }

    private ServiceException dataAccess(String action, SQLException e) {
        LOG.log(Level.SEVERE, "成绩服务数据访问失败：" + action, e);
        return new ServiceException(DATA_ERROR, e);
    }
}
