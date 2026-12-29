<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:if test="${not empty flashSuccess}">
  <div class="alert alert-success" role="status">
    <span class="alert-icon">✓</span>
    <span><c:out value="${flashSuccess}" /></span>
    <c:remove var="flashSuccess" scope="session" />
  </div>
</c:if>
<c:if test="${not empty flashError}">
  <div class="alert alert-error" role="alert">
    <span class="alert-icon">!</span>
    <span><c:out value="${flashError}" /></span>
    <c:remove var="flashError" scope="session" />
  </div>
</c:if>
