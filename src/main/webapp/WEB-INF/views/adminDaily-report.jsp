<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="ui" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:if test="${empty stats}">
    <c:redirect url="ReportServlet?type=daily"/>
</c:if>

<ui:layout>
    <!-- Breadcrumb -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto mb-2">
            <h2 class="mb-1">Daily Report</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="${pageContext.request.contextPath}/ProjectServlet?action=list"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">HR</li>
                    <li class="breadcrumb-item active" aria-current="page">Daily Report</li>
                </ol>
            </nav>
        </div>
        <div class="d-flex my-xl-auto right-content align-items-center flex-wrap">
            <div class="mb-2">
                <div class="dropdown">
                    <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                        <i class="ti ti-file-export me-1"></i>Export
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end p-3">
                        <li>
                            <a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="window.print()">
                                <i class="ti ti-file-type-pdf me-1"></i>Export as PDF
                            </a>
                        </li>
                        <li>
                            <a href="javascript:void(0);" class="dropdown-item rounded-1">
                                <i class="ti ti-file-type-xls me-1"></i>Export as Excel
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
    <!-- /Breadcrumb -->

    <div class="row">
        <!-- Left 2x2 Summary Cards (Exact Image Layout) -->
        <div class="col-xl-6 d-flex">
            <div class="row flex-fill">
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <p class="fs-13 fw-normal mb-1">Total Present</p>
                                    <h5 class="mb-0">${stats.presentCount}</h5>
                                </div>
                                <span class="avatar avatar-lg bg-warning-transparent rounded-circle">
                                    <i class="ti ti-user-check fs-20 text-warning"></i>
                                </span>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <p class="fs-13 fw-normal mb-1">Completed Tasks</p>
                                    <h5 class="mb-0">${not empty taskStats ? taskStats.completedTasks : 0}</h5>
                                </div>
                                <span class="avatar avatar-lg bg-success-transparent rounded-circle">
                                    <i class="ti ti-list-check fs-20 text-success"></i>
                                </span>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <p class="fs-13 fw-normal mb-1">Total Absent</p>
                                    <h5 class="mb-0">${stats.absentCount}</h5>
                                </div>
                                <span class="avatar avatar-lg bg-danger-transparent rounded-circle">
                                    <i class="ti ti-user-x fs-20 text-danger"></i>
                                </span>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <p class="fs-13 fw-normal mb-1">Pending Tasks</p>
                                    <h5 class="mb-0">${not empty taskStats ? taskStats.pendingTasks : 0}</h5>
                                </div>
                                <span class="avatar avatar-lg bg-info-transparent rounded-circle">
                                    <i class="ti ti-clock-hour-4 fs-20 text-info"></i>
                                </span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Exact SmartHR Template Graph Card (id="daily-report" verified from chart-data.js) -->
        <div class="col-xl-6 d-flex">
            <div class="card flex-fill">
                <div class="card-header border-0 pb-0">
                    <div class="d-flex flex-wrap justify-content-between align-items-center row-gap-2">
                        <div class="d-flex align-items-center">
                            <span class="me-2"><i class="ti ti-chart-line text-danger"></i></span>
                            <h5>Daily Attendance</h5>
                        </div>
                        <div class="d-flex align-items-center">
                            <p class="d-inline-flex align-items-center me-3 mb-0">
                                <i class="ti ti-square-filled fs-12 text-success me-2"></i>
                                Present
                            </p>
                            <p class="d-inline-flex align-items-center mb-0 me-3">
                                <i class="ti ti-square-filled fs-12 text-danger me-2"></i>
                                Absent
                            </p>
                        </div>
                    </div>
                </div>
                <div class="card-body py-0">
                    <div id="daily-report"></div>
                </div>
            </div>
        </div>
    </div>
            <!-- Daily Attendance List Table Card (Exact 4 Columns from Image) -->
    <div class="card">
        <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">
            <h5>Daily Attendance List</h5>
            <div class="d-flex my-xl-auto right-content align-items-center flex-wrap row-gap-3">
                <div class="dropdown me-3">
                    <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                        Select Status
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end p-3">
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('').draw();">All</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('Present').draw();">Present</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('Absent').draw();">Absent</a></li>
                    </ul>
                </div>
                <div class="dropdown">
                    <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                        Sort By : Last 7 Days
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end p-3">
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().order([1, 'desc']).draw();">Recently Added</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().order([0, 'asc']).draw();">Ascending</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().order([0, 'desc']).draw();">Descending</a></li>
                    </ul>
                </div>
            </div>
        </div>
        <div class="card-body p-0">
            <div class="custom-datatable-filter table-responsive">
                <table class="table datatable">
                    <thead class="thead-light">
                        <tr>
                            <th>Name</th>
                            <th>Date</th>
                            <th>Department</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="d" items="${reportList}">
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <a href="javascript:void(0);" class="avatar avatar-md">
                                            <img src="${pageContext.request.contextPath}/assets/img/users/user-32.jpg" class="img-fluid rounded-circle" alt="img">
                                        </a>
                                        <div class="ms-2">
                                            <p class="text-dark mb-0"><a href="javascript:void(0);">${d.employeeName}</a></p>
                                        </div>
                                    </div>
                                </td>
                                <td><fmt:formatDate value="${d.date}" pattern="dd MMM yyyy"/></td>
                                <td>${d.departmentName}</td>
                                <td>
                                    <span class="badge ${d.status == 'Present' ? 'badge-success' : 'badge-danger'} d-inline-flex align-items-center badge-xs">
                                        <i class="ti ti-point-filled me-1"></i>${d.status}
                                    </span>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</ui:layout>
        