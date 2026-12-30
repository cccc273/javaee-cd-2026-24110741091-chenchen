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
import java.util.List;

/**
 * 成绩列表：查询全部成绩（联表带出学生姓名/学号），同时准备学生下拉数据。
 */
@WebServlet("/score/list")
public class ScoreListServlet extends HttpServlet {

    private final ScoreService scoreService = new ScoreService();
    private final StudentService studentService = new StudentService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        if (keyword == null) {
            keyword = "";
        }
        keyword = keyword.trim();
        try {
            List<Score> scores = scoreService.search(keyword);
            List<Student> students = studentService.list();
            req.setAttribute("scores", scores);
            req.setAttribute("students", students);
            req.setAttribute("keyword", keyword);
            req.getRequestDispatcher("/score_list.jsp").forward(req, resp);
        } catch (ServiceException e) {
            throw new ServletException(e.getMessage());
        }
    }
}
