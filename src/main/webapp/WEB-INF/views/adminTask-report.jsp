<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="ui" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>



<ui:layout>
    <!-- Breadcrumb -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto mb-2">
            <h2 class="mb-1">Task Report</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="${pageContext.request.contextPath}/ProjectServlet?action=list"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">HR</li>
                    <li class="breadcrumb-item active" aria-current="page">Task Report</li>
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
                                    <p class="fs-13 fw-normal mb-1">Total Tasks</p>
                                    <h5 class="mb-0">${stats.totalTasks}</h5>
                                </div>
                                <span class="avatar avatar-lg bg-warning-transparent rounded-circle">
                                    <i class="ti ti-list-check fs-20 text-warning"></i>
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
                                    <h5 class="mb-0">${stats.completedTasks}</h5>
                                </div>
                                <span class="avatar avatar-lg bg-success-transparent rounded-circle">
                                    <i class="ti ti-circle-check fs-20 text-success"></i>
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
                                    <p class="fs-13 fw-normal mb-1">Onhold Tasks</p>
                                    <h5 class="mb-0">${stats.onHoldTasks}</h5>
                                </div>
                                <span class="avatar avatar-lg bg-danger-transparent rounded-circle">
                                    <i class="ti ti-player-pause fs-20 text-danger"></i>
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
                                    <p class="fs-13 fw-normal mb-1">Pending / Inprogress</p>
                                    <h5 class="mb-0">${stats.pendingTasks + stats.inProgressTasks}</h5>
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
        <!-- Exact SmartHR Template Graph Card (id="task-reports" verified from chart-data.js) -->
        <div class="col-xl-6 d-flex">
            <div class="card flex-fill">
                <div class="card-header border-0 pb-0">
                    <div class="d-flex flex-wrap justify-content-between align-items-center row-gap-2">
                        <div class="d-flex align-items-center">
                            <span class="me-2"><i class="ti ti-chart-pie text-danger"></i></span>
                            <h5>Tasks</h5>
                        </div>
                        <span class="fs-13 fw-medium text-dark">Task Data</span>
                    </div>
                </div>
                <div class="card-body pt-0">
                    <div class="row align-items-center">
                        <div class="col-sm-6">
                            <div id="task-reports"></div>
                        </div>
                        <div class="col-sm-6">
                            <div class="row">
                                <div class="col-6">
                                    <div class="mb-3">
                                        <span class="fs-13 d-flex align-items-center mb-1"><i class="ti ti-square-filled text-success fs-12 me-2"></i>Completed</span>
                                        <h5>${stats.completedTasks}</h5>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="mb-3">
                                        <span class="fs-13 d-flex align-items-center mb-1"><i class="ti ti-square-filled text-info fs-12 me-2"></i>Pending</span>
                                        <h5>${stats.pendingTasks}</h5>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div>
                                        <span class="fs-13 d-flex align-items-center mb-1"><i class="ti ti-square-filled text-warning fs-12 me-2"></i>Inprogress</span>
                                        <h5>${stats.inProgressTasks}</h5>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div>
                                        <span class="fs-13 d-flex align-items-center mb-1"><i class="ti ti-square-filled text-purple fs-12 me-2"></i>On Hold</span>
                                        <h5>${stats.onHoldTasks}</h5>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
            <!-- Tasks List Table Card (Exact 6 Columns from Image) -->
    <div class="card">
        <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">
            <h5>Tasks List</h5>
            <div class="d-flex my-xl-auto right-content align-items-center flex-wrap row-gap-3">
                <div class="dropdown me-3">
                    <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                        Select Priority
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end p-3">
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(4).search('').draw();">All</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(4).search('Low').draw();">Low</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(4).search('Medium').draw();">Medium</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(4).search('High').draw();">High</a></li>
                    </ul>
                </div>
                <div class="dropdown me-3">
                    <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                        Select Status
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end p-3">
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(5).search('').draw();">All</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(5).search('Pending').draw();">Pending</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(5).search('Inprogress').draw();">Inprogress</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(5).search('Onhold').draw();">Onhold</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(5).search('Completed').draw();">Completed</a></li>
                    </ul>
                </div>
                <div class="dropdown">
                    <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                        Sort By : Last 7 Days
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end p-3">
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().order([0, 'desc']).draw();">Recently Added</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().order([1, 'asc']).draw();">Ascending</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().order([1, 'desc']).draw();">Descending</a></li>
                    </ul>
                </div>
            </div>
        </div>
        <div class="card-body p-0">
            <div class="custom-datatable-filter table-responsive">
                <table class="table datatable">
                    <thead class="thead-light">
                        <tr>
                            <th>Task ID</th>
                            <th>Task Name</th>
                            <th>Project Name</th>
                            <th>Due Date</th>
                            <th>Priority</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="t" items="${taskList}">
                            <tr>
                                <td>${t.taskId}</td>
                                <td>
                                    <h6 class="fw-medium"><a href="javascript:void(0);">${t.title}</a></h6>
                                </td>
                                <td>${t.projectName}</td>
                                <td><fmt:formatDate value="${t.deadline}" pattern="yyyy-MM-dd"/></td>
                                <td>
                                    <span class="badge badge-xs ${t.priority == 'High' ? 'badge-soft-danger' : (t.priority == 'Medium' ? 'badge-soft-warning' : 'badge-soft-success')}">
                                        <i class="ti ti-point-filled me-1"></i>${t.priority}
                                    </span>
                                </td>
                                <td>
                                    <span class="badge ${t.status == 'Completed' ? 'badge-success' : (t.status == 'Inprogress' ? 'badge-warning' : (t.status == 'Onhold' ? 'badge-danger' : 'badge-info'))} d-inline-flex align-items-center badge-xs">
                                        <i class="ti ti-point-filled me-1"></i>${t.status}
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
        