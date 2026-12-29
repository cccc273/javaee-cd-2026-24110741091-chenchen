<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="servletPath" value="${pageContext.request.servletPath}" />
<header class="app-header">
  <div class="container header-inner">
    <a class="brand" href="${ctx}/dashboard" aria-label="返回教学概览">
      <span class="brand-mark">班</span>
      <span class="brand-text">
        <strong>班级学生成绩管理</strong>
        <small>Grade Management Center</small>
      </span>
    </a>
    <nav class="main-nav" aria-label="主导航">
      <a class="nav-link ${servletPath eq '/dashboard' ? 'active' : ''}" href="${ctx}/dashboard">教学概览</a>
      <a class="nav-link ${servletPath eq '/student/list' or servletPath eq '/student/add' or servletPath eq '/student/edit' ? 'active' : ''}" href="${ctx}/student/list">学生管理</a>
      <a class="nav-link ${servletPath eq '/score/list' or servletPath eq '/score/add' or servletPath eq '/score/edit' ? 'active' : ''}" href="${ctx}/score/list">成绩管理</a>
    </nav>
    <div class="user-area">
      <span class="user-chip">
        <span class="avatar"><c:out value="${fn:substring(sessionScope.loginUser.realName, 0, 1)}" /></span>
        <span>当前用户：<c:out value="${sessionScope.loginUser.realName}" /></span>
      </span>
      <a class="btn btn-ghost btn-sm" href="${ctx}/logout">退出登录</a>
    </div>
  </div>
</header>
