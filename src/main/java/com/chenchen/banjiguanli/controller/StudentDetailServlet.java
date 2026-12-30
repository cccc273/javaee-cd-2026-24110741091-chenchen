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
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.List;

/**
 * 学生成绩档案：查看一名学生的档案、已有成绩与该生成绩小计，
 * 并在同一页面完成“为该学生添加一门新课程成绩”。
 */
@WebServlet("/student/detail")
public class StudentDetailServlet extends HttpServlet {

    private static final BigDecimal PASS_LINE = new BigDecimal("60");

    private final StudentService studentService = new StudentService();
    private final ScoreService scoreService = new ScoreService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        int id;
        try {
            id = Integer.parseInt(req.getParameter("id"));
        } catch (Exception e) {
            session.setAttribute("flashError", "学生 ID 不正确，请从学生列表进入");
            resp.sendRedirect(req.getContextPath() + "/student/list");
            return;
        }
        try {
            Student student = studentService.findById(id);
            if (student == null) {
                session.setAttribute("flashError", "该学生不存在或已被删除");
                resp.sendRedirect(req.getContextPath() + "/student/list");
                return;
            }

            List<Score> studentScores = new ArrayList<>();
            BigDecimal total = BigDecimal.ZERO;
            BigDecimal highest = null;
            BigDecimal lowest = null;
            int passCount = 0;
            for (Score sc : scoreService.list()) {
                if (sc.getStudentId() != null && sc.getStudentId() == id) {
                    studentScores.add(sc);
                    BigDecimal value = sc.getScore();
                    if (value != null) {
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
                    }
                }
            }
            int count = studentScores.size();
            BigDecimal avgScore = count == 0 ? null : total.divide(BigDecimal.valueOf(count), 1, RoundingMode.HALF_UP);
            BigDecimal passRate = count == 0 ? BigDecimal.ZERO.setScale(1, RoundingMode.HALF_UP)
                    : BigDecimal.valueOf(passCount * 100.0 / count).setScale(1, RoundingMode.HALF_UP);

            req.setAttribute("student", student);
            req.setAttribute("studentScores", studentScores);
            req.setAttribute("studentScoreCount", count);
            req.setAttribute("studentAvgScore", avgScore);
            req.setAttribute("studentPassRate", passRate);
            req.setAttribute("studentHighest", highest);
            req.setAttribute("studentLowest", lowest);
            req.setAttribute("courseNames", scoreService.listCourseNames());

            // 把内嵌表单上一次失败提交的内容搬到 request 后清理 Session
            Object inlineCourse = session.getAttribute("inlineCourseName");
            Object inlineScore = session.getAttribute("inlineScore");
            if (inlineCourse != null) {
                req.setAttribute("inlineCourseName", inlineCourse);
                session.removeAttribute("inlineCourseName");
            }
            if (inlineScore != null) {
                req.setAttribute("inlineScore", inlineScore);
                session.removeAttribute("inlineScore");
            }

            req.getRequestDispatcher("/student_detail.jsp").forward(req, resp);
        } catch (ServiceException e) {
            throw new ServletException(e.getMessage());
        }
    }
}
