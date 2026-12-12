<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="ui" tagdir="/WEB-INF/tags" %>


<c:if test="${empty stats}">
    <c:redirect url="ReportServlet?type=project"/>
</c:if>

<ui:layout>
    <!-- Breadcrumb -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto mb-2">
            <h2 class="mb-1">Project Report</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="${pageContext.request.contextPath}/ProjectServlet?action=list"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">HR</li>
                    <li class="breadcrumb-item active" aria-current="page">Project Report</li>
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
        <!-- Left 2x2 Summary Cards with Progress Bars (Exact Image Layout) -->
        <div class="col-xl-6 d-flex">
            <div class="row flex-fill">
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <p class="fs-13 fw-normal mb-1">Total Projects</p>
                                    <h5 class="mb-0">${stats.totalProjects}</h5>
                                </div>
                            </div>
                            <div class="progress progress-xs mt-3">
                                <div class="progress-bar bg-danger" role="progressbar" style="width: 80%;"></div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <p class="fs-13 fw-normal mb-1">Completed Projects</p>
                                    <h5 class="mb-0">${stats.completedProjects}</h5>
                                </div>
                            </div>
                            <div class="progress progress-xs mt-3">
                                <div class="progress-bar bg-success" role="progressbar" style="width: 65%;"></div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <p class="fs-13 fw-normal mb-1">Overdue Projects</p>
                                    <h5 class="mb-0">${stats.activeProjects}</h5>
                                </div>
                            </div>
                            <div class="progress progress-xs mt-3">
                                <div class="progress-bar bg-info" role="progressbar" style="width: 50%;"></div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <p class="fs-13 fw-normal mb-1">Onhold Projects</p>
                                    <h5 class="mb-0">${stats.onHoldProjects}</h5>
                                </div>
                            </div>
                            <div class="progress progress-xs mt-3">
                                <div class="progress-bar bg-purple" role="progressbar" style="width: 35%;"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Exact SmartHR Template Graph Card (id="project-report" verified from chart-data.js) -->
        <div class="col-xl-6 d-flex">
            <div class="card flex-fill">
                <div class="card-header border-0 pb-0">
                    <div class="d-flex flex-wrap justify-content-between align-items-center row-gap-2">
                        <div class="d-flex align-items-center">
                            <span class="me-2"><i class="ti ti-chart-pie text-danger"></i></span>
                            <h5>Projects By Tasks</h5>
                        </div>
                        <span class="fs-13 fw-medium text-dark">Project Data</span>
                    </div>
                </div>
                <div class="card-body pt-0">
                    <div class="row align-items-center">
                        <div class="col-sm-6">
                            <div id="project-report"></div>
                        </div>
                        <div class="col-sm-6">
                            <div class="row">
                                <div class="col-6">
                                    <div class="mb-3">
                                        <span class="fs-13 d-flex align-items-center mb-1"><i class="ti ti-square-filled text-info fs-12 me-2"></i>Active Project</span>
                                        <h5>${stats.activeProjects}</h5>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="mb-3">
                                        <span class="fs-13 d-flex align-items-center mb-1"><i class="ti ti-square-filled text-purple fs-12 me-2"></i>Inactive Project</span>
                                        <h5>${stats.onHoldProjects}</h5>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div>
                                        <span class="fs-13 d-flex align-items-center mb-1"><i class="ti ti-square-filled text-warning fs-12 me-2"></i>InProgress Task</span>
                                        <h5>${stats.totalProjects}</h5>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div>
                                        <span class="fs-13 d-flex align-items-center mb-1"><i class="ti ti-square-filled text-success fs-12 me-2"></i>Completed Task</span>
                                        <h5>${stats.completedProjects}</h5>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
               <!-- Project List Table Card (Exact 7 Columns from Image) -->
    <div class="card">
        <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">
            <h5>Project List</h5>
            <div class="d-flex my-xl-auto right-content align-items-center flex-wrap row-gap-3">
                <div class="dropdown me-3">
                    <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                        Select Priority
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end p-3">
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(5).search('').draw();">All</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(5).search('Low').draw();">Low</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(5).search('Medium').draw();">Medium</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(5).search('High').draw();">High</a></li>
                    </ul>
                </div>
                <div class="dropdown me-3">
                    <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                        Select Status
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end p-3">
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(6).search('').draw();">All</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(6).search('_ACT_').draw();">Active</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(6).search('_INACT_').draw();">Inactive</a></li>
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
                            <th>Project ID</th>
                            <th>Project Name</th>
                            <th>Leader</th>
                            <th>Members</th>
                            <th>Deadline</th>
                            <th>Priority</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${projectList}">
                            <tr>
                                <td>${p.projectId}</td>
                                <td>
                                    <h6 class="fw-medium"><a href="javascript:void(0);">${p.projectName}</a></h6>
                                </td>
                                <td>${not empty p.managerName ? p.managerName : p.clientName}</td>
                                <td>
                                    <div class="avatar-list-stacked avatar-group-sm">
                                        <span class="avatar avatar-rounded">
                                            <img class="border border-white" src="${pageContext.request.contextPath}/assets/img/users/user-09.jpg" alt="img">
                                        </span>
                                        <span class="avatar avatar-rounded">
                                            <img class="border border-white" src="${pageContext.request.contextPath}/assets/img/users/user-47.jpg" alt="img">
                                        </span>
                                        <span class="avatar avatar-rounded">
                                            <img class="border border-white" src="${pageContext.request.contextPath}/assets/img/users/user-44.jpg" alt="img">
                                        </span>
                                    </div>
                                </td>
                                <td><fmt:formatDate value="${p.endDate}" pattern="dd-MM-yyyy"/></td>
                                <td>
                                    <span class="badge badge-xs ${p.priority == 'High' ? 'badge-soft-danger' : (p.priority == 'Medium' ? 'badge-soft-warning' : 'badge-soft-success')}">
                                        <i class="ti ti-point-filled me-1"></i>${p.priority}
                                    </span>
                                </td>
                                <td>
                                    <span class="d-none">${p.status == 'Active' ? '_ACT_' : '_INACT_'}</span>
                                    <span class="badge ${p.status == 'Active' ? 'badge-success' : 'badge-danger'} d-inline-flex align-items-center badge-xs">
                                        <i class="ti ti-point-filled me-1"></i>${p.status}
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

        