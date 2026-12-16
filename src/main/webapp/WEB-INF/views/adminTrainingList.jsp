<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="url" value="${pageContext.request.contextPath}/admin/training"/>
<layout:layout>
<c:if test="${not empty sessionScope.msg}"><div class="alert alert-success"><c:out value="${sessionScope.msg}"/></div><c:remove var="msg" scope="session"/></c:if>
<c:if test="${not empty sessionScope.error}"><div class="alert alert-danger"><c:out value="${sessionScope.error}"/></div><c:remove var="error" scope="session"/></c:if>
<div class="card">
  <div class="card-header d-flex justify-content-between align-items-center"><h5>Training Type List</h5><a href="${url}?action=type" class="btn btn-primary"><i class="ti ti-circle-plus me-2"></i>Add Training Type</a></div>
  <div class="card-body"><div class="table-responsive"><table class="table training-table">
    <thead><tr><th>ID</th><th>Type</th><th>Description</th><th>Status</th><th>Action</th></tr></thead>
    <tbody><c:forEach var="t" items="${types}"><tr>
      <td>${t.id}</td><td><c:out value="${t.name}"/></td><td><c:out value="${t.description}"/></td><td><span class="badge ${t.status eq 'Active' ? 'badge-success' : 'badge-danger'}"><c:out value="${t.status}"/></span></td><td><a href="${url}?action=type&id=${t.id}" class="me-2"><i class="ti ti-edit"></i></a>
        <form method="post" action="${url}" enctype="multipart/form-data" style="display:inline" onsubmit="return confirm('Are you sure to delete this record?')"><input type="hidden" name="op" value="deleteType"><input type="hidden" name="id" value="${t.id}"><button type="submit" class="btn btn-sm" aria-label="Delete"><i class="ti ti-trash"></i></button></form></td>
    </tr></c:forEach></tbody>
  </table></div></div>
</div>
<div class="card">
  <div class="card-header d-flex justify-content-between align-items-center"><h5>Trainer List</h5><a href="${url}?action=trainer" class="btn btn-primary"><i class="ti ti-circle-plus me-2"></i>Add Trainer</a></div>
  <div class="card-body"><div class="table-responsive"><table class="table training-table">
    <thead><tr><th>ID</th><th>Name</th><th>Role</th><th>Phone</th><th>Email</th><th>Description</th><th>Status</th><th>Action</th></tr></thead>
    <tbody><c:forEach var="r" items="${trainers}"><tr>
      <td>${r.id}</td><td><img src="${pageContext.request.contextPath}/Content/uploads/<c:out value='${r.picture}'/>" class="rounded-circle me-2" width="36" height="36" alt=""><c:out value="${r.firstName} ${r.lastName}"/></td>
      <td><c:out value="${r.role}"/></td><td>${r.phone}</td><td><c:out value="${r.email}"/></td><td><c:out value="${r.description}"/></td><td><span class="badge ${r.status eq 'Active' ? 'badge-success' : 'badge-danger'}"><c:out value="${r.status}"/></span></td><td><a href="${url}?action=trainer&id=${r.id}" class="me-2"><i class="ti ti-edit"></i></a>
        <form method="post" action="${url}" enctype="multipart/form-data" style="display:inline" onsubmit="return confirm('Are you sure to delete this record?')"><input type="hidden" name="op" value="deleteTrainer"><input type="hidden" name="id" value="${r.id}"><button type="submit" class="btn btn-sm" aria-label="Delete"><i class="ti ti-trash"></i></button></form></td>
    </tr></c:forEach></tbody>
  </table></div></div>
</div>
<script>
document.addEventListener('DOMContentLoaded', function () {
  if (window.jQuery && jQuery.fn.DataTable) {
    jQuery('.training-table').DataTable({ order: [[0, 'desc']], pageLength: 10 });
  }
});
</script>
</layout:layout>
