<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>${editMode ? '编辑学生' : '新增学生'} - 班级学生成绩管理</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=2.1">
</head>
<body>
<%@ include file="nav.jsp" %>
<main class="container page">
  <div class="page-head">
    <div>
      <p class="eyebrow">${editMode ? 'Edit Student' : 'New Student'}</p>
      <h1 class="page-title">${editMode ? '编辑学生' : '新增学生'}</h1>
      <p class="page-subtitle">${editMode ? '更新学生档案信息，保存后返回学生列表。' : '填写学生基础信息，学号必须唯一。'}</p>
    </div>
    <div class="page-actions">
      <a class="btn btn-secondary" href="${ctx}/student/list">← 返回学生列表</a>
    </div>
  </div>

  <div class="card form-card">
    <div class="form-card-head">
      <div class="form-card-icon">${editMode ? '✎' : '＋'}</div>
      <div>
        <h2>${editMode ? '修改学生档案' : '建立学生档案'}</h2>
        <p>带 <span class="req">*</span> 的字段为必填项</p>
      </div>
    </div>

    <c:if test="${not empty error}">
      <div class="alert alert-error" role="alert">
        <span class="alert-icon">!</span>
        <span><c:out value="${error}" /></span>
      </div>
    </c:if>

    <form class="form-grid" action="${ctx}${editMode ? '/student/edit' : '/student/add'}" method="post">
      <c:if test="${editMode}">
        <input type="hidden" name="id" value="${student.id}">
      </c:if>
      <div class="form-group">
        <label for="studentNo">学号 <span class="req">*</span></label>
        <input id="studentNo" type="text" name="studentNo" value="${fn:escapeXml(student.studentNo)}" placeholder="例如：2024004" maxlength="20" required>
        <p class="form-hint">学号在整个学生表中必须唯一，保存时会自动去除首尾空格。</p>
      </div>
      <div class="form-group">
        <label for="name">姓名 <span class="req">*</span></label>
        <input id="name" type="text" name="name" value="${fn:escapeXml(student.name)}" placeholder="请输入学生姓名" maxlength="50" required>
        <p class="form-hint">姓名不能为空，最多 50 个字符。</p>
      </div>
      <div class="form-group form-span-2">
        <label for="className">班级</label>
        <input id="className" type="text" name="className" value="${fn:escapeXml(student.className)}" placeholder="例如：软件工程2班（可不填）" maxlength="50">
        <p class="form-hint">班级为可选项，不填写也可以正常保存学生档案。</p>
      </div>
      <div class="form-actions form-span-2">
        <button class="btn btn-primary btn-lg" type="submit">${editMode ? '保存修改' : '确认新增学生'}</button>
        <a class="btn btn-secondary btn-lg" href="${ctx}/student/list">取消</a>
      </div>
    </form>
  </div>
</main>
</body>
</html>
