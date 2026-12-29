<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>修改成绩 - 班级学生成绩管理</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=2.0">
</head>
<body>
<%@ include file="nav.jsp" %>
<main class="container page">
  <div class="page-head">
    <div>
      <p class="eyebrow">Edit Score</p>
      <h1 class="page-title">修改成绩</h1>
      <p class="page-subtitle">学生与课程固定不变，只能修改分数；保存后会更新最后修改人和更新时间。</p>
    </div>
    <div class="page-actions">
      <a class="btn btn-secondary" href="${ctx}/score/list">← 返回成绩列表</a>
    </div>
  </div>

  <div class="card form-card">
    <div class="form-card-head">
      <div class="form-card-icon">✎</div>
      <div>
        <h2>修改课程成绩</h2>
        <p>本次修改人：<strong><c:out value="${sessionScope.loginUser.realName}" /></strong></p>
      </div>
    </div>

    <div class="student-summary">
      <span class="person-avatar"><c:out value="${fn:substring(score.studentName, 0, 1)}" /></span>
      <div>
        <strong><c:out value="${score.studentName}" /> · <c:out value="${score.courseName}" /></strong>
        <span class="sub">学号 <c:out value="${score.studentNo}" /> · 当前分数 <c:out value="${score.score}" /> · 原修改人 <c:out value="${score.modifier}" /></span>
      </div>
    </div>

    <c:if test="${not empty error}">
      <div class="alert alert-error" role="alert">
        <span class="alert-icon">!</span>
        <span><c:out value="${error}" /></span>
      </div>
    </c:if>

    <form class="form-grid" action="${ctx}/score/edit" method="post">
      <input type="hidden" name="id" value="${score.id}">
      <div class="form-group form-span-2">
        <label for="score">新分数（0～100） <span class="req">*</span></label>
        <input id="score" type="number" name="score" value="${fn:escapeXml(score.score)}" min="0" max="100" step="0.01" placeholder="请输入 0 到 100 之间的分数" required autofocus>
        <p class="form-hint">支持 0 与 100 两个端点，可保留两位小数；修改成功后列表会显示当前登录人为最后修改人。</p>
      </div>
      <div class="form-actions form-span-2">
        <button class="btn btn-primary btn-lg" type="submit">保存修改</button>
        <a class="btn btn-secondary btn-lg" href="${ctx}/score/list">取消</a>
      </div>
    </form>
  </div>
</main>
</body>
</html>
