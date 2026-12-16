<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<layout:employeeLayout>

<!-- Breadcrumb -->
<div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
	<div class="my-auto mb-2">
		<h2 class="mb-1">Employee Dashboard</h2>
		<nav>
			<ol class="breadcrumb mb-0">
				<li class="breadcrumb-item">
					<a href="https://smarthr.dreamstechnologies.com/html/template/index.html"><i class="ti ti-smart-home"></i></a>
				</li>
				<li class="breadcrumb-item">
					Dashboard
				</li>
				<li class="breadcrumb-item active" aria-current="page">Employee Dashboard</li>
			</ol>
		</nav>
	</div>
	<div class="d-flex my-xl-auto right-content align-items-center flex-wrap ">
		<div class="me-2 mb-2">
			<div class="dropdown">
				<a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
					<i class="ti ti-file-export me-1"></i>Export
				</a>
				<ul class="dropdown-menu  dropdown-menu-end p-3">
					<li>
						<a href="javascript:void(0);" class="dropdown-item rounded-1">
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
		<div class="input-icon w-120 position-relative mb-2">
			<span class="input-icon-addon">
				<i class="ti ti-calendar text-gray-9"></i>
			</span>
			<input type="text" class="form-control datetimepicker" value="${fn:escapeXml(TodayText)}">
		</div>
		<div class="ms-2 head-icons">
			<a href="javascript:void(0);" class="" data-bs-toggle="tooltip" data-bs-placement="top" data-bs-original-title="Collapse" id="collapse-header">
				<i class="ti ti-chevrons-up"></i>
			</a>
		</div>
	</div>
</div>
<!-- /Breadcrumb -->

<c:if test="${not empty ApprovedLeaveDate}">
<div class="alert bg-secondary-transparent alert-dismissible fade show mb-4">
	Your Leave Request on“<c:out value="${ApprovedLeaveDate}"/>”has been Approved!!!
	<button type="button" class="btn-close fs-14" data-bs-dismiss="alert" aria-label="Close"><i class="ti ti-x"></i></button>
