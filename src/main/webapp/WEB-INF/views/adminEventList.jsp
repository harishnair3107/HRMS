<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<layout:layout>
<div class="d-flex align-items-center justify-content-between mb-3"><h2 class="mb-1">Holidays</h2><c:if test="${isAdmin}"><button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addEventModal"><i class="ti ti-circle-plus me-2"></i>Add New Event</button></c:if></div>
<c:if test="${not empty sessionScope.eventError}">
  <div class="alert alert-danger"><c:out value="${sessionScope.eventError}"/></div>
  <c:remove var="eventError" scope="session"/>
</c:if>
<div class="card">
  <div class="card-header"><h5 class="mb-0">Holidays Details</h5></div>
  <div class="card-body"><div class="table-responsive"><table class="table" id="mytable">
    <thead><tr><th>ID</th><th>Title</th><th>Date</th><th>Status</th><th>Action</th></tr></thead>
    <tbody><c:forEach var="e" items="${events}"><tr>
      <td>${e.id}</td><td><c:out value="${e.title}"/></td><td><c:out value="${e.date}"/></td>
      <td><c:choose><c:when test="${isAdmin}"><form method="post" style="display:inline"><input type="hidden" name="op" value="toggle"><input type="hidden" name="id" value="${e.id}"><button type="submit" class="badge border-0 ${e.status eq 'Active' ? 'badge-success' : 'badge-danger'}"><c:out value="${e.status}"/></button></form></c:when>
        <c:otherwise><c:out value="${e.status}"/></c:otherwise></c:choose></td>
      <td><c:if test="${isAdmin}">
        <button type="button" class="btn btn-sm editEventBtn" aria-label="Edit" data-id="${e.id}" data-title="<c:out value='${e.title}'/>" data-date="${e.date}" data-type="${e.typeId}"><i class="ti ti-edit"></i></button>
        <form method="post" style="display:inline" onsubmit="return confirm('Delete this event?');"><input type="hidden" name="op" value="deleteEvent"><input type="hidden" name="id" value="${e.id}"><button type="submit" class="btn btn-sm"><i class="ti ti-trash"></i></button></form>
      </c:if></td>
    </tr></c:forEach></tbody>
  </table></div></div>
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
<div class="modal fade" id="editEventModal" tabindex="-1"><div class="modal-dialog"><div class="modal-content">
<div class="modal-header"><h5 class="modal-title">Edit Event</h5><button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button></div>
<div class="modal-body"><form method="post">
  <input type="hidden" name="op" value="updateEvent"><input type="hidden" name="id">
  <div class="mb-3"><label class="form-label">Event Title</label><input type="text" name="title" class="form-control" maxlength="200" required></div>
  <div class="mb-3"><label class="form-label">Event Date</label><input type="date" name="date" class="form-control" required></div>
  <div class="mb-3"><label class="form-label">Event Type</label><select name="typeId" class="form-control" required>
    <option value="">Select Event Type</option>
    <c:forEach var="t" items="${types}"><option value="${t.id}"><c:out value="${t.name}"/></option></c:forEach>
  </select></div>
  <button type="submit" class="btn btn-primary">Update Event</button>
</form></div></div></div></div>
<script>
document.addEventListener('DOMContentLoaded', function () {
  var edit = document.getElementById('editEventModal');
  document.body.appendChild(edit);
  document.body.appendChild(document.getElementById('addEventModal'));
  document.getElementById('mytable').addEventListener('click', function (ev) {
    var b = ev.target.closest('.editEventBtn');
    if (!b) return;
    var f = edit.querySelector('form');
    f.elements.id.value = b.dataset.id;
    f.elements.title.value = b.dataset.title;
    f.elements.date.value = b.dataset.date;
    f.elements.typeId.value = b.dataset.type;
    bootstrap.Modal.getOrCreateInstance(edit).show();
  });
  if (window.jQuery && jQuery.fn.DataTable) {
    jQuery('#mytable').DataTable({ pageLength: 5, lengthMenu: [5, 10, 25, 50, 100] });
  }
});
</script>
</layout:layout>
