<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<layout:layout>
<div class="mb-3"><h2 class="mb-1">Admin Dashboard</h2></div>

<div class="card border-0"><div class="card-body d-flex align-items-center">
  <span class="avatar avatar-xl flex-shrink-0"><img src="${ctx}/assets/img/profiles/avatar-12.jpg" class="rounded-circle" alt="Profile"></span>
  <h3 class="ms-3 mb-0">Welcome Back, <c:out value="${sessionScope.userName}"/></h3>
</div></div>

<div class="row">
  <div class="col-xxl-8 d-flex"><div class="row flex-fill">
    <div class="col-md-3 d-flex"><div class="card flex-fill"><div class="card-body">
      <span class="avatar rounded-circle bg-primary mb-2"><i class="ti ti-calendar-share fs-16"></i></span>
      <h6 class="fs-13 fw-medium text-default mb-1">Present Today</h6><h3 class="mb-0">${summary.presentToday} / ${summary.totalEmployees}</h3>
    </div></div></div>
    <div class="col-md-3 d-flex"><div class="card flex-fill"><div class="card-body">
      <span class="avatar rounded-circle bg-secondary mb-2"><i class="ti ti-browser fs-16"></i></span>
      <h6 class="fs-13 fw-medium text-default mb-1">Active Projects</h6><h3 class="mb-0">${summary.activeProjects} / ${summary.totalProjects}</h3>
    </div></div></div>
    <div class="col-md-3 d-flex"><div class="card flex-fill"><div class="card-body">
      <span class="avatar rounded-circle bg-info mb-2"><i class="ti ti-users-group fs-16"></i></span>
      <h6 class="fs-13 fw-medium text-default mb-1">Active Clients</h6><h3 class="mb-0">${summary.activeClients} / ${summary.totalClients}</h3>
    </div></div></div>
    <div class="col-md-3 d-flex"><div class="card flex-fill"><div class="card-body">
      <span class="avatar rounded-circle bg-pink mb-2"><i class="ti ti-checklist fs-16"></i></span>
      <h6 class="fs-13 fw-medium text-default mb-1">Total Tasks</h6><h3 class="mb-0">${summary.totalTasks}</h3>
    </div></div></div>
  </div></div>
  <div class="col-xxl-4 d-flex"><div class="card flex-fill">
    <div class="card-header"><h5 class="mb-0">Employees By Department</h5></div>
    <div class="card-body">
      <c:forEach var="d" items="${departments}"><span class="dept-data d-none" data-name="<c:out value='${d.departmentName}'/>" data-count="${d.employeeCount}"></span></c:forEach>
      <c:if test="${empty departments}"><p class="fs-13">No employees yet.</p></c:if>
      <canvas id="empDeptChart" height="300"></canvas>
    </div>
  </div></div>
</div>

<div class="row">
  <div class="col-xxl-6 d-flex"><div class="card flex-fill">
    <div class="card-header"><h5 class="mb-0">Employee Status <small class="text-muted">(this month, hours)</small></h5></div>
    <div class="card-body">
      <div class="d-flex justify-content-between mb-3"><p class="fs-13 mb-0">Total Employee</p><h3 class="mb-0">${summary.totalEmployees}</h3></div>
      <div class="border"><div class="row gx-0">
        <div class="col-6 p-2 border-end border-bottom"><p class="fs-13 mb-2"><i class="ti ti-square-filled text-primary fs-12 me-2"></i>Production <span>(${employeeStatus.productionPercent}%)</span></p><h2>${employeeStatus.productionHours}</h2></div>
        <div class="col-6 p-2 border-bottom text-end"><p class="fs-13 mb-2"><i class="ti ti-square-filled text-secondary fs-12 me-2"></i>Overtime <span>(${employeeStatus.overtimePercent}%)</span></p><h2>${employeeStatus.overtimeHours}</h2></div>
        <div class="col-6 p-2 border-end"><p class="fs-13 mb-2"><i class="ti ti-square-filled text-danger fs-12 me-2"></i>Break <span>(${employeeStatus.breakPercent}%)</span></p><h2>${employeeStatus.breakHours}</h2></div>
        <div class="col-6 p-2 text-end"><p class="fs-13 mb-2"><i class="ti ti-square-filled text-pink fs-12 me-2"></i>Working <span>(${employeeStatus.workingPercent}%)</span></p><h2>${employeeStatus.workingHours}</h2></div>
      </div></div>
    </div>
  </div></div>
  <div class="col-xxl-6 d-flex"><div class="card flex-fill">
    <div class="card-header"><h5 class="mb-0">Attendance Overview <small class="text-muted">(today)</small></h5></div>
    <div class="card-body">
      <div class="position-relative mb-4"><canvas id="attendance" height="200"></canvas>
        <div class="position-absolute text-center attendance-canvas"><p class="fs-13 mb-1">Total Attendance</p><h3>${attendance.total}</h3></div></div>
      <div class="d-flex justify-content-between"><p class="fs-13 mb-2"><i class="ti ti-circle-filled text-success me-1"></i>Present</p><p class="fs-13 fw-medium mb-2">${attendance.presentPercent}%</p></div>
      <div class="d-flex justify-content-between"><p class="fs-13 mb-2"><i class="ti ti-circle-filled text-secondary me-1"></i>Half Day</p><p class="fs-13 fw-medium mb-2">${attendance.halfDayPercent}%</p></div>
      <div class="d-flex justify-content-between"><p class="fs-13 mb-2"><i class="ti ti-circle-filled text-danger me-1"></i>Absent</p><p class="fs-13 fw-medium mb-2">${attendance.absentPercent}%</p></div>
    </div>
  </div></div>
