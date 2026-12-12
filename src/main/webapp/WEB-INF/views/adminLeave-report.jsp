<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="ui" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:if test="${empty stats}">
    <c:redirect url="ReportServlet?type=leave"/>
</c:if>

<ui:layout>
    <!-- Breadcrumb -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto mb-2">
            <h2 class="mb-1">Leave Report</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="${pageContext.request.contextPath}/ProjectServlet?action=list"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">HR</li>
                    <li class="breadcrumb-item active" aria-current="page">Leave Report</li>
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
        <!-- Left 2x2 Leave Summary Cards (Exact Image Layout) -->
        <div class="col-xl-6 d-flex">
            <div class="row flex-fill">
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <p class="fs-14 fw-normal mb-1">Total Leaves</p>
                                    <h5>${stats.totalLeaves}</h5>
                                </div>
                                <a href="javascript:void(0);" class="avatar avatar-md avatar-rounded bg-success-transparent border border-success">
                                    <i class="ti ti-user-check text-success fs-18"></i>
                                </a>
                            </div>
                            <div class="d-flex align-items-center justify-content-between border-top mt-2 pt-2">
                                <p class="fs-12 fw-normal mb-0">Last Month</p>
                                <span class="badge badge-soft-success fs-12 fw-normal">+17.02%</span>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <p class="fs-14 fw-normal mb-1">Approved Leaves</p>
                                    <h5>${stats.approvedLeaves}</h5>
                                </div>
                                <a href="javascript:void(0);" class="avatar avatar-md avatar-rounded bg-warning-transparent border border-warning">
                                    <i class="ti ti-user-edit text-warning fs-18"></i>
                                </a>
                            </div>
                            <div class="d-flex align-items-center justify-content-between border-top mt-2 pt-2">
                                <p class="fs-12 fw-normal mb-0">Last Month</p>
                                <span class="badge badge-soft-success fs-12 fw-normal">+17.02%</span>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <p class="fs-14 fw-normal mb-1">Pending Requests</p>
                                    <h5>${stats.pendingLeaves}</h5>
                                </div>
                                <a href="javascript:void(0);" class="avatar avatar-md avatar-rounded bg-skyblue-transparent border border-skyblue">
                                    <i class="ti ti-user-exclamation text-skyblue fs-18"></i>
                                </a>
                            </div>
                            <div class="d-flex align-items-center justify-content-between border-top mt-2 pt-2">
                                <p class="fs-12 fw-normal mb-0">Last Month</p>
                                <span class="badge badge-soft-success fs-12 fw-normal">+17.02%</span>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between">
                                <div>
                                    <p class="fs-14 fw-normal mb-1">Rejected Leaves</p>
                                    <h5>${stats.rejectedLeaves}</h5>
                                </div>
                                <a href="javascript:void(0);" class="avatar avatar-md avatar-rounded bg-danger-transparent border border-danger">
                                    <i class="ti ti-user-x text-danger fs-18"></i>
                                </a>
                            </div>
                            <div class="d-flex align-items-center justify-content-between border-top mt-2 pt-2">
                                <p class="fs-12 fw-normal mb-0">Last Month</p>
                                <span class="badge badge-soft-success fs-12 fw-normal">+17.02%</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Exact SmartHR Template Graph Card (id="leave-report" verified from chart-data.js) -->
        <div class="col-xl-6 d-flex">
            <div class="card flex-fill">
                <div class="card-header border-0 pb-0">
                    <div class="d-flex flex-wrap justify-content-between align-items-center row-gap-2">
                        <div class="d-flex align-items-center">
                            <span class="me-2"><i class="ti ti-chart-bar text-danger"></i></span>
                            <h5>Leaves</h5>
                        </div>
                        <div class="d-flex align-items-center">
                            <p class="d-inline-flex align-items-center me-2 mb-0">
                                <i class="ti ti-square-filled fs-12 text-success me-2"></i>
                                Annual
                            </p>
                            <p class="d-inline-flex align-items-center mb-0 me-2">
                                <i class="ti ti-square-filled fs-12 text-warning me-2"></i>
                                Casual
                            </p>
                            <p class="d-inline-flex align-items-center mb-0 me-2">
                                <i class="ti ti-square-filled fs-12 text-dark me-2"></i>
                                Medical
                            </p>
                            <p class="d-inline-flex align-items-center mb-0 me-2">
                                <i class="ti ti-square-filled fs-12 text-primary me-2"></i>
                                Others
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
                    <div id="leave-report"></div>
                </div>
            </div>
        </div>
    </div>

    <!-- 3 Filter Row (Select Date Filter + Select Status Filter + Sort By — Exact Image Layout) -->
    <div class="card mb-3">
        <div class="card-body">
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label fs-13">Select Date Filter:</label>
                    <select class="form-select form-select-sm" onchange="$('.datatable').DataTable().column(3).search(this.value).draw();">
                        <option value="">-- Select Date Filter --</option>
                        <option value="2026">This Year (2026)</option>
                        <option value="2025">Last Year (2025)</option>
                    </select>
                </div>
                <div class="col-md-4">
                    <label class="form-label fs-13">Select Status Filter:</label>
                    <select class="form-select form-select-sm" onchange="var v=this.value; $('.datatable').DataTable().column(8).search(v ? '^'+v+'$' : '', true, false).draw();">
                        <option value="">-- Select Status --</option>
                        <option value="Approved">Approved</option>
                        <option value="Pending">Pending</option>
                        <option value="Rejected">Rejected</option>
                    </select>
                </div>
                <div class="col-md-4">
                    <label class="form-label fs-13">Sort By:</label>
                    <select class="form-select form-select-sm" onchange="if(this.value=='asc'){$('.datatable').DataTable().order([1,'asc']).draw();}else if(this.value=='desc'){$('.datatable').DataTable().order([1,'desc']).draw();}else{$('.datatable').DataTable().order([0,'desc']).draw();}">
                        <option value="recent">-- Select --</option>
                        <option value="asc">UserName (A - Z)</option>
                        <option value="desc">UserName (Z - A)</option>
                        <option value="recent">Recently Added</option>
                    </select>
                </div>
            </div>
        </div>
    </div>

    <!-- Leave Report Table Card (All 10 Columns from Image) -->
    <div class="card">
        <div class="card-body p-0">
            <div class="custom-datatable-filter table-responsive">
                <table class="table datatable">
                    <thead class="thead-light">
                        <tr>
                            <th>ID</th>
                            <th>UserName</th>
                            <th>Leave Type</th>
                            <th>Start Date</th>
                            <th>End Date</th>
                            <th>Days</th>
                            <th>Reason</th>
                            <th>Approved By</th>
                            <th>Status</th>
                            <th>StatusHistory</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="l" items="${reportList}">
                            <fmt:formatDate value="${l.startDate}" pattern="dd/MM/yyyy" var="lDateDisp"/>
                            <tr>
                                <td>${l.id}</td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <a href="javascript:void(0);" class="avatar avatar-md">
                                            <img src="${pageContext.request.contextPath}/assets/img/users/user-32.jpg" class="img-fluid rounded-circle" alt="img">
                                        </a>
                                        <div class="ms-2">
                                            <p class="text-dark mb-0"><a href="javascript:void(0);">${l.employeeName}</a></p>
                                        </div>
                                    </div>
                                </td>
                                <td>${l.leaveType}</td>
                                <td><fmt:formatDate value="${l.startDate}" pattern="yyyy-MM-dd"/></td>
                                <td><fmt:formatDate value="${l.endDate}" pattern="yyyy-MM-dd"/></td>
                                <td>${l.numberOfDays}</td>
                                <td>${l.reason}</td>
                                <td>${not empty l.approvedBy ? l.approvedBy : 'Admin'}</td>
                                <td>
                                    <span class="badge ${l.status == 'Approved' ? 'badge-success' : (l.status == 'Pending' ? 'badge-info' : 'badge-danger')} d-inline-flex align-items-center badge-xs">
                                        <i class="ti ti-point-filled me-1"></i>${l.status}
                                    </span>
                                </td>
                                <td>${l.status} on ${lDateDisp} by ${not empty l.approvedBy ? l.approvedBy : 'Admin'}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</ui:layout>

