<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %><c:set var="pageTitle" value="Create account"/><%@ include file="../header.jspf" %>
<section class="auth-layout auth-layout-register">
  <div class="auth-story">
    <div class="story-mark">Q<span>+</span></div><p class="story-kicker">Start with one small step</p>
    <h1>Build a record<br>of what you know.</h1>
    <p class="story-copy">Your Quizora account keeps your exam attempts and answer reviews together, ready whenever you want to learn from them.</p>
    <div class="register-note"><span class="note-icon">✳</span><span><b>Your progress stays yours.</b><small>Every score and answer review is saved to your profile.</small></span></div>
    <div class="story-footer"><span>YOUR OWN PACE, YOUR OWN PROGRESS</span><span>02 / 03</span></div>
  </div>
  <div class="auth-panel">
    <div class="auth-panel-heading"><p class="eyebrow">CREATE YOUR PROFILE</p><h2>Join Quizora</h2><p>Set up your student account to get started.</p></div>
    <c:if test="${not empty error}"><div class="alert alert-danger"><c:out value="${error}"/></div></c:if>
    <form method="post" action="${pageContext.request.contextPath}/register" class="auth-form">
      <label class="form-label" for="studentName">Full name</label><input class="form-control mb-3" id="studentName" name="name" maxlength="100" placeholder="How should we address you?" required autocomplete="name">
      <label class="form-label" for="studentEmail">Email address</label><input class="form-control mb-3" id="studentEmail" type="email" name="email" maxlength="190" placeholder="you@example.com" required autocomplete="email">
      <div class="d-flex justify-content-between align-items-center"><label class="form-label" for="studentPassword">Create a password</label><span class="field-hint">At least 8 characters</span></div>
      <input class="form-control mb-4" id="studentPassword" type="password" name="password" minlength="8" placeholder="Choose a secure password" required autocomplete="new-password">
      <button class="btn btn-primary w-100" type="submit">Create my account <span aria-hidden="true">→</span></button>
    </form>
    <p class="auth-switch">Already have an account? <a href="${pageContext.request.contextPath}/login">Sign in</a></p>
    <a class="admin-entry" href="${pageContext.request.contextPath}/admin-login"><span>Administrator?</span> Use the admin sign in <span aria-hidden="true">↗</span></a>
  </div>
</section>
<%@ include file="../footer.jspf" %>