</div>
</c:if>
<div class="row">
	<div class="col-xl-4 d-flex">
		<div class="card position-relative flex-fill">
			<div class="card-header bg-dark">
				<div class="d-flex align-items-center">
					<span class="avatar avatar-lg avatar-rounded border border-white border-2 flex-shrink-0 me-2">
						<img src="${pageContext.request.contextPath}/${fn:escapeXml(ProfilePicture)}" alt="Profile Picture">
					</span>
					<div>

						<div class="d-flex align-items-center">
							<p class="text-white fs-12 mb-0"><c:out value="${FirstName}"/> <c:out value="${LastName}"/></p>
							<span class="mx-1"><i class="ti ti-point-filled text-primary"></i></span>
							<p class="fs-12"><c:out value="${Name}"/></p>
						</div>
					</div>
				</div>
				<a href="#" class="btn btn-icon btn-sm text-white rounded-circle edit-top"><i class="ti ti-edit"></i></a>
			</div>
			<div class="card-body">
				<div class="mb-3">
					<span class="d-block mb-1 fs-13">Phone Number</span>
					<p class="text-gray-9"><c:out value="${PhoneNumber}"/></p>
				</div>
				<div class="mb-3">
					<span class="d-block mb-1 fs-13">Email Address</span>
					<p class="text-gray-9"><c:out value="${Email}"/></p>
				</div>
				<div class="mb-3">
					<span class="d-block mb-1 fs-13">Report Office</span>
					<p class="text-gray-9"><c:out value="${ReportOffice}"/></p>
				</div>
				<div>
					<span class="d-block mb-1 fs-13">Joined on</span>
					<p class="text-gray-9"><c:out value="${JoinedOn}"/></p>
				</div>
			</div>
		</div>
	</div>
	<%-- <div class="col-xl-5 d-flex">
		<div class="card flex-fill">
			<div class="card-header">
				<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
					<h5>Leave Details</h5>
					<div class="dropdown">
						<a href="javascript:void(0);" class="btn btn-white border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
							<i class="ti ti-calendar me-1"></i>2024
						</a>
						<ul class="dropdown-menu  dropdown-menu-end p-3">
							<li>
								<a href="javascript:void(0);" class="dropdown-item rounded-1">2024</a>
							</li>
							<li>
								<a href="javascript:void(0);" class="dropdown-item rounded-1">2023</a>
							</li>
							<li>
								<a href="javascript:void(0);" class="dropdown-item rounded-1">2022</a>
							</li>
						</ul>
					</div>
				</div>
			</div>
			<div class="card-body">
				<div class="row align-items-center">
					<div class="col-md-6">
						<div class="mb-3">
							<div class="mb-3">
								<p class="d-flex align-items-center">
									<i class="ti ti-circle-filled fs-8 text-dark me-1"></i>
									<span class="text-gray-9 fw-semibold me-1">1254</span>
									on time
								</p>
							</div>
							<div class="mb-3">
								<p class="d-flex align-items-center">
									<i class="ti ti-circle-filled fs-8 text-success me-1"></i>
									<span class="text-gray-9 fw-semibold me-1">32</span>
									Late Attendance
								</p>
							</div>
							<div class="mb-3">
								<p class="d-flex align-items-center">
									<i class="ti ti-circle-filled fs-8 text-primary me-1"></i>
									<span class="text-gray-9 fw-semibold me-1">658</span>
									Work From Home
								</p>
							</div>
							<div class="mb-3">
								<p class="d-flex align-items-center">
									<i class="ti ti-circle-filled fs-8 text-danger me-1"></i>
									<span class="text-gray-9 fw-semibold me-1">14</span>
									Absent
								</p>
							</div>
							<div>
								<p class="d-flex align-items-center">
									<i class="ti ti-circle-filled fs-8 text-warning me-1"></i>
									<span class="text-gray-9 fw-semibold me-1">68</span>
									Sick Leave
								</p>
							</div>
						</div>
					</div>
					<div class="col-md-6">
						<div class="mb-3 d-flex justify-content-md-end">
							<div id="leaves_chart"></div>
						</div>
					</div>
					<div class="col-md-12">
						<div class="form-check mt-2">
							<input class="form-check-input" type="checkbox" id="todo1">
							<label class="form-check-label" for="todo1">Better than  <span class="text-gray-9">85%</span> of Employees</label>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div> --%>

	<div class="col-xl-5 d-flex">
		<div class="card flex-fill">
			<div class="card-header">
				<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
					<h5>Leave Details</h5>

				</div>
			</div>
			<div class="card-body">
				<div class="row align-items-center">
					<div class="col-md-6">
						<div class="mb-3">
							<div class="mb-3">
								<p class="d-flex align-items-center">
									<i class="ti ti-circle-filled fs-8 text-dark me-1"></i>
									<span class="text-gray-9 fw-semibold me-1"><c:out value="${Present}"/></span>
									on time
								</p>
							</div>
							<div class="mb-3">
								<p class="d-flex align-items-center">
									<i class="ti ti-circle-filled fs-8 text-success me-1"></i>
									<span class="text-gray-9 fw-semibold me-1"><c:out value="${Late}"/></span>
									Late Attendance
								</p>
							</div>
							<div class="mb-3">
								<p class="d-flex align-items-center">
									<i class="ti ti-circle-filled fs-8 text-danger me-1"></i>
									<span class="text-gray-9 fw-semibold me-1"><c:out value="${Absent}"/></span>
									Absent
								</p>
							</div>
							<div>
								<p class="d-flex align-items-center">
									<i class="ti ti-circle-filled fs-8 text-warning me-1"></i>
									<span class="text-gray-9 fw-semibold me-1"><c:out value="${SickLeave}"/></span>
									Sick Leave
								</p>
							</div>
						</div>
					</div>
					<div class="col-md-6">
						<div class="mb-3 d-flex justify-content-md-end">
							<div>
								<canvas id="leaves_chart" width="300" height="300"></canvas>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>

	<div class="col-xl-3 d-flex">
		<div class="card flex-fill">
			<div class="card-header">
				<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
					<h5>Leave Details</h5>
					<div class="dropdown">
						<a href="javascript:void(0);" class="btn btn-white border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
							<i class="ti ti-calendar me-1"></i>${SelectedYear}
						</a>
						<ul class="dropdown-menu dropdown-menu-end p-3">
								<c:forEach var="y" items="${Years}">
									<li><a href="?year=${y}" class="dropdown-item rounded-1">${y}</a></li>
								</c:forEach>
							</ul>
					</div>
				</div>
			</div>
			<div class="card-body">
				<div class="row align-items-center">
					<div class="col-sm-6">
						<div class="mb-4">
							<span class="d-block mb-1">Total Leaves</span>
							<h4><c:out value="${TotalLeaves}"/></h4>
						</div>
					</div>
					<div class="col-sm-6">
						<div class="mb-4">
							<span class="d-block mb-1">Taken</span>
							<h4><c:out value="${UsedLeaves}"/></h4>
						</div>
					</div>
					<div class="col-sm-6">
						<div class="mb-4">
							<span class="d-block mb-1">Absent</span>
							<h4><c:out value="${Absent}"/></h4>
						</div>
					</div>
					<div class="col-sm-6">
						<div class="mb-4">
							<span class="d-block mb-1">Sick Leave</span>
							<h4><c:out value="${SickLeave}"/></h4>
						</div>
					</div>
					<div class="col-sm-6">
						<div class="mb-4">
							<span class="d-block mb-1">Worked Days</span>
							<h4>${WorkedDays}</h4>
						</div>
					</div>
					<div class="col-sm-6">
						<div class="mb-4">
							<span class="d-block mb-1">Loss of Pay</span>
							<h4>${Absent > 2 ? Absent - 2 : 0}</h4>
						</div>
					</div>
					<div class="col-sm-12">
						<div>
							<a class="btn btn-dark w-100" href="<c:url value='/Leave/ApplyLeave'/>">Apply New Leave</a>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>



