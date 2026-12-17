<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %><c:set var="pageTitle" value="Admin sign in"/><%@ include file="../header.jspf" %>
<section class="auth-layout admin-auth-layout">
  <div class="auth-story admin-story"><div class="story-mark">Q<span>+</span></div><p class="story-kicker">THE CONTROL ROOM</p><h1>Turn good questions<br>into great exams.</h1><p class="story-copy">Manage your exam library, keep sessions organized, and see how students are progressing.</p><div class="admin-feature-stack"><div><span>01</span><b>Build and publish exams</b></div><div><span>02</span><b>Organize a reusable question bank</b></div><div><span>03</span><b>Review student attempts</b></div></div><div class="story-footer"><span>QUIZORA · ADMINISTRATION</span><span>03 / 03</span></div></div>
  <div class="auth-panel"><div class="auth-panel-heading"><p class="eyebrow">SECURE ADMIN ACCESS</p><h2>Welcome, admin</h2><p>Sign in to manage the exam portal.</p></div>
    <c:if test="${not empty error}"><div class="alert alert-danger"><c:out value="${error}"/></div></c:if>
    <form method="post" action="${pageContext.request.contextPath}/admin-login" class="auth-form"><label class="form-label" for="adminUsername">Username</label><input class="form-control mb-3" id="adminUsername" name="username" placeholder="Administrator username" required autocomplete="username"><label class="form-label" for="adminPassword">Password</label><input class="form-control mb-4" id="adminPassword" type="password" name="password" placeholder="Enter your password" required autocomplete="current-password"><button class="btn btn-primary w-100" type="submit">Open admin console <span aria-hidden="true">→</span></button></form>
    <a class="admin-entry" href="${pageContext.request.contextPath}/login"><span>Student?</span> Return to student sign in <span aria-hidden="true">↗</span></a>
  </div>
</section>
<%@ include file="../footer.jspf" %>
