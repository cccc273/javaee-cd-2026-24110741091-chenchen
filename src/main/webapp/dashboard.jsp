<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>教学概览 - 班级学生成绩管理</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=2.0">
</head>
<body>
<%@ include file="nav.jsp" %>
<main class="container page">
  <%@ include file="messages.jsp" %>

  <div class="page-head">
    <div>
      <p class="eyebrow">Teaching Overview</p>
      <h1 class="page-title">教学概览</h1>
      <p class="page-subtitle">实时汇总学生档案和成绩记录，快速掌握班级整体学习情况。</p>
    </div>
    <div class="page-actions">
      <a class="btn btn-primary" href="${ctx}/score/add">＋ 录入成绩</a>
      <a class="btn btn-secondary" href="${ctx}/student/add">＋ 新增学生</a>
    </div>
  </div>

  <section class="stats-grid" aria-label="核心指标">
    <article class="stat-card stat-blue">
      <div class="stat-icon">生</div>
      <div>
        <span class="stat-label">学生总数</span>
        <strong class="stat-value">${studentCount}<small>人</small></strong>
        <span class="stat-hint">已建立档案的学生</span>
      </div>
    </article>
    <article class="stat-card stat-violet">
      <div class="stat-icon">绩</div>
      <div>
        <span class="stat-label">成绩记录</span>
        <strong class="stat-value">${scoreCount}<small>条</small></strong>
        <span class="stat-hint">覆盖 ${courseCount} 门课程</span>
      </div>
    </article>
    <article class="stat-card stat-green">
      <div class="stat-icon">均</div>
      <div>
        <span class="stat-label">平均分</span>
        <strong class="stat-value">
          <c:choose>
            <c:when test="${not empty avgScore}">${avgScore}</c:when>
            <c:otherwise>--</c:otherwise>
          </c:choose>
        </strong>
        <span class="stat-hint">全部成绩算术平均分</span>
      </div>
    </article>
    <article class="stat-card stat-amber">
      <div class="stat-icon">及</div>
      <div>
        <span class="stat-label">及格率</span>
        <strong class="stat-value">${passRate}<small>%</small></strong>
        <span class="stat-hint">分数不低于 60 分</span>
      </div>
    </article>
  </section>

  <section class="dashboard-grid">
    <article class="card panel">
      <div class="panel-head">
        <div>
          <h2>分数段分布</h2>
          <p>按总评分划分五个等级</p>
        </div>
        <span class="panel-tag">${scoreCount} 条成绩</span>
      </div>
      <div class="progress-list">
        <c:forEach items="${gradeStats}" var="g">
          <div class="progress-row">
            <div class="progress-head">
              <span><span class="dot ${g.css}"></span>${g.label}</span>
              <span><strong>${g.count}</strong> 人 · ${g.percent}%</span>
            </div>
            <div class="progress-track">
              <div class="progress-fill ${g.css}" style="width: ${g.count == 0 ? '0' : g.percent}%"></div>
            </div>
          </div>
        </c:forEach>
      </div>
      <div class="mini-stats">
        <div class="mini-stat"><span>最高分</span><strong><c:choose><c:when test="${not empty highest}">${highest}</c:when><c:otherwise>--</c:otherwise></c:choose></strong></div>
        <div class="mini-stat"><span>最低分</span><strong><c:choose><c:when test="${not empty lowest}">${lowest}</c:when><c:otherwise>--</c:otherwise></c:choose></strong></div>
        <div class="mini-stat"><span>优良率</span><strong>${excellentRate}%</strong></div>
      </div>
    </article>

    <article class="card panel">
      <div class="panel-head">
        <div>
          <h2>课程成绩概况</h2>
          <p>按课程汇总平均分、及格率与分数区间</p>
        </div>
        <span class="panel-tag">${courseCount} 门课程</span>
      </div>
      <c:choose>
        <c:when test="${empty courseStats}">
          <div class="empty-state">
            <div class="empty-icon">∅</div>
            <strong>暂时没有成绩数据</strong>
            <p>点击右上角“录入成绩”添加第一条记录。</p>
          </div>
        </c:when>
        <c:otherwise>
          <div class="table-wrap">
            <table class="data-table" style="min-width: 560px;">
              <thead>
                <tr>
                  <th>课程</th>
                  <th>人数</th>
                  <th>平均分</th>
                  <th>及格率</th>
                  <th>最高 / 最低</th>
                </tr>
              </thead>
              <tbody>
                <c:forEach items="${courseStats}" var="c">
                  <tr>
                    <td><strong><c:out value="${c.name}" /></strong></td>
                    <td class="num">${c.count} 人</td>
                    <td><span class="score-text">${c.avg}</span></td>
                    <td><span class="badge ${c.passRate >= 80 ? 'badge-excellent' : (c.passRate >= 60 ? 'badge-good' : 'badge-fail')}">${c.passRate}%</span></td>
                    <td class="num">${c.highest} / ${c.lowest}</td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </c:otherwise>
      </c:choose>
    </article>
  </section>

  <section class="card panel recent-card">
    <div class="panel-head">
      <div>
        <h2>最近录入的成绩</h2>
        <p>按成绩记录 ID 倒序展示最新 5 条</p>
      </div>
      <a class="btn btn-sm btn-soft-primary" href="${ctx}/score/list">查看全部成绩 →</a>
    </div>
    <c:choose>
      <c:when test="${empty recentScores}">
        <div class="empty-state">
          <div class="empty-icon">∅</div>
          <strong>还没有成绩记录</strong>
          <p>先录入一条成绩，这里就会显示最新记录。</p>
        </div>
      </c:when>
      <c:otherwise>
        <div class="table-wrap">
          <table class="data-table">
            <thead>
              <tr>
                <th class="col-id">ID</th>
                <th>学生</th>
                <th>学号</th>
                <th>课程</th>
                <th>分数</th>
                <th>等级</th>
                <th>修改人</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach items="${recentScores}" var="sc">
                <tr>
                  <td><span class="id-chip">#${sc.id}</span></td>
                  <td>
                    <span class="person-cell">
                      <span class="person-avatar"><c:out value="${fn:substring(sc.studentName, 0, 1)}" /></span>
                      <span><c:out value="${sc.studentName}" /></span>
                    </span>
                  </td>
                  <td><span class="mono"><c:out value="${sc.studentNo}" /></span></td>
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
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </c:otherwise>
    </c:choose>
  </section>
</main>
</body>
</html>