<div class="row">
	<div class="col-xl-3 col-lg-4 d-flex">
		<div class="card flex-fill">
			<div class="card-body">
				<div class="mb-3 text-center">
					<h6 class="fw-medium text-gray-5 mb-2"><c:out value="${Greeting}"/>, <c:out value="${User.firstName}"/></h6>
					<h4><c:out value="${CurrentTime}"/>, <c:choose><c:when test="${not empty model.date}"><fmt:formatDate value="${model.date}" pattern="dd MMM yyyy"/></c:when><c:otherwise>No Date Available</c:otherwise></c:choose></h4>
				</div>
				<div class="attendance-circle-progress mx-auto mb-3" data-value='${DayPercent}'>
					<span class="progress-left">
						<span class="progress-bar border-success"></span>
					</span>
					<span class="progress-right">
						<span class="progress-bar border-success"></span>
					</span>
					<div class="avatar avatar-xxl avatar-rounded">
						<img src="${pageContext.request.contextPath}/${fn:escapeXml(User.profilePicture)}" alt="User Image" height="30" weight="30">
					</div>
				</div>
				<div class="text-center">
					<div class="badge badge-md badge-primary mb-3">Production :  <p><c:out value="${ProductionFormatted}" default="0h:0m"/></p> </div>
					<h6 class="fw-medium d-flex align-items-center justify-content-center mb-3">
						<i class="ti ti-fingerprint text-primary me-1"></i>
						Punch In at <strong><c:choose><c:when test="${not empty model.checkIn}"><fmt:formatDate value="${model.checkIn}" pattern="hh:mm a"/></c:when><c:otherwise>Not Checked In</c:otherwise></c:choose></strong>
					</h6>

					<div class="text-center mt-4">
						<form id="attendanceForm" action="<c:url value='/employee/dashboard'/>" method="post">
							<c:if test="${not empty _csrf}">
								<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
							</c:if>
							<button type="submit" id="attendanceBtn" class="btn btn-primary btn-lg">
								<c:out value="${AttendanceStatus}"/>
							</button>
						</form>
					</div>

				</div>

			</div>
		</div>
	</div>
	<div class="col-xl-9 col-lg-8 d-flex">
		<div class="row flex-fill">
			<div class="col-xl-3 col-md-6">
				<div class="card">
					<div class="card-body">
						<div class="border-bottom mb-2 pb-2">
							<span class="avatar avatar-sm bg-primary mb-2"><i class="ti ti-clock-stop"></i></span>
							<h2 class="mb-2">  <span class="fs-20 text-gray-5"> <c:out value="${TotalWorkingHoursToday}" default="Default"/> </span>/9</h2>
							<p class="fw-medium text-truncate">Total Hours Today</p>
						</div>
						<div>
							<p class="d-flex align-items-center fs-13">
								<span class="avatar avatar-xs rounded-circle ${TodayChange >= 0 ? 'bg-success' : 'bg-danger'} flex-shrink-0 me-2">
									<i class="ti ti-arrow-${TodayChange >= 0 ? 'up' : 'down'} fs-12"></i>
								</span>
								<span>${TodayChange >= 0 ? TodayChange : -TodayChange}% This Week</span>
							</p>
						</div>
					</div>
				</div>
			</div>
			<div class="col-xl-3 col-md-6">
				<div class="card">
					<div class="card-body">
						<div class="border-bottom mb-2 pb-2">
							<span class="avatar avatar-sm bg-dark mb-2"><i class="ti ti-clock-up"></i></span>
							<h2 class="mb-2">  <span class="fs-20 text-gray-5"> <c:out value="${TotalWorkingHoursWeek}" default="Default"/> </span>/ <span class="fs-20 text-gray-5"> 40</span></h2>
							<p class="fw-medium text-truncate">Total Hours Week</p>
						</div>
						<div>
							<p class="d-flex align-items-center fs-13">
								<span class="avatar avatar-xs rounded-circle ${WeekChange >= 0 ? 'bg-success' : 'bg-danger'} flex-shrink-0 me-2">
									<i class="ti ti-arrow-${WeekChange >= 0 ? 'up' : 'down'} fs-12"></i>
								</span>
								<span>${WeekChange >= 0 ? WeekChange : -WeekChange}% Last Week</span>
							</p>
						</div>
					</div>
				</div>
			</div>
			<div class="col-xl-3 col-md-6">
				<div class="card">
					<div class="card-body">
						<div class="border-bottom mb-2 pb-2">
							<span class="avatar avatar-sm bg-info mb-2"><i class="ti ti-calendar-up"></i></span>
							<h2 class="mb-2">   <span class="fs-20 text-gray-5"> <c:out value="${TotalWorkingHoursMonth}" default="Default"/> </span>  / <span class="fs-20 text-gray-5"> 98</span></h2>
							<p class="fw-medium text-truncate">Total Hours Month</p>
						</div>
						<div>
							<p class="d-flex align-items-center fs-13 text-truncate">
								<span class="avatar avatar-xs rounded-circle ${MonthChange >= 0 ? 'bg-success' : 'bg-danger'} flex-shrink-0 me-2">
									<i class="ti ti-arrow-${MonthChange >= 0 ? 'up' : 'down'} fs-12"></i>
								</span>
								<span>${MonthChange >= 0 ? MonthChange : -MonthChange}% Last Month</span>
							</p>
						</div>
					</div>
				</div>
			</div>
			<div class="col-xl-3 col-md-6">
				<div class="card">
					<div class="card-body">
						<div class="border-bottom mb-2 pb-2">
							<span class="avatar avatar-sm bg-pink mb-2"><i class="ti ti-calendar-star"></i></span>
							<h2 class="mb-2"><span class="fs-20 text-gray-5"> <c:out value="${OvertimeThisMonth}" default="Default"/> </span>  / <span class="fs-20 text-gray-5"> 28</span></h2>
							<p class="fw-medium text-truncate">Overtime this Month</p>
						</div>
						<div>
							<p class="d-flex align-items-center fs-13 text-truncate">
								<span class="avatar avatar-xs rounded-circle ${OvertimeChange >= 0 ? 'bg-success' : 'bg-danger'} flex-shrink-0 me-2">
									<i class="ti ti-arrow-${OvertimeChange >= 0 ? 'up' : 'down'} fs-12"></i>
								</span>
								<span>${OvertimeChange >= 0 ? OvertimeChange : -OvertimeChange}% Last Month</span>
							</p>
						</div>
					</div>
				</div>
			</div>
			<div class="col-md-12">
				<div class="card">
					<div class="card-body">
						<div class="row">
							<div class="col-xl-3">
								<div class="mb-3">
									<p class="d-flex align-items-center mb-1"><i class="ti ti-point-filled text-dark-transparent me-1"></i>Total Working hours</p>
									<h3><c:out value="${WorkingFormatted}" default="0h:0m"/></h3>
								</div>
							</div>
							<div class="col-xl-3">
								<div class="mb-3">
									<p class="d-flex align-items-center mb-1"><i class="ti ti-point-filled text-success me-1"></i>Productive Hours</p>
									<h3><c:out value="${ProductionFormatted}" default="0h:0m"/></h3>
								</div>
							</div>
							<div class="col-xl-3">
								<div class="mb-3">
									<p class="d-flex align-items-center mb-1"><i class="ti ti-point-filled text-warning me-1"></i>Break hours</p>
									<h3><c:out value="${BreakFormatted}" default="0h:0m"/></h3>
								</div>
							</div>
							<div class="col-xl-3">
								<div class="mb-3">
									<p class="d-flex align-items-center mb-1"><i class="ti ti-point-filled text-info me-1"></i>Overtime</p>
									<h3><c:out value="${OvertimeFormatted}" default="0h 0m"/></h3>
								</div>
							</div>
						</div>
						<div class="row">
							<div class="col-md-12">
								<div class="progress bg-transparent-dark mb-3" style="height: 24px;">
									<c:forEach var="segment" items="${BarSegments}">
										<div class="progress-bar ${segment.css} rounded" role="progressbar" style="width: ${segment.width}%;"></div>
									</c:forEach>
								</div>

							</div>
							<div class="co-md-12">
								<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
									<span class="fs-10">06:00</span>
									<span class="fs-10">07:00</span>
									<span class="fs-10">08:00</span>
									<span class="fs-10">09:00</span>
									<span class="fs-10">10:00</span>
									<span class="fs-10">11:00</span>
									<span class="fs-10">12:00</span>
									<span class="fs-10">01:00</span>
									<span class="fs-10">02:00</span>
									<span class="fs-10">03:00</span>
									<span class="fs-10">04:00</span>
									<span class="fs-10">05:00</span>
									<span class="fs-10">06:00</span>
									<span class="fs-10">07:00</span>
									<span class="fs-10">08:00</span>
									<span class="fs-10">09:00</span>
									<span class="fs-10">10:00</span>
									<span class="fs-10">11:00</span>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>



