<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>学生管理 - 班级学生成绩管理</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=2.1">
</head>
<body>
<%@ include file="nav.jsp" %>
<main class="container page">
  <%@ include file="messages.jsp" %>

  <div class="page-head">
    <div>
      <p class="eyebrow">Student Profiles</p>
      <h1 class="page-title">学生管理</h1>
      <p class="page-subtitle">
        学生列表 · 共 <strong>${fn:length(students)}</strong> 名学生
        <c:if test="${not empty keyword}">，当前搜索“<c:out value="${keyword}" />”</c:if>
        · 按 ID 从小到大排列，点击学生姓名查看成绩档案并添加新成绩
      </p>
    </div>
    <div class="page-actions">
      <a class="btn btn-primary" href="${ctx}/student/add">＋ 新增学生</a>
    </div>
  </div>

  <div class="card toolbar-card">
    <form class="searchbar" action="${ctx}/student/list" method="get">
      <div class="search-input-wrap">
        <input type="search" name="keyword" value="${fn:escapeXml(keyword)}" placeholder="按学号、姓名或班级搜索学生..." aria-label="搜索学生">
      </div>
      <button class="btn btn-primary" type="submit">搜索</button>
      <c:if test="${not empty keyword}">
        <a class="btn btn-ghost" href="${ctx}/student/list">清除筛选</a>
      </c:if>
    </form>
  </div>

  <div class="card table-card">
    <c:choose>
      <c:when test="${empty students}">
        <div class="empty-state">
          <div class="empty-icon">∅</div>
          <strong>没有找到符合条件的学生</strong>
          <p>可以更换搜索关键词，或者点击“新增学生”建立档案。</p>
        </div>
      </c:when>
      <c:otherwise>
        <div class="table-wrap">
          <table class="data-table">
            <thead>
              <tr>
                <th class="col-id">ID</th>
                <th>学号</th>
                <th>姓名</th>
                <th>班级</th>
                <th>创建时间</th>
                <th class="col-actions">操作</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach items="${students}" var="s">
                <tr>
                  <td><span class="id-chip">#${s.id}</span></td>
                  <td><span class="mono"><c:out value="${s.studentNo}" /></span></td>
                  <td>
                    <a class="person-cell person-link" href="${ctx}/student/detail?id=${s.id}" title="查看 ${fn:escapeXml(s.name)} 的成绩档案并添加课程成绩">
                      <span class="person-avatar"><c:out value="${fn:substring(s.name, 0, 1)}" /></span>
                      <strong><c:out value="${s.name}" /></strong>
                      <span aria-hidden="true" style="color:#94a3b8;font-weight:500;">›</span>
                    </a>
                  </td>
                  <td>
                    <c:choose>
                      <c:when test="${not empty s.className}"><c:out value="${s.className}" /></c:when>
                      <c:otherwise><span class="muted">未填写</span></c:otherwise>
                    </c:choose>
                  </td>
                  <td class="num"><c:out value="${s.createTime}" /></td>
                  <td>
                    <div class="actions">
                      <a class="btn btn-sm btn-secondary" href="${ctx}/student/edit?id=${s.id}">编辑</a>
                      <form class="inline-form" action="${ctx}/student/delete" method="post" onsubmit="return confirm('确认删除该学生吗？如存在关联成绩将无法删除。');">
                        <input type="hidden" name="id" value="${s.id}">
                        <button class="btn btn-sm btn-danger" type="submit">删除</button>
                      </form>
                    </div>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</main>
</body>
</html>
