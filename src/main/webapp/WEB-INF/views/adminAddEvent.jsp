<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<layout:layout>
<div class="d-flex align-items-center justify-content-between mb-3"><h2 class="mb-1">Events</h2><c:if test="${isAdmin}"><button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addEventModal"><i class="ti ti-circle-plus me-2"></i>Add New Event</button></c:if></div>
<c:if test="${not empty sessionScope.eventError}">
  <div class="alert alert-danger"><c:out value="${sessionScope.eventError}"/></div>
  <c:remove var="eventError" scope="session"/>
</c:if>
<div class="row">
  <div class="col-xl-8"><div class="card"><div class="card-body"><div id="calendar"></div></div></div></div>
  <div class="col-xl-4"><div class="card"><div class="card-body" style="max-height:700px;overflow-y:auto">
    <c:forEach var="e" items="${events}"><c:if test="${e.status eq 'Active'}">
      <div class="ev border rounded p-3 mb-2" data-title="<c:out value='${e.title}'/>" data-date="${e.date}" data-color="<c:out value='${e.color}'/>">
        <h6><c:out value="${e.title}"/></h6><span><c:out value="${e.date}"/> &middot; <c:out value="${e.typeName}"/></span>
      </div>
    </c:if></c:forEach>
  </div></div></div>
</div>
<div class="modal fade" id="addEventModal" tabindex="-1"><div class="modal-dialog"><div class="modal-content">
<div class="modal-header"><h5 class="modal-title">Add New Event</h5><button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button></div>
<div class="modal-body"><form method="post">
  <input type="hidden" name="op" value="addEvent">
  <div class="mb-3"><label class="form-label">Event Title</label><input type="text" name="title" class="form-control" maxlength="200" required></div>
  <div class="mb-3"><label class="form-label">Event Date</label><input type="date" name="date" class="form-control" required></div>
  <div class="mb-3"><label class="form-label">Event Type</label><select name="typeId" class="form-control" required>
    <option value="">Select Event Type</option>
    <c:forEach var="t" items="${types}"><option value="${t.id}"><c:out value="${t.name}"/></option></c:forEach>
  </select></div>
  <button type="submit" class="btn btn-primary">Add Event</button>
</form></div></div></div></div>
<script src="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.15/index.global.min.js"></script>
<script>
document.addEventListener('DOMContentLoaded', function () {
  var modal = document.getElementById('addEventModal');
  document.body.appendChild(modal);
  if (!window.FullCalendar) {
    document.getElementById('calendar').textContent = 'Calendar library did not load. Check your internet connection.';
    return;
  }
  new FullCalendar.Calendar(document.getElementById('calendar'), {
    initialView: 'dayGridMonth',
    headerToolbar: { left: 'prev,next today', center: 'title', right: 'dayGridMonth,timeGridWeek,timeGridDay' },
    events: Array.from(document.querySelectorAll('.ev')).map(function (el) {
      var d = el.dataset;
      return { title: d.title, start: d.date, allDay: true, backgroundColor: d.color, borderColor: d.color };
    }),
    dateClick: function (i) {
      if (!${isAdmin}) return;
      modal.querySelector('[name=date]').value = i.dateStr.substring(0, 10);
      bootstrap.Modal.getOrCreateInstance(modal).show();
    }
  }).render();
});
</script>
</layout:layout>