<!--Project & Task Row-->
<div class="row">
	<div class="col-xl-6 d-flex">
		<div class="card flex-fill">
			<div class="card-header">
				<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
					<h5>Projects</h5>
					<div class="dropdown">
						<a href="javascript:void(0);" class="btn btn-white border-0 border btn-sm d-inline-flex align-items-center">
							Ongoing Projects
						</a>
					</div>
				</div>
			</div>
			<div class="row">
				<!-- Project 1 -->
				<c:choose>
					<c:when test="${Project1 != null}">
						<div class="col-md-6">
							<div class="card mb-4 shadow-none mb-md-0">
								<div class="card-body">
									<div class="d-flex align-items-center justify-content-between mb-3">
										<h6><c:out value="${Project1.projectName}"/></h6>
									</div>
									<div>
										<div class="d-flex align-items-center mb-3">
											<a href="javascript:void(0);" class="avatar">
												<img src="${pageContext.request.contextPath}${not empty Project1.managerProfilePicture ? '/' : '/default-profile.png'}${fn:escapeXml(Project1.managerProfilePicture)}" class="img-fluid rounded-circle" alt="img">
											</a>
											<div class="ms-2">
												<h6 class="fw-normal">
													<a href="javascript:void(0);">
														<c:out value="${Project1.managerName}" default="N/A"/>
													</a>
												</h6>
												<span class="fs-13 d-block">Manager</span>
											</div>
										</div>
										<div class="d-flex align-items-center mb-3">
											<a href="javascript:void(0);" class="avatar bg-soft-primary rounded-circle">
												<i class="ti ti-calendar text-primary fs-16"></i>
											</a>
											<div class="ms-2">
												<h6 class="fw-normal">
													<c:choose>
														<c:when test="${not empty Project1.endDate}"><fmt:formatDate value="${Project1.endDate}" pattern="dd MMM yyyy"/></c:when>
														<c:otherwise>No Deadline</c:otherwise>
													</c:choose>
												</h6>
												<span class="fs-13 d-block">Deadline</span>
											</div>
										</div>
										<div class="d-flex align-items-center justify-content-between bg-transparent-light border border-dashed rounded p-2 mb-3">
											<div class="d-flex align-items-center">
												<span class="avatar avatar-sm bg-success-transparent rounded-circle me-1">
													<i class="ti ti-checklist fs-16"></i>
												</span>
												<p>
													Tasks:
													<span class="text-gray-9">
														<c:out value="${Project1.completedTasks}" default="0"/> / <c:out value="${Project1.totalTasks}" default="0"/>
													</span>
												</p>
											</div>
											<div class="avatar-list-stacked avatar-group-sm">
												<c:forEach var="member" items="${Project1.taskMembers}">
													<span class="avatar avatar-rounded">
														<img class="border border-white" src="${pageContext.request.contextPath}/${fn:escapeXml(member)}" alt="img">
													</span>
												</c:forEach>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</c:when>
					<c:otherwise>
						<div class="col-md-6">
							<p class="text-center text-muted">No ongoing project available.</p>
						</div>
					</c:otherwise>
				</c:choose>

				<!-- Project 2 -->
				<c:choose>
					<c:when test="${Project2 != null}">
						<div class="col-md-6">
							<div class="card mb-4 shadow-none mb-md-0">
								<div class="card-body">
									<div class="d-flex align-items-center justify-content-between mb-3">
										<h6><c:out value="${Project2.projectName}"/></h6>
									</div>
									<div>
										<div class="d-flex align-items-center mb-3">
											<a href="javascript:void(0);" class="avatar">
												<img src="${pageContext.request.contextPath}${not empty Project2.managerProfilePicture ? '/' : '/default-profile.png'}${fn:escapeXml(Project2.managerProfilePicture)}" class="img-fluid rounded-circle" alt="img">
											</a>
											<div class="ms-2">
												<h6 class="fw-normal">
													<a href="javascript:void(0);">
														<c:out value="${Project2.managerName}" default="N/A"/>
													</a>
												</h6>
												<span class="fs-13 d-block">Manager</span>
											</div>
										</div>
										<div class="d-flex align-items-center mb-3">
											<a href="javascript:void(0);" class="avatar bg-soft-primary rounded-circle">
												<i class="ti ti-calendar text-primary fs-16"></i>
											</a>
											<div class="ms-2">
												<h6 class="fw-normal">
													<c:choose>
														<c:when test="${not empty Project2.endDate}"><fmt:formatDate value="${Project2.endDate}" pattern="dd MMM yyyy"/></c:when>
														<c:otherwise>No Deadline</c:otherwise>
													</c:choose>
												</h6>
												<span class="fs-13 d-block">Deadline</span>
											</div>
										</div>
										<div class="d-flex align-items-center justify-content-between bg-transparent-light border border-dashed rounded p-2 mb-3">
											<div class="d-flex align-items-center">
												<span class="avatar avatar-sm bg-success-transparent rounded-circle me-1">
													<i class="ti ti-checklist fs-16"></i>
												</span>
												<p>
													Tasks:
													<span class="text-gray-9">
														<c:out value="${Project2.completedTasks}" default="0"/> / <c:out value="${Project2.totalTasks}" default="0"/>
													</span>
												</p>
											</div>
											<div class="avatar-list-stacked avatar-group-sm">
												<c:forEach var="member" items="${Project2.taskMembers}">
													<span class="avatar avatar-rounded">
														<img class="border border-white" src="${pageContext.request.contextPath}/${fn:escapeXml(member)}" alt="img">
													</span>
												</c:forEach>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</c:when>
					<c:otherwise>
						<div class="col-md-6">
							<p class="text-center text-muted">No ongoing project available.</p>
						</div>
					</c:otherwise>
				</c:choose>
			</div>
		</div>
	</div>

	<!-- Project -->
	<!-- Task -->
	<div class="col-xl-6 d-flex">
		<div class="card flex-fill">
			<div class="card-header">
				<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
					<h5>Tasks</h5>
				</div>
			</div>
			<div class="card-body">
				<div class="list-group list-group-flush">
					<c:choose>
						<c:when test="${RecentTasks != null}">
							<c:forEach var="task" items="${RecentTasks}">
								<div class="list-group-item border rounded mb-3 p-2">
									<div class="row align-items-center row-gap-3">
										<div class="col-md-8">
											<div class="todo-inbox-check d-flex align-items-center">
												<span><i class="ti ti-grid-dots me-2"></i></span>
												<div class="form-check">
													<input class="form-check-input" type="checkbox" ${task.completed ? 'checked' : ''}>
												</div>
												<span class="me-2 d-flex align-items-center rating-select">
													<i class="ti ti-star${task.priority == 'High' ? '-filled filled' : ''}"></i>
												</span>
												<div class="strike-info">
													<h4 class="fs-14 text-truncate"><c:out value="${task.title}"/></h4>
												</div>
											</div>
										</div>
										<div class="col-md-4">
											<div class="d-flex align-items-center justify-content-md-end flex-wrap row-gap-3">
												<span class="badge ${task.status == 'Completed' ? 'badge-soft-success' : 'bg-transparent-purple'} d-inline-flex align-items-center me-2">
													<i class="fas fa-circle fs-6 me-1"></i><c:out value="${task.status}"/>
												</span>
												<div class="d-flex align-items-center">
													<div class="avatar-list-stacked avatar-group-sm">
														<c:forEach var="profile" items="${task.taskMembers}">
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="${pageContext.request.contextPath}/${fn:escapeXml(profile)}" alt="img">
															</span>
														</c:forEach>
													</div>
												</div>
											</div>
										</div>
									</div>
								</div>
							</c:forEach>
						</c:when>
						<c:otherwise>
							<p class="text-center">No recent tasks available.</p>
						</c:otherwise>
					</c:choose>
				</div>
			</div>
		</div>
	</div>

	<!-- Task -->
