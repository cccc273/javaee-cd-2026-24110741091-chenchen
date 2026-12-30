package com.chenchen.banjiguanli.controller;

import com.chenchen.banjiguanli.entity.Score;
import com.chenchen.banjiguanli.entity.Student;
import com.chenchen.banjiguanli.exception.ServiceException;
import com.chenchen.banjiguanli.service.ScoreService;
import com.chenchen.banjiguanli.service.StudentService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/**
 * 教学概览：汇总学生数、成绩数、平均分、及格率、分数段分布和课程统计。
 * 所有统计均在内存中基于最终查询结果计算，不额外修改数据库结构。
 */
@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private static final BigDecimal PASS_LINE = new BigDecimal("60");

    private final StudentService studentService = new StudentService();
    private final ScoreService scoreService = new ScoreService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            List<Student> students = studentService.list();
            List<Score> scores = scoreService.list();

            int studentCount = students.size();
            int scoreCount = scores.size();
            BigDecimal total = BigDecimal.ZERO;
            BigDecimal highest = null;
            BigDecimal lowest = null;
            int passCount = 0;
            // 0 优秀 >=90，1 良好 80-89.99，2 中等 70-79.99，3 及格 60-69.99，4 不及格 <60
            int[] buckets = new int[5];

            Map<String, BigDecimal> courseTotals = new TreeMap<>();
            Map<String, Integer> courseCounts = new TreeMap<>();
            Map<String, Integer> coursePass = new TreeMap<>();
            Map<String, BigDecimal> courseHighest = new TreeMap<>();
            Map<String, BigDecimal> courseLowest = new TreeMap<>();

            for (Score sc : scores) {
                BigDecimal value = sc.getScore();
                if (value == null) {
                    continue;
                }
                total = total.add(value);
                if (highest == null || value.compareTo(highest) > 0) {
                    highest = value;
                }
                if (lowest == null || value.compareTo(lowest) < 0) {
                    lowest = value;
                }
                if (value.compareTo(PASS_LINE) >= 0) {
                    passCount++;
                }
                if (value.compareTo(new BigDecimal("90")) >= 0) {
                    buckets[0]++;
                } else if (value.compareTo(new BigDecimal("80")) >= 0) {
                    buckets[1]++;
                } else if (value.compareTo(new BigDecimal("70")) >= 0) {
                    buckets[2]++;
                } else if (value.compareTo(new BigDecimal("60")) >= 0) {
                    buckets[3]++;
                } else {
                    buckets[4]++;
                }

                String course = sc.getCourseName();
                courseTotals.put(course, courseTotals.getOrDefault(course, BigDecimal.ZERO).add(value));
                courseCounts.put(course, courseCounts.getOrDefault(course, 0) + 1);
                if (value.compareTo(PASS_LINE) >= 0) {
                    coursePass.put(course, coursePass.getOrDefault(course, 0) + 1);
                }
                if (!courseHighest.containsKey(course) || value.compareTo(courseHighest.get(course)) > 0) {
                    courseHighest.put(course, value);
                }
                if (!courseLowest.containsKey(course) || value.compareTo(courseLowest.get(course)) < 0) {
                    courseLowest.put(course, value);
                }
            }

            BigDecimal avgScore = scoreCount == 0 ? null
                    : total.divide(BigDecimal.valueOf(scoreCount), 1, RoundingMode.HALF_UP);
            BigDecimal passRate = percent(passCount, scoreCount);
            int excellentCount = buckets[0] + buckets[1];
            BigDecimal excellentRate = percent(excellentCount, scoreCount);

            String[] labels = {"优秀（≥90）", "良好（80–89）", "中等（70–79）", "及格（60–69）", "不及格（<60）"};
            String[] css = {"excellent", "good", "medium", "pass", "fail"};
            List<Map<String, Object>> gradeStats = new ArrayList<>();
            for (int i = 0; i < labels.length; i++) {
                Map<String, Object> row = new LinkedHashMap<>();
                row.put("label", labels[i]);
                row.put("count", buckets[i]);
                row.put("percent", percent(buckets[i], scoreCount));
                row.put("css", css[i]);
                gradeStats.add(row);
            }

            List<Map<String, Object>> courseStats = new ArrayList<>();
            for (String course : courseCounts.keySet()) {
                int count = courseCounts.get(course);
                Map<String, Object> row = new LinkedHashMap<>();
                row.put("name", course);
                row.put("count", count);
                row.put("avg", courseTotals.get(course).divide(BigDecimal.valueOf(count), 1, RoundingMode.HALF_UP));
                row.put("passRate", percent(coursePass.getOrDefault(course, 0), count));
                row.put("highest", courseHighest.get(course));
                row.put("lowest", courseLowest.get(course));
                courseStats.add(row);
            }

            List<Score> recentScores = new ArrayList<>();
            for (int i = scores.size() - 1; i >= 0 && recentScores.size() < 5; i--) {
                recentScores.add(scores.get(i));
            }

            req.setAttribute("studentCount", studentCount);
            req.setAttribute("scoreCount", scoreCount);
            req.setAttribute("courseCount", courseStats.size());
            req.setAttribute("avgScore", avgScore);
            req.setAttribute("passRate", passRate);
            req.setAttribute("excellentRate", excellentRate);
            req.setAttribute("highest", highest);
            req.setAttribute("lowest", lowest);
            req.setAttribute("gradeStats", gradeStats);
            req.setAttribute("courseStats", courseStats);
            req.setAttribute("recentScores", recentScores);
            req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
        } catch (ServiceException e) {
            throw new ServletException(e.getMessage());
        }
    }

    private BigDecimal percent(int count, int total) {
        if (total == 0) {
            return BigDecimal.ZERO.setScale(1, RoundingMode.HALF_UP);
        }
        return BigDecimal.valueOf(count * 100.0 / total).setScale(1, RoundingMode.HALF_UP);
    }
}
