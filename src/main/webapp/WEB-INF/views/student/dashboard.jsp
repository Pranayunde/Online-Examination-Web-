<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %><c:set var="pageTitle" value="Student dashboard"/><%@ include file="../header.jspf" %>

<section class="student-welcome">
  <div class="welcome-copy"><p class="eyebrow">YOUR LEARNING SPACE</p><h1>Keep your curiosity<br>in motion<span>.</span></h1><p>Pick a challenge, take it at your pace, and build on what you learn.</p></div>
  <div class="welcome-art" aria-hidden="true"><div class="art-orbit orbit-one"></div><div class="art-orbit orbit-two"></div><div class="art-core">Q</div><span class="art-tag tag-top">FOCUS</span><span class="art-tag tag-bottom">GROWTH ↗</span></div>
</section>

<div class="section-heading"><div><p class="eyebrow">PICK YOUR NEXT CHALLENGE</p><h2>Open exams</h2></div><span class="section-caption"><c:out value="${empty exams ? 0 : exams.size()}"/> available</span></div>
<div class="row g-3 mb-5">
  <c:choose>
    <c:when test="${empty exams}"><div class="col-12"><div class="empty-state"><span class="empty-icon">☼</span><div><h3>Nothing open right now</h3><p>There are no exams to take at the moment. Check back soon.</p></div></div></div></c:when>
    <c:otherwise><c:forEach var="exam" items="${exams}">
      <div class="col-md-6 col-xl-4"><article class="challenge-card">
        <div class="challenge-top"><span class="challenge-index">QUIZORA / <c:out value="${exam.id}"/></span><span class="challenge-arrow" aria-hidden="true">↗</span></div>
        <div class="challenge-content"><span class="challenge-status"><i></i> OPEN FOR ATTEMPTS</span><h3><c:out value="${exam.title}"/></h3><p><c:out value="${exam.description}"/></p></div>
        <div class="challenge-meta"><span><b><c:out value="${exam.durationMinutes}"/></b> min</span><span><b><c:out value="${exam.questionCount}"/></b> questions</span><span><b><c:out value="${exam.attemptCount}"/></b> attempts</span></div>
        <a class="challenge-action" href="${pageContext.request.contextPath}/student/exam?examId=${exam.id}"><c:choose><c:when test="${exam.attemptCount gt 0}">Try again</c:when><c:otherwise>Start this exam</c:otherwise></c:choose><span aria-hidden="true">→</span></a>
      </article></div>
    </c:forEach></c:otherwise>
  </c:choose>
</div>

<section class="attempt-section">
  <div class="section-heading"><div><p class="eyebrow">YOUR HISTORY</p><h2>Recent attempts</h2></div><a class="text-link" href="${pageContext.request.contextPath}/student/results">Full results <span aria-hidden="true">→</span></a></div>
  <c:choose><c:when test="${empty results}"><div class="empty-state compact"><span class="empty-icon">◷</span><div><h3>Your first result will show up here</h3><p>Once you submit an exam, you can come back to review it.</p></div></div></c:when>
    <c:otherwise><div class="attempt-list"><c:forEach var="r" items="${results}" begin="0" end="4">
      <c:choose><c:when test="${r.deletedByAdmin}"><div class="attempt-row"><span class="attempt-icon muted-icon">—</span><div class="attempt-name"><b>Deleted by admin</b><small>This attempt is no longer available</small></div></div></c:when><c:otherwise>
        <div class="attempt-row"><span class="attempt-icon">✓</span><div class="attempt-name"><b><c:out value="${r.examTitle}"/></b><small><c:out value="${r.submittedAt}"/></small></div><div class="attempt-score"><b>${r.score}<span> / ${r.total}</span></b><small>SCORE</small></div><a class="attempt-review" href="${pageContext.request.contextPath}/student/result?id=${r.id}">Review <span aria-hidden="true">↗</span></a></div>
      </c:otherwise></c:choose>
    </c:forEach></div></c:otherwise></c:choose>
</section>

<%@ include file="../footer.jspf" %>
