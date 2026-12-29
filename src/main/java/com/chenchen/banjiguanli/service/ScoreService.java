package com.chenchen.banjiguanli.service;

import com.chenchen.banjiguanli.dao.ScoreDao;
import com.chenchen.banjiguanli.entity.Score;

import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;

/**
 * 成绩业务层：包含业务规则，例如分数必须在 0~100、同一学生同一门课程不能重复录入。
 */
public class ScoreService {

    private final ScoreDao scoreDao = new ScoreDao();

    public List<Score> list() throws SQLException {
        return scoreDao.findAll();
    }

    /** 有搜索词时按学号/姓名/课程模糊查询，否则返回全部成绩。 */
    public List<Score> search(String keyword) throws SQLException {
        if (keyword == null || keyword.trim().isEmpty()) {
            return list();
        }
        return scoreDao.search(keyword.trim());
    }

    /** 返回已录入课程名列表，供录入表单的 datalist 联想使用。 */
    public List<String> listCourseNames() throws SQLException {
        return scoreDao.findDistinctCourseNames();
    }

    public Score findById(int id) throws SQLException {
        return scoreDao.findById(id);
    }

    public void add(Score sc) throws SQLException {
        if (sc.getCourseName() == null || sc.getCourseName().trim().isEmpty()) {
            throw new IllegalArgumentException("课程名称不能为空");
        }
        validateScore(sc.getScore());
        String courseName = sc.getCourseName().trim();
        if (scoreDao.existsByStudentAndCourse(sc.getStudentId(), courseName)) {
            throw new IllegalArgumentException("该学生此门课程的成绩已录入，不能重复");
        }
        sc.setCourseName(courseName);
        scoreDao.insert(sc);
    }

    public void update(int id, BigDecimal score, String modifier) throws SQLException {
        validateScore(score);
        if (modifier == null || modifier.trim().isEmpty()) {
            throw new IllegalArgumentException("修改人不能为空");
        }
        scoreDao.updateScore(id, score, modifier);
    }

    public void delete(int id) throws SQLException {
        scoreDao.deleteById(id);
    }

    public int countByStudentId(int studentId) throws SQLException {
        return scoreDao.countByStudentId(studentId);
    }

    private void validateScore(BigDecimal score) {
        if (score == null) {
            throw new IllegalArgumentException("分数不能为空");
        }
        if (score.compareTo(BigDecimal.ZERO) < 0 || score.compareTo(new BigDecimal("100")) > 0) {
            throw new IllegalArgumentException("分数必须在 0 到 100 之间");
        }
    }
}
