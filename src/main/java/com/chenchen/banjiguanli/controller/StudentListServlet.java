package com.chenchen.banjiguanli.controller;

import com.chenchen.banjiguanli.entity.Student;
import com.chenchen.banjiguanli.exception.ServiceException;
import com.chenchen.banjiguanli.service.StudentService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * 学生列表：查询全部学生并转发到 JSP 展示。
 */
@WebServlet("/student/list")
public class StudentListServlet extends HttpServlet {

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
            List<Student> students = studentService.search(keyword);
            req.setAttribute("students", students);
            req.setAttribute("keyword", keyword);
            req.getRequestDispatcher("/student_list.jsp").forward(req, resp);
        } catch (ServiceException e) {
            throw new ServletException(e.getMessage());
        }
    }
}
