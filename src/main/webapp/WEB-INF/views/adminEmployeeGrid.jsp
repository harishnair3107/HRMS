<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<layout:layout>
<div class="d-flex align-items-center justify-content-between mb-3">
  <h2 class="mb-1">Employee</h2>
  <div class="d-flex align-items-center border bg-white rounded p-1">
    <a href="${ctx}/admin/employee-list" class="btn btn-icon btn-sm me-1"><i class="ti ti-list-tree"></i></a>
    <a href="${ctx}/admin/employee-grid" class="btn btn-icon btn-sm active bg-primary text-white"><i class="ti ti-layout-grid"></i></a>
  </div>
</div>
<div class="row">
  <div class="col-lg-3 col-md-6 d-flex"><div class="card flex-fill"><div class="card-body d-flex align-items-center">
    <span class="avatar avatar-lg bg-dark rounded-circle"><i class="ti ti-users"></i></span>
    <div class="ms-2"><p class="fs-12 fw-medium mb-1">Total Employee</p><h4>${stats.total}</h4></div>
  </div></div></div>
  <div class="col-lg-3 col-md-6 d-flex"><div class="card flex-fill"><div class="card-body d-flex align-items-center">
    <span class="avatar avatar-lg bg-success rounded-circle"><i class="ti ti-user-share"></i></span>
    <div class="ms-2"><p class="fs-12 fw-medium mb-1">Active</p><h4>${stats.active}</h4></div>
  </div></div></div>
  <div class="col-lg-3 col-md-6 d-flex"><div class="card flex-fill"><div class="card-body d-flex align-items-center">
    <span class="avatar avatar-lg bg-danger rounded-circle"><i class="ti ti-user-pause"></i></span>
    <div class="ms-2"><p class="fs-12 fw-medium mb-1">Inactive</p><h4>${stats.inactive}</h4></div>
  </div></div></div>
  <div class="col-lg-3 col-md-6 d-flex"><div class="card flex-fill"><div class="card-body d-flex align-items-center">
    <span class="avatar avatar-lg bg-info rounded-circle"><i class="ti ti-user-plus"></i></span>
    <div class="ms-2"><p class="fs-12 fw-medium mb-1">New Joiners (30 days)</p><h4>${stats.newJoiners}</h4></div>
  </div></div></div>
</div>
<div class="card"><div class="card-body p-3 d-flex align-items-center justify-content-between">
  <h5>Employees Grid</h5>
  <input type="search" id="empSearch" class="form-control w-auto" placeholder="Search loaded employees">
</div></div>
<div class="row">
  <c:forEach var="e" items="${employees}">
    <div class="col-xl-3 col-lg-4 col-md-6 emp-card"><div class="card"><div class="card-body text-center">
      <a href="${ctx}/admin/employee-details?id=${e.employeeId}" class="avatar avatar-xl avatar-rounded border p-1 border-primary rounded-circle mb-2">
        <img src="${ctx}/<c:out value='${e.profilePicture}'/>" class="img-fluid rounded-circle" alt="Profile"
             onerror="this.onerror=null;this.src='${ctx}/assets/img/profiles/avatar-12.jpg'">
      </a>
      <h6 class="mb-1"><a href="${ctx}/admin/employee-details?id=${e.employeeId}"><c:out value="${e.employeeName}"/></a></h6>
      <span class="badge bg-pink-transparent fs-10 fw-medium"><c:out value="${empty e.designation ? 'Not assigned' : e.designation}"/></span>
      <p class="fs-12 mt-2 mb-1"><c:out value="${e.department}"/></p>
      <p class="fs-12 mb-1"><c:out value="${e.email}"/></p>
      <p class="fs-12 mb-1"><c:out value="${e.phone}"/></p>
      <c:if test="${not empty e.joiningDate}"><p class="fs-12 mb-1">Joined ${e.joiningDate}</p></c:if>
      <span class="badge ${e.status eq 'Active' ? 'badge-success' : 'badge-danger'}"><c:out value="${empty e.status ? 'Inactive' : e.status}"/></span>
    </div></div></div>
  </c:forEach>
  <c:if test="${empty employees}"><div class="col-12"><p class="text-center">No employees found.</p></div></c:if>
  <c:if test="${employees.size() < stats.total}">
    <div class="col-12 text-center mb-4"><a href="${ctx}/admin/employee-grid?limit=${limit + 12}" class="btn btn-primary">Load More</a></div>
  </c:if>
</div>
<script>
document.getElementById('empSearch').addEventListener('input', function () {
  var q = this.value.toLowerCase();
  document.querySelectorAll('.emp-card').forEach(function (card) {
    card.classList.toggle('d-none', card.textContent.toLowerCase().indexOf(q) === -1);
  });
});
</script>
</layout:layout>
