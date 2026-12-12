<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="ui" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:if test="${empty stats}">
    <c:redirect url="ReportServlet?type=employee"/>
</c:if>

<ui:layout>
    <!-- Breadcrumb -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto mb-2">
            <h2 class="mb-1">Employee Report</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="${pageContext.request.contextPath}/ProjectServlet?action=list"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">HR</li>
                    <li class="breadcrumb-item active" aria-current="page">Employee Report</li>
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
        <!-- Total Employee Summary Cards -->
        <div class="col-xl-6 d-flex">
            <div class="row flex-fill">
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="overflow-hidden d-flex mb-2 align-items-center">
                                <span class="me-2"><img src="${pageContext.request.contextPath}/assets/img/reports-img/employee-report-icon.svg" alt="Img" class="img-fluid"></span>
                                <div>
                                    <p class="fs-14 fw-normal mb-1 text-truncate">Total Employee</p>
                                    <h5>${stats.totalEmployees}</h5>
                                </div>
                            </div>
                            <div>
                                <p class="fs-12 fw-normal d-flex align-items-center text-truncate">
                                    <span class="text-success fs-12 d-flex align-items-center me-1"><i class="ti ti-arrow-wave-right-up me-1"></i>+20.01%</span> from last week
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="overflow-hidden d-flex mb-2 align-items-center">
                                <span class="me-2"><img src="${pageContext.request.contextPath}/assets/img/reports-img/employee-report-success.svg" alt="Img" class="img-fluid"></span>
                                <div>
                                    <p class="fs-14 fw-normal mb-1 text-truncate">Active Employee</p>
                                    <h5>${stats.activeEmployees}</h5>
                                </div>
                            </div>
                            <div>
                                <p class="fs-12 fw-normal d-flex align-items-center text-truncate">
                                    <span class="text-success fs-12 d-flex align-items-center me-1"><i class="ti ti-arrow-wave-right-up me-1"></i>+20.01%</span> from last week
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="overflow-hidden d-flex mb-2 align-items-center">
                                <span class="me-2"><img src="${pageContext.request.contextPath}/assets/img/reports-img/employee-report-info.svg" alt="Img" class="img-fluid"></span>
                                <div>
                                    <p class="fs-14 fw-normal mb-1 text-truncate">Total Records</p>
                                    <h5>${reportList.size()}</h5>
                                </div>
                            </div>
                            <div>
                                <p class="fs-12 fw-normal d-flex align-items-center text-truncate">
                                    <span class="text-success fs-12 d-flex align-items-center me-1"><i class="ti ti-arrow-wave-right-up me-1"></i>+20.01%</span> from last week
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="overflow-hidden d-flex mb-2 align-items-center">
                                <span class="me-2"><img src="${pageContext.request.contextPath}/assets/img/reports-img/employee-report-danger.svg" alt="Img" class="img-fluid"></span>
                                <div>
                                    <p class="fs-14 fw-normal mb-1 text-truncate">Inactive Employee</p>
                                    <h5>${stats.inactiveEmployees}</h5>
                                </div>
                            </div>
                            <div>
                                <p class="fs-12 fw-normal d-flex align-items-center text-truncate">
                                    <span class="text-success fs-12 d-flex align-items-center me-1"><i class="ti ti-arrow-wave-right-up me-1"></i>+20.01%</span> from last week
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Exact SmartHR Template Graph Card (id="employee-reports" verified from chart-data.js) -->
        <div class="col-xl-6 d-flex">
            <div class="card flex-fill">
                <div class="card-header border-0 pb-0">
                    <div class="d-flex flex-wrap justify-content-between align-items-center row-gap-2">
                        <div class="d-flex align-items-center">
                            <span class="me-2"><i class="ti ti-chart-bar text-danger"></i></span>
                            <h5>Employee</h5>
                        </div>
                        <div class="d-flex align-items-center">
                            <p class="d-inline-flex align-items-center me-3 mb-0">
                                <i class="ti ti-square-filled fs-12 text-success me-2"></i>
                                Active Employees
                            </p>
                            <p class="d-inline-flex align-items-center mb-0 me-3">
                                <i class="ti ti-square-filled fs-12 text-gray-1 me-2"></i>
                                Inactive Employees
                            </p>
                        </div>
                        <div class="dropdown">
                            <a href="javascript:void(0);" class="dropdown-toggle btn btn-sm fs-12 btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                                This Year
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end p-2">
                                <li><a href="javascript:void(0);" class="dropdown-item rounded-1">2026</a></li>
                                <li><a href="javascript:void(0);" class="dropdown-item rounded-1">2025</a></li>
                                <li><a href="javascript:void(0);" class="dropdown-item rounded-1">2024</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
                <div class="card-body py-0">
                    <div id="employee-reports"></div>
                </div>
            </div>
        </div>
    </div>
            <!-- Employees List Table Card (Exact 7 Columns from Image) -->
    <div class="card">
        <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">
            <h5>Employees List</h5>
            <div class="d-flex my-xl-auto right-content align-items-center flex-wrap row-gap-3">
                <div class="dropdown me-3">
                    <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                        Select Status
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end p-3">
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(6).search('').draw();">All</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(6).search('^Active$', true, false).draw();">Active</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(6).search('^Inactive$', true, false).draw();">Inactive</a></li>
                    </ul>
                </div>
                <div class="dropdown">
                    <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                        Sort By : Recently Added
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
                            <th>UserId</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Department</th>
                            <th>PhoneNumber</th>
                            <th>Date of Joining</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="e" items="${reportList}">
                            <tr>
                                <td>${e.id}</td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <a href="javascript:void(0);" class="avatar avatar-md">
                                            <img src="${pageContext.request.contextPath}/assets/img/users/user-32.jpg" class="img-fluid rounded-circle" alt="img">
                                        </a>
                                        <div class="ms-2">
                                            <p class="text-dark mb-0"><a href="javascript:void(0);">${e.employeeName}</a></p>
                                            <span class="fs-12">${e.designationName}</span>
                                        </div>
                                    </div>
                                </td>
                                <td>${e.email}</td>
                                <td>${e.departmentName}</td>
                                <td>${e.phone}</td>
                                <td><fmt:formatDate value="${e.date}" pattern="dd-MM-yyyy HH:mm:ss"/></td>
                                <td>
                                    <span class="badge ${e.status == 'Active' ? 'badge-success' : 'badge-danger'} d-inline-flex align-items-center badge-xs">
                                        <i class="ti ti-point-filled me-1"></i>${e.status}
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
        