<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="ui" tagdir="/WEB-INF/tags" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:if test="${empty stats}">
    <c:redirect url="ReportServlet?type=attendance"/>
</c:if>
<ui:layout>

    <!-- Breadcrumb -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto mb-2">
            <h2 class="mb-1">Attendance Report</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="${pageContext.request.contextPath}/ProjectServlet?action=list"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">HR</li>
                    <li class="breadcrumb-item active" aria-current="page">Attendance Report</li>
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
                            <div class="d-flex align-items-center">
                                <span class="avatar avatar-lg bg-warning-transparent rounded flex-shrink-0 me-2">
                                    <i class="ti ti-calendar-event fs-20 text-warning"></i>
                                </span>
                                <div>
                                    <p class="fs-13 fw-normal mb-1">Total Working Days</p>
                                    <h5 class="mb-0">${stats.totalRecords}</h5>
                                </div>
                            </div>
                            <div class="progress progress-xs mt-3">
                                <div class="progress-bar bg-warning" role="progressbar" style="width: 75%;"></div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center">
                                <span class="avatar avatar-lg bg-info-transparent rounded flex-shrink-0 me-2">
                                    <i class="ti ti-user-check fs-20 text-info"></i>
                                </span>
                                <div>
                                    <p class="fs-13 fw-normal mb-1">Total Present</p>
                                    <h5 class="mb-0">${stats.presentCount}</h5>
                                </div>
                            </div>
                            <div class="progress progress-xs mt-3">
                                <div class="progress-bar bg-success" role="progressbar" style="width: 80%;"></div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center">
                                <span class="avatar avatar-lg bg-danger-transparent rounded flex-shrink-0 me-2">
                                    <i class="ti ti-user-x fs-20 text-danger"></i>
                                </span>
                                <div>
                                    <p class="fs-13 fw-normal mb-1">Total Absent</p>
                                    <h5 class="mb-0">${stats.absentCount}</h5>
                                </div>
                            </div>
                            <div class="progress progress-xs mt-3">
                                <div class="progress-bar bg-danger" role="progressbar" style="width: 45%;"></div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center">
                                <span class="avatar avatar-lg bg-primary-transparent rounded flex-shrink-0 me-2">
                                    <i class="ti ti-clock-hour-4 fs-20 text-primary"></i>
                                </span>
                                <div>
                                    <p class="fs-13 fw-normal mb-1">Total Halfdays</p>
                                    <h5 class="mb-0">${stats.halfDayCount}</h5>
                                </div>
                            </div>
                            <div class="progress progress-xs mt-3">
                                <div class="progress-bar bg-primary" role="progressbar" style="width: 35%;"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Exact SmartHR Template Graph Card (id="attendance-report") -->
        <div class="col-xl-6 d-flex">
            <div class="card flex-fill">
                <div class="card-header border-0 pb-0">
                    <div class="d-flex flex-wrap justify-content-between align-items-center row-gap-2">
                        <div class="d-flex align-items-center">
                            <span class="me-2"><i class="ti ti-chart-line text-danger"></i></span>
                            <h5>Attendance</h5>
                        </div>
                        <div class="d-flex align-items-center">
                            <p class="d-inline-flex align-items-center me-3 mb-0">
                                <i class="ti ti-square-filled fs-12 text-success me-2"></i>
                                Present
                            </p>
                            <p class="d-inline-flex align-items-center mb-0 me-3">
                                <i class="ti ti-square-filled fs-12 text-pink me-2"></i>
                                Absent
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
                    <div id="attendance-report"></div>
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
                    <select class="form-select form-select-sm" onchange="$('.datatable').DataTable().column(2).search(this.value).draw();">
                        <option value="">-- Select Date Filter --</option>
                        <option value="2026">This Year (2026)</option>
                        <option value="2025">Last Year (2025)</option>
                    </select>
                </div>
                <div class="col-md-4">
                    <label class="form-label fs-13">Select Status Filter:</label>
                    <select class="form-select form-select-sm" onchange="var v=this.value; $('.datatable').DataTable().column(7).search(v ? '^'+v+'$' : '', true, false).draw();">
                        <option value="">-- Select Status --</option>
                        <option value="Present">Present</option>
                        <option value="Absent">Absent</option>
                        <option value="Half Day">Half Day</option>
                    </select>
                </div>
                <div class="col-md-4">
                    <label class="form-label fs-13">Sort By:</label>
                    <select class="form-select form-select-sm" onchange="if(this.value=='asc'){$('.datatable').DataTable().order([1,'asc']).draw();}else if(this.value=='desc'){$('.datatable').DataTable().order([1,'desc']).draw();}else{$('.datatable').DataTable().order([0,'desc']).draw();}">
                        <option value="recent">-- Select --</option>
                        <option value="asc">Employee (A - Z)</option>
                        <option value="desc">Employee (Z - A)</option>
                        <option value="recent">Recently Added</option>
                    </select>
                </div>
            </div>
        </div>
    </div>
            <!-- Employee Attendance Table Card (All 13 Columns from Image) -->
    <div class="card">
        <div class="card-body p-0">
            <div class="custom-datatable-filter table-responsive">
                <table class="table datatable">
                    <thead class="thead-light">
                        <tr>
                            <th>AttendanceId</th>
                            <th>Employee</th>
                            <th>Date</th>
                            <th>Check-In</th>
                            <th>Check-Out</th>
                            <th>Lunch-In</th>
                            <th>Lunch-Out</th>
                            <th>Status</th>
                            <th>Working Hours</th>
                            <th>Overtime Hours</th>
                            <th>Break Hours</th>
                            <th>Late</th>
                            <th>Production Hours</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="a" items="${reportList}">
                            <tr>
                                <td>${a.id}</td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <a href="javascript:void(0);" class="avatar avatar-md">
                                            <img src="${pageContext.request.contextPath}/assets/img/users/user-32.jpg" class="img-fluid rounded-circle" alt="img">
                                        </a>
                                        <div class="ms-2">
                                            <p class="text-dark mb-0"><a href="javascript:void(0);">${a.employeeName}</a></p>
                                        </div>
                                    </div>
                                </td>
                                <td><fmt:formatDate value="${a.date}" pattern="dd-MM-yyyy"/></td>
                                <td><fmt:formatDate value="${a.checkIn}" pattern="hh:mm a"/></td>
                                <td><fmt:formatDate value="${a.checkOut}" pattern="hh:mm a"/></td>
                                <td>01:00 PM</td>
                                <td>01:45 PM</td>
                                <td>
                                    <span class="badge ${a.status == 'Present' ? 'badge-success' : (a.status == 'Half Day' ? 'badge-warning' : 'badge-danger')} d-inline-flex align-items-center badge-xs">
                                        <i class="ti ti-point-filled me-1"></i>${a.status}
                                    </span>
                                </td>
                                <td>${a.workingHours}</td>
                                <td>${a.overtimeHours}</td>
                                <td>0.45</td>
                                <td>${a.lateMinutes}</td>
                                <td>${a.workingHours}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</ui:layout>
        