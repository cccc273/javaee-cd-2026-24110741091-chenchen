<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><c:out value="${student.name}" />的成绩档案 - 班级学生成绩管理</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=2.1">
</head>
<body>
<%@ include file="nav.jsp" %>
<main class="container page">
  <%@ include file="messages.jsp" %>

  <div class="page-head">
    <div>
      <p class="eyebrow">Student Score Profile</p>
      <h1 class="page-title"><c:out value="${student.name}" />的成绩档案</h1>
      <p class="page-subtitle">学号 <strong><c:out value="${student.studentNo}" /></strong> · 在这里查看该生已有成绩，并直接为这位同学添加一门新课程成绩。</p>
    </div>
    <div class="page-actions">
      <a class="btn btn-secondary" href="${ctx}/student/list">← 返回学生列表</a>
      <a class="btn btn-secondary" href="${ctx}/student/edit?id=${student.id}">编辑学生档案</a>
    </div>
  </div>

  <section class="profile-layout">
    <article class="card profile-card">
      <div class="profile-head">
        <div class="avatar-lg"><c:out value="${fn:substring(student.name, 0, 1)}" /></div>
        <div>
          <h2><c:out value="${student.name}" /></h2>
          <span class="student-no"><c:out value="${student.studentNo}" /></span>
        </div>
      </div>
      <div class="profile-meta">
        <div class="meta-item"><span>所属班级</span><strong><c:choose><c:when test="${not empty student.className}"><c:out value="${student.className}" /></c:when><c:otherwise>未填写</c:otherwise></c:choose></strong></div>
        <div class="meta-item"><span>建档时间</span><strong><c:out value="${student.createTime}" /></strong></div>
      </div>
      <div class="mini-stats">
        <div class="mini-stat"><span>已录课程</span><strong>${studentScoreCount}</strong></div>
        <div class="mini-stat"><span>平均分</span><strong><c:choose><c:when test="${not empty studentAvgScore}">${studentAvgScore}</c:when><c:otherwise>--</c:otherwise></c:choose></strong></div>
        <div class="mini-stat"><span>及格率</span><strong>${studentPassRate}%</strong></div>
      </div>
    </article>

    <article class="card inline-form-card">
      <div class="form-card-head">
        <div class="form-card-icon">＋</div>
        <div>
          <h2>为<c:out value="${student.name}" />添加新成绩</h2>
          <p>只需填写课程名称和分数，学生已自动确定为当前档案；修改人记录为当前登录用户 <strong><c:out value="${sessionScope.loginUser.realName}" /></strong>。</p>
        </div>
      </div>
      <form class="form-grid" action="${ctx}/score/add" method="post">
        <input type="hidden" name="studentId" value="${student.id}">
        <input type="hidden" name="from" value="detail">
        <div class="form-group">
          <label for="courseName">新课程名称 <span class="req">*</span></label>
          <input id="courseName" type="text" name="courseName" value="${fn:escapeXml(inlineCourseName)}" list="courseOptions" placeholder="例如：数据结构" maxlength="50" autocomplete="off" required>
          <datalist id="courseOptions">
            <c:forEach items="${courseNames}" var="course">
              <option value="${fn:escapeXml(course)}"></option>
            </c:forEach>
          </datalist>
          <p class="form-hint">可选择已有课程，也可输入新课程；同一学生不能重复录入同一门课程。</p>
        </div>
        <div class="form-group">
          <label for="score">分数（0～100） <span class="req">*</span></label>
          <input id="score" type="number" name="score" value="${fn:escapeXml(inlineScore)}" min="0" max="100" step="0.01" placeholder="例如：93.5" required>
          <p class="form-hint">支持 0 和 100 两个端点，保留两位小数。</p>
        </div>
        <div class="form-actions form-span-2">
          <button class="btn btn-primary btn-lg" type="submit">＋ 添加到该学生成绩单</button>
        </div>
      </form>
    </article>
  </section>

  <div class="section-head">
    <div>
      <h2><c:out value="${student.name}" />的已有成绩</h2>
      <p>共 ${studentScoreCount} 条记录 · 按成绩 ID 从小到大排列<c:if test="${studentScoreCount > 0}"> · 最高分 ${studentHighest} / 最低分 ${studentLowest}</c:if></p>
    </div>
    <a class="btn btn-sm btn-soft-primary" href="${ctx}/score/list">查看全部成绩 →</a>
  </div>

  <div class="card table-card">
    <c:choose>
      <c:when test="${empty studentScores}">
        <div class="empty-state">
          <div class="empty-icon">∅</div>
          <strong><c:out value="${student.name}" />还没有成绩记录</strong>
          <p>可以直接使用上方“添加新成绩”表单，为这位同学录入第一门课程成绩。</p>
        </div>
      </c:when>
      <c:otherwise>
        <div class="table-wrap">
          <table class="data-table">
            <thead>
              <tr>
                <th class="col-id">ID</th>
                <th>课程</th>
                <th>分数</th>
                <th>等级</th>
                <th>修改人</th>
                <th>更新时间</th>
                <th class="col-actions">操作</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach items="${studentScores}" var="sc">
                <tr>
                  <td><span class="id-chip">#${sc.id}</span></td>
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
                  <td><a class="btn btn-sm btn-secondary" href="${ctx}/score/edit?id=${sc.id}">修改成绩</a></td>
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
