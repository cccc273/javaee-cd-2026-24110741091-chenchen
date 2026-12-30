package com.chenchen.banjiguanli.controller;

import com.chenchen.banjiguanli.exception.ServiceException;
import com.chenchen.banjiguanli.service.ScoreService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 成绩删除：POST 删除，记录当前操作人。
 */
@WebServlet("/score/delete")
public class ScoreDeleteServlet extends HttpServlet {

    private final ScoreService scoreService = new ScoreService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        try {
            scoreService.delete(id);
            req.getSession().setAttribute("flashSuccess", "成绩记录已删除");
        } catch (ServiceException e) {
            throw new ServletException(e.getMessage());
        } catch (Exception e) {
            log("删除成绩失败", e);
            throw new ServletException("删除成绩失败，请稍后重试");
        }
        resp.sendRedirect(req.getContextPath() + "/score/list");
    }
}
