<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>录入成绩 - 班级学生成绩管理</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=2.1">
</head>
<body>
<%@ include file="nav.jsp" %>
<main class="container page">
  <div class="page-head">
    <div>
      <p class="eyebrow">New Score</p>
      <h1 class="page-title">录入成绩</h1>
      <p class="page-subtitle">选择学生并填写课程名称与分数；从学生列表点击“录入成绩”会自动选中该学生。</p>
    </div>
    <div class="page-actions">
      <a class="btn btn-secondary" href="${ctx}/score/list">← 返回成绩列表</a>
      <a class="btn btn-secondary" href="${ctx}/student/list">从学生列表选择</a>
    </div>
  </div>

  <div class="card form-card">
    <div class="form-card-head">
      <div class="form-card-icon">＋</div>
      <div>
        <h2>为一名学生添加课程成绩</h2>
        <p>修改人会自动记录为当前登录用户：<strong><c:out value="${sessionScope.loginUser.realName}" /></strong></p>
      </div>
    </div>

    <c:if test="${not empty error}">
      <div class="alert alert-error" role="alert">
        <span class="alert-icon">!</span>
        <span><c:out value="${error}" /></span>
      </div>
    </c:if>

    <form class="form-grid" action="${ctx}/score/add" method="post">
      <div class="form-group form-span-2">
        <label for="studentId">学生 <span class="req">*</span></label>
        <select id="studentId" name="studentId" required>
          <c:forEach items="${students}" var="s">
            <option value="${s.id}" ${s.id == formStudentId ? 'selected' : ''}><c:out value="${s.studentNo}" /> - <c:out value="${s.name}" /><c:if test="${not empty s.className}">（<c:out value="${s.className}" />）</c:if></option>
          </c:forEach>
        </select>
        <p class="form-hint">下拉列表按 ID 从小到大排列；从学生列表的行内“录入成绩”进入时这里会自动选中对应同学。</p>
      </div>
      <div class="form-group form-span-2">
        <label for="courseName">课程名称 <span class="req">*</span></label>
        <input id="courseName" type="text" name="courseName" value="${fn:escapeXml(formCourseName)}" list="courseOptions" placeholder="例如：数据结构（可输入新课程，也可从已录入课程中选择）" maxlength="50" autocomplete="off" required>
        <datalist id="courseOptions">
          <c:forEach items="${courseNames}" var="course">
            <option value="${fn:escapeXml(course)}"></option>
          </c:forEach>
        </datalist>
        <p class="form-hint">课程名会去除首尾空格；同一名学生不能重复录入同一门课程。</p>
      </div>
      <div class="form-group form-span-2">
        <label for="score">分数（0～100） <span class="req">*</span></label>
        <input id="score" type="number" name="score" value="${fn:escapeXml(formScore)}" min="0" max="100" step="0.01" placeholder="请输入 0 到 100 之间的分数，可保留两位小数" required>
        <p class="form-hint">分数包含 0 和 100 两个端点，支持两位小数；系统会自动判断优秀、良好、中等、及格、不及格等级。</p>
      </div>
      <div class="form-actions form-span-2">
        <button class="btn btn-primary btn-lg" type="submit">保存成绩</button>
        <a class="btn btn-secondary btn-lg" href="${ctx}/score/list">取消</a>
      </div>
    </form>
  </div>
</main>
</body>
</html>