</div>
<!--Project & Task Row-->
<div class="row">
	<div class="col-xl-5 d-flex">
		<div class="card flex-fill">
			<div class="card-header">
				<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
					<h5>Performance</h5>
					<div class="dropdown">
						<a href="javascript:void(0);" class="btn btn-white border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
							<i class="ti ti-calendar me-1"></i>${SelectedYear}
						</a>
						<ul class="dropdown-menu  dropdown-menu-end p-3">
								<c:forEach var="y" items="${AppraisalYears}">
									<li><a href="?year=${y}" class="dropdown-item rounded-1">${y}</a></li>
								</c:forEach>
							</ul>
					</div>
				</div>
			</div>
			<div class="card-body">
				<div>
					<div class="bg-light d-flex align-items-center rounded p-2">
						<h3 class="me-2">${PerformanceScore}%</h3>
						<span class="badge ${PerformanceChange >= 0 ? 'badge-outline-success bg-success-transparent' : 'badge-outline-danger bg-danger-transparent'} rounded-pill me-1">${PerformanceChange}%</span>
						<span>vs last years</span>
					</div>
					<div id="performance_chart2"></div>
				</div>
			</div>
		</div>
	</div> 

	


	<div class="col-xl-4 d-flex">
		<div class="card flex-fill">
			<div class="card-header">
				<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
					<h5>My Skills</h5>
					<div class="dropdown">
						<a href="javascript:void(0);" class="btn btn-white border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
							<i class="ti ti-calendar me-1"></i>${SelectedYear}
						</a>
						<ul class="dropdown-menu  dropdown-menu-end p-3">
								<c:forEach var="y" items="${AppraisalYears}">
									<li><a href="?year=${y}" class="dropdown-item rounded-1">${y}</a></li>
								</c:forEach>
							</ul>
					</div>
				</div>
			</div>
			<div class="card-body">
				<div>
					<c:forEach var="skill" items="${Skills}" varStatus="st">
						<div class="border border-dashed bg-transparent-light rounded p-2 ${st.last ? '' : 'mb-2'}">
							<div class="d-flex align-items-center justify-content-between">
								<div class="d-flex align-items-center">
									<span class="d-block border border-2 h-12 border-${skill.color} rounded-5 me-2"></span>
									<div>
										<h6 class="fw-medium mb-1"><c:out value="${skill.name}"/></h6>
										<p>Updated : <c:out value="${skill.updated}"/></p>
									</div>
								</div>
								<div class="circle-progress circle-progress-md" data-value='${skill.percent}'>
									<span class="progress-left">
										<span class="progress-bar border-${skill.color}"></span>
									</span>
									<span class="progress-right">
										<span class="progress-bar border-${skill.color}"></span>
									</span>
									<div class="progress-value">${skill.percent}%</div>
								</div>
							</div>
						</div>
					</c:forEach>
					<c:if test="${empty Skills}">
						<p class="text-center">No appraisal ratings yet.</p>
					</c:if>
				</div>
			</div>
		</div>
	</div>
	<div class="col-xl-3 d-flex">
		<div class="flex-fill">
			<div class="card card-bg-5 bg-dark mb-3">
				<div class="card-body">
					<div class="text-center">
						<h5 class="text-white mb-4">Team Birthday</h5>
						<c:choose>
							<c:when test="${not empty Birthday}">
								<span class="avatar avatar-xl avatar-rounded mb-2">
									<img src="${pageContext.request.contextPath}/${fn:escapeXml(Birthday.profilePicture)}" alt="Img">
								</span>
								<div class="mb-3">
									<h6 class="text-white fw-medium mb-1"><c:out value="${Birthday.fullName}"/></h6>
									<p><c:out value="${Birthday.designation}"/></p>
								</div>
								<a href="mailto:${fn:escapeXml(Birthday.email)}" class="btn btn-sm btn-primary">Send Wishes</a>
							</c:when>
							<c:otherwise><p>No upcoming birthdays.</p></c:otherwise>
						</c:choose>
					</div>
				</div>
			</div>
			<div class="card bg-secondary mb-3">
				<div class="card-body d-flex align-items-center justify-content-between p-3">
					<div>
						<h5 class="text-white mb-1">Leave Policy</h5>
					</div>
					<a href="<c:url value='/Leave/DepartmentLeaveDetails'/>" class="btn btn-white btn-sm px-3">View All</a>
				</div>
			</div>
			<div class="card bg-warning">
				<div class="card-body d-flex align-items-center justify-content-between p-3">
					<div>
						<h5 class="mb-1">Next Holiday</h5>
						<p><c:out value="${NextHoliday}" default="None scheduled"/></p>

					</div>
					<a href="<c:url value='/Auth/NextHoliday'/>" class="btn btn-white btn-sm px-3">View All</a>
				</div>
			</div>
		</div>
	</div>
