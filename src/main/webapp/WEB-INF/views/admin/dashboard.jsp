<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Admin dashboard"/>
<%@ include file="../header.jspf" %>

<section class="admin-welcome">
  <div><p class="eyebrow">QUIZORA / CONTROL ROOM</p><h1>Exam overview</h1><p>Build thoughtful assessments and track how students are doing.</p></div>
  <div class="admin-actions"><a class="admin-secondary-action" href="${pageContext.request.contextPath}/admin/questions">Question bank <span>↗</span></a><a class="admin-primary-action" href="${pageContext.request.contextPath}/admin/exams">Manage exams <span>→</span></a></div>
</section>

<c:if test="${not empty adminMessage}"><div class="alert alert-info"><c:out value="${adminMessage}"/></div></c:if>

<div class="admin-metrics mb-5">
  <div class="metric-tile"><span class="metric-number">01</span><div><small>QUESTION LIBRARY</small><strong>${questionCount}</strong><span>questions available</span></div><i>▤</i></div>
  <div class="metric-tile"><span class="metric-number">02</span><div><small>ASSESSMENTS</small><strong>${examCount}</strong><span>managed exams</span></div><i>◫</i></div>
  <div class="metric-tile metric-highlight"><span class="metric-number">03</span><div><small>STUDENT ACTIVITY</small><strong>${results.size()}</strong><span>submitted attempts</span></div><i>↗</i></div>
</div>

<div class="admin-results-panel">
  <div class="admin-panel-heading"><div><p class="eyebrow">LATEST ACTIVITY</p><h2>Student attempts</h2></div><span>RECENT SUBMISSIONS</span></div>
  <div class="card border-0 shadow-sm"><div class="card-body">
    <c:choose>
      <c:when test="${empty results}"><p class="text-secondary mb-0">Student results will appear here after an exam is submitted.</p></c:when>
      <c:otherwise>
        <div class="table-responsive">
          <table class="table align-middle mb-0">
            <thead><tr><th>Student</th><th>Exam</th><th>Submitted</th><th>Score</th><th>Actions</th></tr></thead>
            <tbody>
              <c:forEach var="r" items="${results}" begin="0" end="9">
                <tr>
                  <td><c:out value="${r.studentName}"/></td>
                  <td><c:choose><c:when test="${r.deletedByAdmin}"><em>Deleted by admin</em></c:when><c:otherwise><c:out value="${r.examTitle}"/></c:otherwise></c:choose></td>
                  <td><c:out value="${r.submittedAt}"/></td>
                  <td>${r.score} / ${r.total}</td>
                  <td class="text-end text-nowrap"><c:if test="${not r.deletedByAdmin}"><a class="me-2" href="${pageContext.request.contextPath}/admin/result?id=${r.id}">Review</a><form class="d-inline" method="post" action="${pageContext.request.contextPath}/admin/result/delete" data-site-confirm="Delete this attempt? The student will see Deleted by admin in its place." data-confirm-title="Delete attempt" data-confirm-yes="Delete attempt"><input type="hidden" name="csrfToken" value="${csrfToken}"><input type="hidden" name="id" value="${r.id}"><input type="hidden" name="returnTo" value="dashboard"><button class="btn btn-sm btn-outline-danger" type="submit">Delete</button></form></c:if><c:if test="${r.deletedByAdmin}"><em>Deleted by admin</em></c:if></td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </c:otherwise>
    </c:choose>
  </div></div>
</div>

<%@ include file="../footer.jspf" %>