</div>

<div class="row">
  <div class="col-xxl-4 col-xl-6 d-flex"><div class="card flex-fill">
    <div class="card-header"><h5 class="mb-0">Employees</h5></div>
    <div class="card-body p-0"><div class="table-responsive"><table class="table table-nowrap mb-0">
      <thead><tr><th>Name</th><th>Department</th></tr></thead>
      <tbody><c:forEach var="e" items="${employees}"><tr>
        <td><div class="d-flex align-items-center"><img src="${ctx}/<c:out value='${e.profilePicture}'/>" class="rounded-circle" width="40" height="40" alt="" onerror="this.onerror=null;this.src='${ctx}/assets/img/profiles/avatar-12.jpg'"><strong class="ms-2"><c:out value="${e.fullName}"/></strong></div></td>
        <td><c:out value="${e.departmentName}"/></td></tr></c:forEach>
      <c:if test="${empty employees}"><tr><td colspan="2">No employees found.</td></tr></c:if></tbody>
    </table></div></div>
  </div></div>
  <div class="col-xxl-4 col-xl-6 d-flex"><div class="card flex-fill">
    <div class="card-header"><h5 class="mb-0">Tasks Statistics</h5></div>
    <div class="card-body">
      <div class="position-relative mb-4"><canvas id="mySemiDonutChart" height="190"></canvas>
        <div class="position-absolute text-center attendance-canvas"><p class="fs-13 mb-1">Total Tasks</p><h3>${taskStats.completed} / ${taskStats.totalTasks}</h3></div></div>
      <span id="taskData" class="d-none" data-completed="${taskStats.completed}" data-onhold="${taskStats.onHold}" data-inprogress="${taskStats.inProgress}" data-pending="${taskStats.pending}"></span>
      <div class="d-flex justify-content-between"><p class="fs-13 mb-2"><i class="ti ti-circle-filled text-warning me-1"></i>Completed</p><p class="fs-13 fw-medium mb-2">${taskStats.completedPercent}%</p></div>
      <div class="d-flex justify-content-between"><p class="fs-13 mb-2"><i class="ti ti-circle-filled text-info me-1"></i>Onhold</p><p class="fs-13 fw-medium mb-2">${taskStats.onHoldPercent}%</p></div>
      <div class="d-flex justify-content-between"><p class="fs-13 mb-2"><i class="ti ti-circle-filled text-danger me-1"></i>Inprogress</p><p class="fs-13 fw-medium mb-2">${taskStats.inProgressPercent}%</p></div>
      <div class="d-flex justify-content-between"><p class="fs-13 mb-2"><i class="ti ti-circle-filled text-success me-1"></i>Pending</p><p class="fs-13 fw-medium mb-2">${taskStats.pendingPercent}%</p></div>
    </div>
  </div></div>
  <div class="col-xxl-4 d-flex"><div class="card flex-fill">
    <div class="card-header"><h5 class="mb-0">Birthdays</h5></div>
    <div class="card-body">
    <h6 class="mb-2">Today</h6><div class="bg-light p-2 border border-dashed rounded mb-3">
      <c:forEach var="b" items="${birthdaysToday}"><div class="d-flex align-items-center mb-2">
        <span class="avatar me-2"><img src="${ctx}/<c:out value='${b.profilePicture}'/>" class="rounded-circle" width="36" height="36" alt="" onerror="this.onerror=null;this.src='${ctx}/assets/img/profiles/avatar-12.jpg'"></span>
        <div><h6 class="mb-0"><c:out value="${b.fullName}"/></h6><p class="fs-13 mb-0"><c:out value="${b.designation}"/></p></div></div></c:forEach>
      <c:if test="${empty birthdaysToday}"><p class="fs-13 mb-0">No birthdays today.</p></c:if>
    </div>
    <h6 class="mb-2">Tomorrow</h6><div class="bg-light p-2 border border-dashed rounded mb-3">
      <c:forEach var="b" items="${birthdaysTomorrow}"><div class="d-flex align-items-center mb-2">
        <span class="avatar me-2"><img src="${ctx}/<c:out value='${b.profilePicture}'/>" class="rounded-circle" width="36" height="36" alt="" onerror="this.onerror=null;this.src='${ctx}/assets/img/profiles/avatar-12.jpg'"></span>
        <div><h6 class="mb-0"><c:out value="${b.fullName}"/></h6><p class="fs-13 mb-0"><c:out value="${b.designation}"/></p></div></div></c:forEach>
      <c:if test="${empty birthdaysTomorrow}"><p class="fs-13 mb-0">No birthdays tomorrow.</p></c:if>
    </div>
    </div>
  </div></div>