</div>


<div class="row">
	<!-- Team Members -->
	<div class="col-xl-4 d-flex">
		<div class="card flex-fill">
			<div class="card-header">
				<div class="d-flex align-items-center justify-content-between flex-wrap">
					<h5>Team Members</h5>
					<div>
						<a href="#" class="btn btn-light btn-sm">Members</a>
					</div>
				</div>
			</div>
			<div class="card-body">
				<c:choose>
					<c:when test="${RecentUsers != null}">
						<c:forEach var="user" items="${RecentUsers}">
							<div class="d-flex align-items-center justify-content-between mb-4">
								<div class="d-flex align-items-center">
									<a href="javascript:void(0);" class="avatar flex-shrink-0">
										<img src="${pageContext.request.contextPath}/${fn:escapeXml(user.profilePicture)}" class="rounded-circle border border-2" alt="img">
									</a>
									<div class="ms-2">
										<h6 class="fs-14 fw-medium text-truncate mb-1">
											<a href="#"><c:out value="${user.fullName}"/></a>
										</h6>
										<p class="fs-13"><c:out value="${user.designation}"/></p>
									</div>
								</div>
								<div class="d-flex align-items-center">
									<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-phone fs-16"></i></a>
									<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-mail-bolt fs-16"></i></a>
									<a href="#" class="btn btn-light btn-icon btn-sm"><i class="ti ti-brand-hipchat fs-16"></i></a>
								</div>
							</div>
						</c:forEach>
					</c:when>
					<c:otherwise>
						<p class="text-center">No team members found.</p>
					</c:otherwise>
				</c:choose>
			</div>
		</div>
	</div>
	<!-- Team Members -->
	<div class="col-xl-4 d-flex">
		<div class="card flex-fill">
			<div class="card-header">
				<div class="d-flex align-items-center justify-content-between flex-wrap">
					<h5>Notifications</h5>
					<div>
						<a href="#" class="btn btn-light btn-sm">View All</a>
					</div>
				</div>
			</div>
			<div class="card-body">
				<c:forEach var="note" items="${Notifications}" varStatus="st">
					<div class="d-flex align-items-start ${st.last ? '' : 'mb-4'}">
						<a href="javascript:void(0);" class="avatar flex-shrink-0">
							<img src="${pageContext.request.contextPath}/${fn:escapeXml(note.picture)}" class="rounded-circle border border-2" alt="img">
						</a>
						<div class="ms-2">
							<h6 class="fs-14 fw-medium text-truncate mb-1"><c:out value="${note.title}"/></h6>
							<p class="fs-13 ${not empty note.filePath or note.actionable ? 'mb-2' : 'mb-0'}"><c:out value="${note.timeText}"/></p>
							<c:if test="${not empty note.filePath}">
								<div class="d-flex align-items-center">
									<a href="${pageContext.request.contextPath}/${fn:escapeXml(note.filePath)}" class="avatar avatar-sm border flex-shrink-0 me-2"><img src="https://smarthr.dreamstechnologies.com/html/template/assets/img/social/pdf-icon.svg" class="w-auto h-auto" alt="Img"></a>
									<h6 class="fw-normal"><a href="${pageContext.request.contextPath}/${fn:escapeXml(note.filePath)}"><c:out value="${note.fileName}"/></a></h6>
								</div>
							</c:if>
							<c:if test="${note.actionable}">
								<div class="d-flex align-items-center">
									<a href="#" class="btn btn-primary btn-sm me-2">Approve</a>
									<a href="#" class="btn btn-outline-primary btn-sm">Decline</a>
								</div>
							</c:if>
						</div>
					</div>
				</c:forEach>
				<c:if test="${empty Notifications}">
					<p class="text-center">No notifications.</p>
				</c:if>
			</div>
		</div>
	</div>
	<div class="col-xl-4 d-flex">
		<div class="card flex-fill">
			<div class="card-header">
				<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
					<h5>Meetings Schedule</h5>
					<div class="dropdown">
						<a href="javascript:void(0);" class="btn btn-white border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
							<i class="ti ti-calendar me-1"></i>${ScheduleLabel}
						</a>
						<ul class="dropdown-menu  dropdown-menu-end p-3">
							<li>
								<a href="?schedule=today" class="dropdown-item rounded-1">Today</a>
							</li>
							<li>
								<a href="?schedule=month" class="dropdown-item rounded-1">This Month</a>
							</li>
							<li>
								<a href="?schedule=year" class="dropdown-item rounded-1">This Year</a>
							</li>
						</ul>
					</div>
				</div>
			</div>
			<div class="card-body schedule-timeline">
				<c:forEach var="event" items="${Schedule}" varStatus="st">
					<div class="d-flex align-items-start">
						<div class="d-flex align-items-center active-time">
							<span><c:out value="${event.day}"/></span>
							<span><i class="ti ti-point-filled text-${event.color} fs-20"></i></span>
						</div>
						<div class="flex-fill ps-3 ${st.last ? '' : 'pb-4'} timeline-flow">
							<div class="bg-light p-2 rounded">
								<p class="fw-medium text-gray-9 mb-1"><c:out value="${event.title}"/></p>
								<span><c:out value="${event.type}"/></span>
							</div>
						</div>
					</div>
				</c:forEach>
				<c:if test="${empty Schedule}">
					<p class="text-center">Nothing scheduled.</p>
				</c:if>
			</div>
		</div>
	</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js@3.7.1/dist/chart.min.js"></script>

