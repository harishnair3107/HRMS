<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="ui" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:if test="${empty stats}">
    <c:redirect url="ReportServlet?type=payslip"/>
</c:if>

<ui:layout>
    <!-- Breadcrumb -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto mb-2">
            <h2 class="mb-1">Payslip Report</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="${pageContext.request.contextPath}/ProjectServlet?action=list"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">HR</li>
                    <li class="breadcrumb-item active" aria-current="page">Payslip Report</li>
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
                            <div class="d-flex align-items-center justify-content-between bg-light rounded p-2 mb-2">
                                <div>
                                    <span class="fs-14 fw-normal text-truncate mb-1">Total Payroll</span>
                                    <h5>$${stats.totalGrossSalary}</h5>
                                </div>
                                <a href="javascript:void(0);" class="avatar avatar-md avatar-rounded bg-danger bg-opacity-10 border border-danger">
                                    <i class="ti ti-brand-shopee text-danger"></i>
                                </a>
                            </div>
                            <p class="fs-12 fw-normal d-flex align-items-center text-truncate">
                                <span class="text-success fs-12 d-flex align-items-center me-1"><i class="ti ti-arrow-wave-right-up me-1"></i>+20.01%</span> from last week
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between bg-light rounded p-2 mb-2">
                                <div>
                                    <span class="fs-14 fw-normal text-truncate mb-1">Deductions</span>
                                    <h5>$${stats.totalGrossSalary - stats.totalNetSalary}</h5>
                                </div>
                                <a href="javascript:void(0);" class="avatar avatar-md avatar-rounded bg-info bg-opacity-10 border border-info">
                                    <i class="ti ti-brand-shopee text-info"></i>
                                </a>
                            </div>
                            <p class="fs-12 fw-normal d-flex align-items-center text-truncate">
                                <span class="text-success fs-12 d-flex align-items-center me-1"><i class="ti ti-arrow-wave-right-up me-1"></i>+17.01%</span> from last week
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between bg-light rounded p-2 mb-2">
                                <div>
                                    <span class="fs-14 fw-normal text-truncate mb-1">Net Pay</span>
                                    <h5>$${stats.totalNetSalary}</h5>
                                </div>
                                <a href="javascript:void(0);" class="avatar avatar-md avatar-rounded bg-success bg-opacity-10 border border-success">
                                    <i class="ti ti-brand-shopee text-success"></i>
                                </a>
                            </div>
                            <p class="fs-12 fw-normal d-flex align-items-center text-truncate">
                                <span class="text-success fs-12 d-flex align-items-center me-1"><i class="ti ti-arrow-wave-right-up me-1"></i>+10.01%</span> from last week
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 d-flex">
                    <div class="card flex-fill">
                        <div class="card-body">
                            <div class="d-flex align-items-center justify-content-between bg-light rounded p-2 mb-2">
                                <div>
                                    <span class="fs-14 fw-normal text-truncate mb-1">Earnings</span>
                                    <h5>$${stats.totalGrossSalary}</h5>
                                </div>
                                <a href="javascript:void(0);" class="avatar avatar-md avatar-rounded bg-skyblue bg-opacity-10 border border-skyblue">
                                    <i class="ti ti-brand-shopee text-skyblue"></i>
                                </a>
                            </div>
                            <p class="fs-12 fw-normal d-flex align-items-center text-truncate">
                                <span class="text-danger fs-12 d-flex align-items-center me-1"><i class="ti ti-arrow-wave-right-up me-1"></i>-10.01%</span> from last week
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Exact SmartHR Template Graph Card (id="payslip-chart" verified from chart-data.js) -->
        <div class="col-xl-6 d-flex">
            <div class="card flex-fill">
                <div class="card-header border-0 pb-0">
                    <div class="d-flex flex-wrap justify-content-between align-items-center row-gap-2">
                        <div class="d-flex align-items-center">
                            <span class="me-2"><i class="ti ti-chart-area-line text-danger"></i></span>
                            <h5>Payroll</h5>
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
                    <div id="payslip-chart"></div>
                </div>
            </div>
        </div>
    </div>
            <!-- Payslip List Table Card (Exact 5 Columns from Image) -->
    <div class="card">
        <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">
            <h5>Payslip List</h5>

             <!-- Center Month Dropdown (Always Opens Downward - Native Template Style) -->
            <div class="mx-auto">
                <div class="dropdown">
                    <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown" data-bs-display="static">
                        Month
                    </a>
                    <ul class="dropdown-menu p-3" style="max-height: 220px; overflow-y: auto;">
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('').draw();">All Months</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('January').draw();">January</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('February').draw();">February</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('March').draw();">March</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('April').draw();">April</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('May').draw();">May</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('June').draw();">June</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('July').draw();">July</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('August').draw();">August</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('September').draw();">September</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('October').draw();">October</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('November').draw();">November</a></li>
                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(3).search('December').draw();">December</a></li>
                    </ul>
                </div>
            </div>
            <!-- Right Sort By Dropdown -->
            <div class="d-flex my-xl-auto right-content align-items-center flex-wrap row-gap-3">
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
                            <th>Payslip Id</th>
                            <th>Name</th>
                            <th>Paid Amount</th>
                            <th>Paid Month</th>
                            <th>Paid Year</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${reportList}">
                            <tr>
                                <td>${p.id}</td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <a href="javascript:void(0);" class="avatar avatar-md">
                                            <img src="${pageContext.request.contextPath}/assets/img/users/user-32.jpg" class="img-fluid rounded-circle" alt="img">
                                        </a>
                                        <div class="ms-2">
                                            <p class="text-dark mb-0"><a href="javascript:void(0);">${p.employeeName}</a></p>
                                        </div>
                                    </div>
                                </td>
                                <td>$${p.netSalary}</td>
                                <td>${p.month}</td>
                                <td>${p.year}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</ui:layout>
        