</div>

<div class="card">
  <div class="card-header"><h5 class="mb-0">Projects</h5></div>
  <div class="card-body p-0"><div class="table-responsive"><table class="table table-nowrap mb-0">
    <thead><tr><th>ID</th><th>Name</th><th>Team</th><th>Deadline</th><th>Priority</th></tr></thead>
    <tbody><c:forEach var="p" items="${projects}"><tr>
      <td>${p.projectId}</td><td><c:out value="${p.projectName}"/></td>
      <td><div class="avatar-list-stacked avatar-group-sm">
        <c:forEach var="m" items="${p.visibleMembers}"><span class="avatar border-0"><img src="${ctx}/<c:out value='${m}'/>" class="rounded-circle" width="32" height="32" alt="" onerror="this.onerror=null;this.src='${ctx}/assets/img/profiles/avatar-12.jpg'"></span></c:forEach>
        <c:if test="${p.extraMembers gt 0}"><span class="avatar bg-primary rounded-circle border-0 fs-10">+${p.extraMembers}</span></c:if>
      </div></td>
      <td>${p.endDate}</td>
      <td><span class="badge ${p.priority eq 'High' ? 'badge-danger-transparent' : (p.priority eq 'Medium' ? 'badge-warning-transparent' : 'badge-success-transparent')}"><i class="ti ti-point-filled me-1"></i><c:out value="${p.priority}"/></span></td>
    </tr></c:forEach>
    <c:if test="${empty projects}"><tr><td colspan="5">No active projects.</td></tr></c:if></tbody>
  </table></div></div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function () {
  if (!window.Chart) return;
  var dept = Array.from(document.querySelectorAll('.dept-data')).map(function (e) { return e.dataset; });
  if (dept.length) new Chart(document.getElementById('empDeptChart'), {
    type: 'bar',
    data: { labels: dept.map(function (d) { return d.name; }),
            datasets: [{ label: 'Employees', data: dept.map(function (d) { return +d.count; }), backgroundColor: '#FF6F28' }] },
    options: { plugins: { legend: { display: false } }, scales: { y: { beginAtZero: true, ticks: { precision: 0 } } } }
  });
  new Chart(document.getElementById('attendance'), {
    type: 'doughnut',
    data: { labels: ['Present', 'Half Day', 'Absent'],
            datasets: [{ data: [${attendance.present}, ${attendance.halfDay}, ${attendance.absent}], backgroundColor: ['#03C95A', '#E70D0D', '#FFC107'] }] },
    options: { cutout: '70%', plugins: { legend: { display: false } } }
  });
  var t = document.getElementById('taskData').dataset;
  new Chart(document.getElementById('mySemiDonutChart'), {
    type: 'doughnut',
    data: { labels: ['Completed', 'Onhold', 'Inprogress', 'Pending'],
            datasets: [{ data: [+t.completed, +t.onhold, +t.inprogress, +t.pending], backgroundColor: ['#FFC107', '#1B84FF', '#E70D0D', '#03C95A'] }] },
    options: { rotation: -90, circumference: 180, cutout: '75%', plugins: { legend: { display: false } } }
  });
});
</script>
</layout:layout>
