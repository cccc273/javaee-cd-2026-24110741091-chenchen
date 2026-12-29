<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>登录 - 班级学生成绩管理</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=2.1">
</head>
<body class="login-body">
<main class="login-shell">
  <section class="login-card">
    <div class="login-showcase">
      <span class="showcase-badge">JavaEE8 · 课程设计</span>
      <h1>班级学生<br>成绩管理</h1>
      <p>把学生档案、课程成绩、修改记录与教学统计集中在一个清晰、顺手的系统里。</p>
      <ul class="feature-list">
        <li>学生档案与成绩记录一体化管理</li>
        <li>分数自动校验，重复课程智能拦截</li>
        <li>教学概览、分数段分布与课程统计</li>
        <li>每次修改自动记录最后修改人</li>
      </ul>
      <div class="showcase-footer">Tomcat 9 · MySQL 8 · JDK 11</div>
    </div>

    <div class="login-form-panel">
      <div class="login-form-head">
        <p class="eyebrow">Welcome Back</p>
        <h2>登录系统</h2>
        <p>请输入账号与密码，进入班级学生成绩管理平台</p>
      </div>

      <c:if test="${not empty error}">
        <div class="alert alert-error" role="alert">
          <span class="alert-icon">!</span>
          <span><c:out value="${error}" /></span>
        </div>
      </c:if>

      <form class="login-form" action="${pageContext.request.contextPath}/login" method="post">
        <div class="form-group">
          <label for="username">用户名</label>
          <input id="username" type="text" name="username" placeholder="请输入学号或用户名" autocomplete="username" maxlength="50" required autofocus>
        </div>
        <div class="form-group">
          <label for="password">密码</label>
          <input id="password" type="password" name="password" placeholder="请输入密码" autocomplete="current-password" maxlength="100" required>
        </div>
        <button class="btn btn-primary btn-block btn-lg" type="submit">登录管理系统</button>
      </form>

      <div class="demo-hint">
        <strong>演示账号</strong>
        <span><code>admin</code> / <code>123456</code></span>
        <span><code>teacher</code> / <code>123456</code></span>
      </div>
    </div>
  </section>
  <p class="login-footnote">班级学生成绩管理系统 · 课程设计项目 · JavaEE8</p>
</main>
</body>
</html>
