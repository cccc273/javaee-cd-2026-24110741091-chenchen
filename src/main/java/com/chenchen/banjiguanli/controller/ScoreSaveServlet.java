package com.chenchen.banjiguanli.controller;

import com.chenchen.banjiguanli.entity.Score;
import com.chenchen.banjiguanli.entity.Student;
import com.chenchen.banjiguanli.entity.User;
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
import java.util.List;

/**
 * 成绩录入：GET 展示录入表单（带学生下拉和课程联想），
 * 支持通过 ?studentId= 从学生列表直接为某位同学录入；
 * POST 保存并记录当前登录人作为修改人。
 */
@WebServlet("/score/add")
public class ScoreSaveServlet extends HttpServlet {

    private final ScoreService scoreService = new ScoreService();
    private final StudentService studentService = new StudentService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String studentId = req.getParameter("studentId");
        req.setAttribute("formStudentId", studentId == null ? "" : studentId.trim());
        loadForm(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User loginUser = (User) session.getAttribute("loginUser");

        String studentIdParam = req.getParameter("studentId");
        String courseNameParam = req.getParameter("courseName");
        String scoreParam = req.getParameter("score");
        boolean fromDetail = "detail".equals(req.getParameter("from"));

        // 回显用户输入，出错时不需要重新填写整张表单
        req.setAttribute("formStudentId", studentIdParam);
        req.setAttribute("formCourseName", courseNameParam);
        req.setAttribute("formScore", scoreParam);

        Score sc = new Score();
        try {
            sc.setStudentId(Integer.valueOf(studentIdParam));
            sc.setCourseName(courseNameParam);
            sc.setScore(new BigDecimal(scoreParam));
            sc.setModifier(loginUser != null ? loginUser.getRealName() : "unknown");
            if (studentService.findById(sc.getStudentId()) == null) {
                throw new IllegalArgumentException("所选学生不存在或已被删除");
            }
            scoreService.add(sc);
            session.setAttribute("flashSuccess", "成绩录入成功：已为所选学生添加“" + sc.getCourseName().trim() + "”成绩");
            if (fromDetail) {
                resp.sendRedirect(req.getContextPath() + "/student/detail?id=" + sc.getStudentId());
            } else {
                resp.sendRedirect(req.getContextPath() + "/score/list");
            }
        } catch (NumberFormatException e) {
            if (fromDetail) {
                showDetailError(req, resp, "学生或分数格式不正确，请输入合法数字", studentIdParam, courseNameParam, scoreParam);
            } else {
                showError(req, resp, "学生或分数格式不正确，请输入合法数字");
            }
        } catch (IllegalArgumentException e) {
            if (fromDetail) {
                showDetailError(req, resp, e.getMessage(), studentIdParam, courseNameParam, scoreParam);
            } else {
                showError(req, resp, e.getMessage());
            }
        } catch (ServiceException e) {
            throw new ServletException(e.getMessage());
        } catch (Exception e) {
            log("成绩录入失败", e);
            throw new ServletException("成绩录入失败，请稍后重试");
        }
    }

    private void showError(HttpServletRequest req, HttpServletResponse resp, String msg)
            throws ServletException, IOException {
        req.setAttribute("error", msg);
        loadForm(req, resp);
    }

    /** 学生成绩档案页的内嵌表单出错：保存一次性提示与输入，重定向回该生档案。 */
    private void showDetailError(HttpServletRequest req, HttpServletResponse resp, String msg,
                                 String studentId, String courseName, String score) throws IOException {
        HttpSession session = req.getSession();
        session.setAttribute("flashError", msg);
        session.setAttribute("inlineCourseName", courseName == null ? "" : courseName);
        session.setAttribute("inlineScore", score == null ? "" : score);
        int id;
        try {
            id = Integer.parseInt(studentId);
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/student/list");
            return;
        }
        resp.sendRedirect(req.getContextPath() + "/student/detail?id=" + id);
    }

    private void loadForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            List<Student> students = studentService.list();
            req.setAttribute("students", students);
            req.setAttribute("courseNames", scoreService.listCourseNames());
            req.getRequestDispatcher("/score_form.jsp").forward(req, resp);
        } catch (ServiceException e) {
            throw new ServletException(e.getMessage());
        }
    }
}
