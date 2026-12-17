<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Student sign in"/>
<%@ include file="../header.jspf" %>

<section class="auth-layout">
  <div class="auth-story">
    <div class="story-mark">Q<span>+</span></div>
    <p class="story-kicker">A calmer way to test your progress</p>
    <h1>Make your next<br>answer count.</h1>
    <p class="story-copy">Pick up where you left off, take a fresh challenge, and keep every result in one place.</p>
    <div class="story-preview" aria-hidden="true">
      <div class="preview-top"><span>YOUR LEARNING SPACE</span><span class="preview-live">● READY</span></div>
      <div class="preview-line"><i>01</i><span><b>Choose a challenge</b><small>Find an exam that fits your focus</small></span><strong>↗</strong></div>
      <div class="preview-line"><i>02</i><span><b>Work at your pace</b><small>A clear timer keeps you on track</small></span><strong>◷</strong></div>
      <div class="preview-line"><i>03</i><span><b>See your progress</b><small>Review every submitted attempt</small></span><strong>✓</strong></div>
    </div>
    <div class="story-footer"><span>LEARN · PRACTICE · GROW</span><span>01 / 03</span></div>
  </div>
  <div class="auth-panel">
    <div class="auth-panel-heading"><p class="eyebrow">STUDENT ACCESS</p><h2>Welcome back</h2><p>Sign in to open your learning space.</p></div>
    <c:if test="${not empty error}"><div class="alert alert-danger"><c:out value="${error}"/></div></c:if>
    <c:if test="${not empty sessionScope.flash}"><div class="alert alert-success"><c:out value="${sessionScope.flash}"/></div><c:remove var="flash" scope="session"/></c:if>
    <form method="post" action="${pageContext.request.contextPath}/login" class="auth-form">
      <label class="form-label" for="studentEmail">Email address</label>
      <input class="form-control mb-3" id="studentEmail" type="email" name="email" placeholder="you@example.com" required autocomplete="username">
      <div class="d-flex justify-content-between align-items-center"><label class="form-label" for="studentPassword">Password</label><span class="field-hint">Your account password</span></div>
      <input class="form-control mb-4" id="studentPassword" type="password" name="password" placeholder="Enter your password" required autocomplete="current-password">
      <button class="btn btn-primary w-100" type="submit">Continue to dashboard <span aria-hidden="true">→</span></button>
    </form>
    <p class="auth-switch">New to Quizora? <a href="${pageContext.request.contextPath}/register">Create a student account</a></p>
    <a class="admin-entry" href="${pageContext.request.contextPath}/admin-login"><span>Administrator?</span> Use the admin sign in <span aria-hidden="true">↗</span></a>
  </div>
</section>

<%@ include file="../footer.jspf" %>
