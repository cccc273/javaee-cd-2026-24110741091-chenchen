<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>成绩管理 - 班级学生成绩管理</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=2.1">
</head>
<body>
<%@ include file="nav.jsp" %>
<main class="container page">
  <%@ include file="messages.jsp" %>

  <div class="page-head">
    <div>
      <p class="eyebrow">Score Records</p>
      <h1 class="page-title">成绩管理</h1>
      <p class="page-subtitle">
        共 <strong>${fn:length(scores)}</strong> 条成绩记录
        <c:if test="${not empty keyword}">，当前搜索“<c:out value="${keyword}" />”</c:if>
        · 列表按 ID 从小到大自上而下排列
      </p>
    </div>
    <div class="page-actions">
      <a class="btn btn-primary" href="${ctx}/score/add">＋ 录入成绩</a>
      <a class="btn btn-secondary" href="${ctx}/student/list">从学生列表录入</a>
    </div>
  </div>

  <div class="card toolbar-card">
    <form class="searchbar" action="${ctx}/score/list" method="get">
      <div class="search-input-wrap">
        <input type="search" name="keyword" value="${fn:escapeXml(keyword)}" placeholder="按学号、姓名或课程名称搜索成绩..." aria-label="搜索成绩">
      </div>
      <button class="btn btn-primary" type="submit">搜索</button>
      <c:if test="${not empty keyword}">
        <a class="btn btn-ghost" href="${ctx}/score/list">清除筛选</a>
      </c:if>
    </form>
  </div>

  <div class="card table-card">
    <c:choose>
      <c:when test="${empty scores}">
        <div class="empty-state">
          <div class="empty-icon">∅</div>
          <strong>没有找到符合条件的成绩记录</strong>
          <p>可以更换搜索关键词，或点击“录入成绩”为某位学生添加课程成绩。</p>
        </div>
      </c:when>
      <c:otherwise>
        <div class="table-wrap">
          <table class="data-table">
            <thead>
              <tr>
                <th class="col-id">ID</th>
                <th>学号</th>
                <th>学生</th>
                <th>课程</th>
                <th>分数</th>
                <th>等级</th>
                <th>修改人</th>
                <th>更新时间</th>
                <th class="col-actions">操作</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach items="${scores}" var="sc">
                <tr>
                  <td><span class="id-chip">#${sc.id}</span></td>
                  <td><span class="mono"><c:out value="${sc.studentNo}" /></span></td>
                  <td>
                    <a class="person-cell person-link" href="${ctx}/student/detail?id=${sc.studentId}" title="查看 ${fn:escapeXml(sc.studentName)} 的成绩档案">
                      <span class="person-avatar"><c:out value="${fn:substring(sc.studentName, 0, 1)}" /></span>
                      <strong><c:out value="${sc.studentName}" /></strong>
                    </a>
                  </td>
                  <td><strong><c:out value="${sc.courseName}" /></strong></td>
                  <td><span class="score-text"><c:out value="${sc.score}" /></span></td>
                  <td>
                    <c:choose>
                      <c:when test="${sc.score >= 90}"><span class="badge badge-excellent">优秀</span></c:when>
                      <c:when test="${sc.score >= 80}"><span class="badge badge-good">良好</span></c:when>
                      <c:when test="${sc.score >= 70}"><span class="badge badge-medium">中等</span></c:when>
                      <c:when test="${sc.score >= 60}"><span class="badge badge-pass">及格</span></c:when>
                      <c:otherwise><span class="badge badge-fail">不及格</span></c:otherwise>
                    </c:choose>
                  </td>
                  <td><c:out value="${sc.modifier}" /></td>
                  <td class="num">
                    <c:choose>
                      <c:when test="${not empty sc.updateTime}"><c:out value="${sc.updateTime}" /></c:when>
                      <c:otherwise><span class="muted">未修改</span></c:otherwise>
                    </c:choose>
                  </td>
                  <td>
                    <div class="actions">
                      <a class="btn btn-sm btn-secondary" href="${ctx}/score/edit?id=${sc.id}">修改</a>
                      <form class="inline-form" action="${ctx}/score/delete" method="post" onsubmit="return confirm('确认删除这条成绩记录吗？');">
                        <input type="hidden" name="id" value="${sc.id}">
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
