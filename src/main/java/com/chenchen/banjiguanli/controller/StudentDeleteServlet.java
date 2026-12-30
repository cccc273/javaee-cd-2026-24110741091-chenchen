package com.chenchen.banjiguanli.controller;

import com.chenchen.banjiguanli.exception.ServiceException;
import com.chenchen.banjiguanli.service.ScoreService;
import com.chenchen.banjiguanli.service.StudentService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 学生删除：通过 POST 防止误操作。删除前校验是否有关联成绩。
 */
@WebServlet("/student/delete")
public class StudentDeleteServlet extends HttpServlet {

    private final StudentService studentService = new StudentService();
    private final ScoreService scoreService = new ScoreService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        try {
            studentService.delete(id, scoreService);
            req.getSession().setAttribute("flashSuccess", "学生已删除");
        } catch (IllegalArgumentException e) {
            req.getSession().setAttribute("flashError", e.getMessage());
        } catch (ServiceException e) {
            throw new ServletException(e.getMessage());
        } catch (Exception e) {
            log("删除学生失败", e);
            throw new ServletException("删除学生失败，请稍后重试");
        }
        resp.sendRedirect(req.getContextPath() + "/student/list");
    }
}