<script>
	document.addEventListener("DOMContentLoaded", function () {
		// Get dynamic values from request attributes
		var present = ${empty Present ? 0 : Present};
		var late = ${empty Late ? 0 : Late};
		var absent = ${empty Absent ? 0 : Absent};
		var sickLeave = ${empty SickLeave ? 0 : SickLeave};

		// Chart data
		var chartData = {
			labels: ['Present', 'Late', 'Absent', 'Sick Leave'],
			datasets: [{
				data: [present, late, absent, sickLeave],
			backgroundColor: ['#003366', '#4CAF50', '#F44336', '#FFC107'],
			 borderColor: ['#003366', '#4CAF50', '#F44336', '#FFC107'],
				borderWidth: 2
			}]
		};

		// Chart options
		var chartOptions = {
			responsive: true,
			cutout: '70%', // Donut hole
			plugins: {
				legend: {
					display: false,
					position: 'top'
				},
				tooltip: {
					callbacks: {
						label: function (tooltipItem) {
							return tooltipItem.label + ": " + tooltipItem.raw;
						}
					}
				}
			}
		};

		// Render the chart
		var ctx = document.getElementById('leaves_chart');
		if (ctx) {
			new Chart(ctx, {
				type: 'doughnut',
				data: chartData,
				options: chartOptions
			});
		} else {
			console.error("Canvas element not found.");
		}
	});
</script>
<%--

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src="~/js/performance.js"></script> --%>

</layout:employeeLayout>
