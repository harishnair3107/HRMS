<%@ tag language="java" pageEncoding="UTF-8" body-content="scriptless" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<head>

<!-- Meta Tags -->
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Dashboard | SmartHR - Advanced Bootstrap 5 Multipurpose Admin Dashboard Template for HRM, Payroll & CRM</title>
	
	<meta name="description" content="SmartHR - An advanced Bootstrap 5 admin dashboard template for HRM and CRM. Ideal for managing employee records, payroll, attendance, recruitment, and team performance with an intuitive and responsive design. Perfect for HR teams and business managers looking to streamline workforce management.">
	<meta name="keywords" content="HR dashboard template, HRM admin template, Bootstrap 5 HR dashboard, workforce management dashboard, employee management system, payroll dashboard, HR analytics, admin dashboard, CRM admin template, human resources management, HR admin template, team management dashboard, recruitment dashboard, employee attendance system, performance management, HR CRM, HR dashboard HTML, Bootstrap HR template, employee engagement, HR software, project management dashboard">
	<meta name="author" content="Dreams Technologies">
	<meta name="robots" content="index, follow">

		<!-- Favicon -->
	<link rel="shortcut icon" type="image/x-icon" href="${pageContext.request.contextPath}/assets/img/favicon.png">

	<!-- Apple Touch Icon -->
	<link rel="apple-touch-icon" sizes="180x180" href="${pageContext.request.contextPath}/assets/img/apple-touch-icon.png">

	<!-- Theme Script js -->
	<script src="${pageContext.request.contextPath}/assets/js/theme-script.js?v=2"></script>

	<!-- Bootstrap CSS -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/bootstrap.min.css?v=2">

	<!-- Feather CSS -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/plugins/icons/feather/feather.css?v=2">

	<!-- Tabler Icon CSS -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/plugins/tabler-icons/tabler-icons.css?v=2">

	<!-- Select2 CSS -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/plugins/select2/css/select2.min.css?v=2">

	<!-- Fontawesome CSS -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/plugins/fontawesome/css/fontawesome.min.css?v=2">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/plugins/fontawesome/css/all.min.css?v=2">
	
	<!-- Datetimepicker CSS -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/bootstrap-datetimepicker.min.css?v=2">

	 <!-- Color Picker Css -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/plugins/flatpickr/flatpickr.min.css?v=2">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/plugins/@simonwep/pickr/themes/nano.min.css?v=2">

	<!-- Daterangepikcer CSS -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/plugins/daterangepicker/daterangepicker.css?v=2">

	<!-- Datatable CSS -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dataTables.bootstrap5.min.css?v=2">

	<!-- Main CSS -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css?v=3">



</head>

<body>

<div class="main-wrapper">

<!-- Header -->
		<div class="header">
			<div class="main-header">

				<div class="header-left">
					<a href="index.html" class="logo">
						<img src="${pageContext.request.contextPath}/assets/img/logo.svg" alt="Logo">
					</a>
					<a href="index.html" class="dark-logo">
						<img src="${pageContext.request.contextPath}/assets/img/logo-white.svg" alt="Logo">
					</a>
				</div>

				<a id="mobile_btn" class="mobile_btn" href="#sidebar">
					<span class="bar-icon">
						<span></span>
						<span></span>
						<span></span>
					</span>
				</a>

				<div class="header-user">
					<div class="nav user-menu nav-list">

						<div class="me-auto d-flex align-items-center" id="header-search">
							<a id="toggle_btn" href="javascript:void(0);" class="btn btn-menubar me-1">
								<i class="ti ti-arrow-bar-to-left"></i>
							</a>
							<!-- Search -->
							<div class="input-group input-group-flat d-inline-flex me-1">
								<span class="input-icon-addon">
									<i class="ti ti-search"></i>
								</span>
								<input type="text" class="form-control" placeholder="Search in HRMS">
								<span class="input-group-text">
									<kbd>CTRL + / </kbd>
								</span>
							</div>
							<!-- /Search -->
							<div class="dropdown crm-dropdown">
								<a href="#" class="btn btn-menubar me-1" data-bs-toggle="dropdown">
									<i class="ti ti-layout-grid"></i>
								</a>
								<div class="dropdown-menu dropdown-lg dropdown-menu-start">
									<div class="card mb-0 border-0 shadow-none">
										<div class="card-header">
											<h4>CRM</h4>
										</div>
										<div class="card-body pb-1">		
											<div class="row">
												<div class="col-sm-6">							
													<a href="contacts.html" class="d-flex align-items-center justify-content-between p-2 crm-link mb-3">
														<span class="d-flex align-items-center me-3">
															<i class="ti ti-user-shield text-default me-2"></i>Contacts
														</span>
														<i class="ti ti-arrow-right"></i>
													</a>							
													<a href="deals-grid.html" class="d-flex align-items-center justify-content-between p-2 crm-link mb-3">
														<span class="d-flex align-items-center me-3">
															<i class="ti ti-heart-handshake text-default me-2"></i>Deals
														</span>
														<i class="ti ti-arrow-right"></i>
													</a>								
													<a href="pipeline.html" class="d-flex align-items-center justify-content-between p-2 crm-link mb-3">
														<span class="d-flex align-items-center me-3">
															<i class="ti ti-timeline-event-text text-default me-2"></i>Pipeline
														</span>
														<i class="ti ti-arrow-right"></i>
													</a>		
												</div>
												<div class="col-sm-6">							
													<a href="companies-grid.html" class="d-flex align-items-center justify-content-between p-2 crm-link mb-3">
														<span class="d-flex align-items-center me-3">
															<i class="ti ti-building text-default me-2"></i>Companies
														</span>
														<i class="ti ti-arrow-right"></i>
													</a>								
													<a href="leads-grid.html" class="d-flex align-items-center justify-content-between p-2 crm-link mb-3">
														<span class="d-flex align-items-center me-3">
															<i class="ti ti-user-check text-default me-2"></i>Leads
														</span>
														<i class="ti ti-arrow-right"></i>
													</a>								
													<a href="activity.html" class="d-flex align-items-center justify-content-between p-2 crm-link mb-3">
														<span class="d-flex align-items-center me-3">
															<i class="ti ti-activity text-default me-2"></i>Activities
														</span>
														<i class="ti ti-arrow-right"></i>
													</a>		
												</div>
											</div>		
										</div>
									</div>
								</div>
							</div>
							<a href="profile-settings.html" class="btn btn-menubar">
								<i class="ti ti-settings-cog"></i>
							</a>	
						</div>

						
						<!-- /Horizontal Single -->

						<div class="d-flex align-items-center">
							<div class="me-1">
								<a href="#" class="btn btn-menubar btnFullscreen">
									<i class="ti ti-maximize"></i>
								</a>
							</div>
							<div class="dropdown me-1">
								<a href="#" class="btn btn-menubar" data-bs-toggle="dropdown">
									<i class="ti ti-layout-grid-remove"></i>
								</a>
								<div class="dropdown-menu dropdown-menu-end">
									<div class="card mb-0 border-0 shadow-none">
										<div class="card-header">
											<h4>Applications</h4>
										</div>
										<div class="card-body">											
											<a href="calendar.html" class="d-block pb-2">
												<span class="avatar avatar-md bg-transparent-dark me-2"><i class="ti ti-calendar text-gray-9"></i></span>Calendar
											</a>										
											<a href="todo.html" class="d-block py-2">
												<span class="avatar avatar-md bg-transparent-dark me-2"><i class="ti ti-subtask text-gray-9"></i></span>To Do
											</a>										
											<a href="notes.html" class="d-block py-2">
												<span class="avatar avatar-md bg-transparent-dark me-2"><i class="ti ti-notes text-gray-9"></i></span>Notes
											</a>										
											<a href="file-manager.html" class="d-block py-2">
												<span class="avatar avatar-md bg-transparent-dark me-2"><i class="ti ti-folder text-gray-9"></i></span>File Manager
											</a>								
											<a href="kanban-view.html" class="d-block py-2">
												<span class="avatar avatar-md bg-transparent-dark me-2"><i class="ti ti-layout-kanban text-gray-9"></i></span>Kanban
											</a>								
											<a href="invoices.html" class="d-block py-2 pb-0">
												<span class="avatar avatar-md bg-transparent-dark me-2"><i class="ti ti-file-invoice text-gray-9"></i></span>Invoices
											</a>
										</div>
									</div>
								</div>
							</div>
							<div class="me-1">
								<a href="chat.html" class="btn btn-menubar position-relative">
									<i class="ti ti-brand-hipchat"></i>
									<span class="badge bg-info rounded-pill d-flex align-items-center justify-content-center header-badge">5</span>
								</a>
							</div>
							<div class="me-1">
								<a href="email.html" class="btn btn-menubar">
									<i class="ti ti-mail"></i>
								</a>
							</div>
							<div class="me-1 notification_item">
								<a href="#" class="btn btn-menubar position-relative me-1" id="notification_popup"
									data-bs-toggle="dropdown">
									<i class="ti ti-bell"></i>
									<span class="notification-status-dot"></span>
								</a>
								<div class="dropdown-menu dropdown-menu-end notification-dropdown p-4">
									<div class="d-flex align-items-center justify-content-between border-bottom p-0 pb-3 mb-3">
										<h4 class="notification-title">Notifications (2)</h4>
										<div class="d-flex align-items-center">
											<a href="#" class="text-primary fs-15 me-3 lh-1">Mark all as read</a>
											<div class="dropdown">
												<a href="javascript:void(0);" class="bg-white dropdown-toggle"
													data-bs-toggle="dropdown">
													<i class="ti ti-calendar-due me-1"></i>Today
												</a>
												<ul class="dropdown-menu mt-2 p-3">
													<li>
														<a href="javascript:void(0);" class="dropdown-item rounded-1">
															This Week
														</a>
													</li>
													<li>
														<a href="javascript:void(0);" class="dropdown-item rounded-1">
															Last Week
														</a>
													</li>
													<li>
														<a href="javascript:void(0);" class="dropdown-item rounded-1">
															Last Month
														</a>
													</li>
												</ul>
											</div>
										</div>
									</div>
									<div class="noti-content">
										<div class="d-flex flex-column">
											<div class="border-bottom mb-3 pb-3">
												<a href="activity.html">
													<div class="d-flex">
														<span class="avatar avatar-lg me-2 flex-shrink-0">
															<img src="${pageContext.request.contextPath}/assets/img/profiles/avatar-27.jpg" alt="Profile">
														</span>
														<div class="flex-grow-1">
															<p class="mb-1"><span
																	class="text-dark fw-semibold">Shawn</span>
																performance in Math is below the threshold.</p>
															<span>Just Now</span>
														</div>
													</div>
												</a>
											</div>
											<div class="border-bottom mb-3 pb-3">
												<a href="activity.html" class="pb-0">
													<div class="d-flex">
														<span class="avatar avatar-lg me-2 flex-shrink-0">
															<img src="${pageContext.request.contextPath}/assets/img/profiles/avatar-23.jpg" alt="Profile">
														</span>
														<div class="flex-grow-1">
															<p class="mb-1"><span
																	class="text-dark fw-semibold">Sylvia</span> added
																appointment on 02:00 PM</p>
															<span>10 mins ago</span>
															<div
																class="d-flex justify-content-start align-items-center mt-1">
																<span class="btn btn-light btn-sm me-2">Deny</span>
																<span class="btn btn-primary btn-sm">Approve</span>
															</div>
														</div>
													</div>
												</a>
											</div>
											<div class="border-bottom mb-3 pb-3">
												<a href="activity.html">
													<div class="d-flex">
														<span class="avatar avatar-lg me-2 flex-shrink-0">
															<img src="${pageContext.request.contextPath}/assets/img/profiles/avatar-25.jpg" alt="Profile">
														</span>
														<div class="flex-grow-1">
															<p class="mb-1">New student record <span class="text-dark fw-semibold"> George</span> is created by <span class="text-dark fw-semibold">Teressa</span></p>
															<span>2 hrs ago</span>
														</div>
													</div>
												</a>
											</div>
											<div class="border-0 mb-3 pb-0">
												<a href="activity.html">
													<div class="d-flex">
														<span class="avatar avatar-lg me-2 flex-shrink-0">
															<img src="${pageContext.request.contextPath}/assets/img/profiles/avatar-01.jpg" alt="Profile">
														</span>
														<div class="flex-grow-1">
															<p class="mb-1">A new teacher record for <span class="text-dark fw-semibold">Elisa</span> </p>
															<span>09:45 AM</span>
														</div>
													</div>
												</a>
											</div>
										</div>
									</div>
									<div class="d-flex p-0">
										<a href="#" class="btn btn-light w-100 me-2">Cancel</a>
										<a href="activity.html" class="btn btn-primary w-100">View All</a>
									</div>
								</div>
							</div>
							

<div class="dropdown profile-dropdown">

    <!-- Profile Toggle -->
    <a href="javascript:void(0);"
       class="dropdown-toggle d-flex align-items-center"
       data-bs-toggle="dropdown"
       aria-expanded="false">

        <span class="avatar avatar-sm online">
            <img src="${pageContext.request.contextPath}/assets/img/profiles/avatar-12.jpg"
                 alt="Profile"
                 class="img-fluid rounded-circle">
        </span>

        <span class="ms-2 d-none d-xl-block">
            <span class="d-block fw-semibold text-dark">
                <c:out value="${sessionScope.userName}"/>
            </span>
            <span class="d-block fs-11 text-muted">
                <c:out value="${sessionScope.role}"/>
            </span>
        </span>

        <i class="ti ti-chevron-down ms-2 fs-12"></i>
    </a>

    <!-- Profile Dropdown -->
    <div class="dropdown-menu dropdown-menu-end shadow-sm">

        <div class="card mb-0 border-0">

            <!-- User Information -->
            <div class="card-header">
                <div class="d-flex align-items-center">

                    <span class="avatar avatar-lg me-2 avatar-rounded">
                        <img src="${pageContext.request.contextPath}/assets/img/profiles/avatar-12.jpg"
                             alt="Profile">
                    </span>

                    <div>
                        <h5 class="mb-1">
                            <c:out value="${sessionScope.userName}"/>
                        </h5>

                        <p class="fs-12 text-muted mb-1">
                            <c:out value="${sessionScope.email}"/>
                        </p>

                        <span class="badge bg-success">
                            <c:out value="${sessionScope.role}"/>
                        </span>
                    </div>

                </div>
            </div>

            <!-- Menu Items -->
            <div class="card-body">

                <a class="dropdown-item d-flex align-items-center py-2"
                   href="profile.html">
                    <i class="ti ti-user-circle me-2"></i>
                    My Profile
                </a>

                <a class="dropdown-item d-flex align-items-center py-2"
                   href="profile-settings.html">
                    <i class="ti ti-settings me-2"></i>
                    Settings
                </a>

            </div>

            <!-- Logout -->
            <div class="card-footer">
                <a class="dropdown-item d-flex align-items-center py-2 text-danger"
                   href="${pageContext.request.contextPath}/logout">

                    <i class="ti ti-logout me-2"></i>
                    Logout
                </a>
            </div>

        </div>
    </div>
</div>
						</div>
					</div>
				</div>


				<!-- Mobile Menu -->
				<div class="dropdown mobile-user-menu">
					<a href="javascript:void(0);" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false"><i class="fa fa-ellipsis-v"></i></a>
					<div class="dropdown-menu dropdown-menu-end">
						<a class="dropdown-item" href="profile.html">My Profile</a>
						<a class="dropdown-item" href="profile-settings.html">Settings</a>
						<a class="dropdown-item" href="${pageContext.request.contextPath}/logout">Logout</a>
					</div>
				</div>
				<!-- /Mobile Menu -->

			</div>

		</div>
		<!-- /Header -->

		<!-- Sidebar -->
		<div class="sidebar" id="sidebar">
			<!-- Logo -->
			<div class="sidebar-logo">
				<a href="index.html" class="logo logo-normal">
					<img src="${pageContext.request.contextPath}/assets/img/logo.svg" alt="Logo">
				</a>
				<a href="index.html" class="logo-small">
					<img src="${pageContext.request.contextPath}/assets/img/logo-small.svg" alt="Logo">
				</a>
				<a href="index.html" class="dark-logo">
					<img src="${pageContext.request.contextPath}/assets/img/logo-white.svg" alt="Logo">
				</a>
			</div>
			<!-- /Logo -->
			<div class="modern-profile p-3 pb-0">
				<div class="text-center rounded bg-light p-3 mb-4 user-profile">
					<div class="avatar avatar-lg online mb-3">
						<img src="${pageContext.request.contextPath}/assets/img/profiles/avatar-02.jpg" alt="Img" class="img-fluid rounded-circle">
					</div>
					<h6 class="fs-12 fw-normal mb-1">Adrian Herman</h6>
					<p class="fs-10">System Admin</p>
				</div>
				<div class="sidebar-nav mb-3">
					<ul class="nav nav-tabs nav-tabs-solid nav-tabs-rounded nav-justified bg-transparent" role="tablist">
						<li class="nav-item"><a class="nav-link active border-0" href="#">Menu</a></li>
						<li class="nav-item"><a class="nav-link border-0" href="chat.html">Chats</a></li>
						<li class="nav-item"><a class="nav-link border-0" href="email.html">Inbox</a></li>
					</ul>
				</div>
			</div>
			<div class="sidebar-header p-3 pb-0 pt-2">
				<div class="text-center rounded bg-light p-2 mb-4 sidebar-profile d-flex align-items-center">
					<div class="avatar avatar-md onlin">
						<img src="${pageContext.request.contextPath}/assets/img/profiles/avatar-02.jpg" alt="Img" class="img-fluid rounded-circle">
					</div>
					<div class="text-start sidebar-profile-info ms-2">
						<h6 class="fs-12 fw-normal mb-1">Adrian Herman</h6>
						<p class="fs-10">System Admin</p>
					</div>
				</div>
				<div class="input-group input-group-flat d-inline-flex mb-4">
					<span class="input-icon-addon">
						<i class="ti ti-search"></i>
					</span>
					<input type="text" class="form-control" placeholder="Search in HRMS">
					<span class="input-group-text">
						<kbd>CTRL + / </kbd>
					</span>
				</div>
				<div class="d-flex align-items-center justify-content-between menu-item mb-3">
					<div class="me-3">
						<a href="calendar.html" class="btn btn-menubar">
							<i class="ti ti-layout-grid-remove"></i>
						</a>
					</div>
					<div class="me-3">
						<a href="chat.html" class="btn btn-menubar position-relative">
							<i class="ti ti-brand-hipchat"></i>
							<span class="badge bg-info rounded-pill d-flex align-items-center justify-content-center header-badge">5</span>
						</a>
					</div>
					<div class="me-3 notification-item">
						<a href="activity.html" class="btn btn-menubar position-relative me-1">
							<i class="ti ti-bell"></i>
							<span class="notification-status-dot"></span>
						</a>
					</div>
					<div class="me-0">
						<a href="email.html" class="btn btn-menubar">
							<i class="ti ti-message"></i>
						</a>
					</div>
				</div>
			</div>
			<div class="sidebar-inner slimscroll">
				<div id="sidebar-menu" class="sidebar-menu">
					<ul>
						<li class="menu-title"><span>MAIN MENU</span></li>
						<li>
							<ul>
								<li class="submenu">
									<a href="javascript:void(0);" class="active subdrop">
										<i class="ti ti-smart-home"></i>
										<span>Dashboard</span>
										<span class="badge badge-danger fs-10 fw-medium text-white p-1">Hot</span>
										<span class="menu-arrow"></span>
									</a>
									<ul>
										<li><a href="${pageContext.request.contextPath}/admin/dashboard" class="active">Admin Dashboard</a></li>
										
									</ul>
								</li>
								
						
						
						<li class="menu-title"><span>HRM</span></li>
						<li>
							<ul>
								<li class="submenu">
									<a href="javascript:void(0);">
										<i class="ti ti-users"></i><span>Employees</span>
										<span class="menu-arrow"></span>
									</a>
									<ul>
										<li><a href="${pageContext.request.contextPath}/admin/addDepartment"> Add Departments</a></li>
										<li><a href="${pageContext.request.contextPath}/admin/addDesignation">Add Designations</a></li>
										<li><a href="${pageContext.request.contextPath}/admin/addRole">Add Role</a></li>
										<li><a href="${pageContext.request.contextPath}/admin/employee-list">Employee Lists</a></li>
										<li><a href="${pageContext.request.contextPath}/admin/employee-grid">Employee Grid</a></li>
										<li><a href="${pageContext.request.contextPath}/admin/employee-details">Employee Details</a></li>
										
										
									</ul>
								</li>
								<li class="submenu">
									<a href="javascript:void(0);">
										<i class="ti ti-ticket"></i><span>Events</span>
										<span class="menu-arrow"></span>
									</a>
									<ul>
										<li><a href="${pageContext.request.contextPath}/admin/event?action=add">Add Events</a></li>
					<li><a href="${pageContext.request.contextPath}/admin/event?action=type">Add Event Type</a></li>
					<li><a href="${pageContext.request.contextPath}/admin/event?action=list">Event List</a></li>
									</ul>
								</li>
								<li class="submenu">
									<a href="javascript:void(0);">
										<i class="ti ti-ticket"></i><span>Ticket</span>
										<span class="menu-arrow"></span>
									</a>
									<ul>
										<li><a href="tickets.html">Tickets</a></li>
										<li><a href="ticket-details.html">Ticket Details</a></li>
										
									</ul>
								</li>
				
								<li class="submenu">
									<a href="javascript:void(0);">
										<i class="ti ti-school"></i><span>Performance & Goals</span>
										<span class="menu-arrow"></span>
									</a>
									<ul>
										<li><a href="tickets.html">Performance</a></li>
										<li class="submenu">
											<a href="javascript:void(0);">
												<i class="ti ti-ticket"></i><span>Goals</span>
												<span class="menu-arrow"></span>
											</a>
											<ul>
												<li><a href="tickets.html">Goal Type</a></li>
												<li><a href="ticket-details.html">Goal Tracking</a></li>
										
											</ul>
										</li>
										
									</ul>
								</li>
								<li class="submenu">
									<a href="javascript:void(0);">
										<i class="ti ti-school"></i><span>Master Documents</span>
										<span class="menu-arrow"></span>
									</a>
									<ul>
										<li class="submenu">
											<a href="javascript:void(0);">
												<i class="ti ti-ticket"></i><span>Add Master Documents</span>
												<span class="menu-arrow"></span>
											</a>
											<ul>
												<li><a href="#">Add Documents name(Admin)</a></li>
												<li><a href="#">Add Documents name(Employee)</a></li>
										
											</ul>
										</li>
										
										<li class="submenu">
											<a href="javascript:void(0);">
												<i class="ti ti-ticket"></i><span>Master Document List</span>
												<span class="menu-arrow"></span>
											</a>
											<ul>
												<li><a href="#">Admin Document List</a></li>
												<li><a href="#">Employee Document List</a></li>
										
											</ul>
										</li>
										
									</ul>
								</li>
								<li class="submenu">
									<a href="javascript:void(0);">
										<i class="ti ti-school"></i><span>Documents</span>
										<span class="menu-arrow"></span>
									</a>
									<ul>
										<li class="submenu">
											<a href="javascript:void(0);">
												<i class="ti ti-ticket"></i><span>Upload Documents</span>
												<span class="menu-arrow"></span>
											</a>
											<ul>
												<li><a href="#">Upload Documents</a></li>
												<li><a href="#">Upload Document List</a></li>
										
											</ul>
										</li>
										
										<li class="submenu">
											<a href="javascript:void(0);">
												<i class="ti ti-ticket"></i><span>Generate Letter</span>
												<span class="menu-arrow"></span>
											</a>
											<ul>
												<li><a href="#">Generate Offer Letter</a></li>
												<li><a href="#">Generate Resignation Letter</a></li>
												<li><a href="#">Generated Letter List</a></li>
										
											</ul>
										</li>
										
									</ul>
								</li>
								<li class="submenu">
									<a href="javascript:void(0);">
										<i class="ti ti-school"></i><span>Project</span>
										<span class="menu-arrow"></span>
									</a>
									<ul>
										<li><a href="${pageContext.request.contextPath}/admin/project">Project</a></li>
										<li><a href="${pageContext.request.contextPath}/admin/task?action=list">Task</a></li>
										<li><a href="${pageContext.request.contextPath}/admin/task?action=board">Task Board</a></li>
										
									</ul>
								</li>
								<li class="submenu">
									<a href="javascript:void(0);">
										<i class="ti ti-edit"></i><span>Training</span>
										<span class="menu-arrow"></span>
									</a>
									<ul>
										<li><a href="${pageContext.request.contextPath}/admin/training">Training List</a></li>
										<li><a href="${pageContext.request.contextPath}/admin/training?action=trainer">Trainers</a></li>
										<li><a href="${pageContext.request.contextPath}/admin/training?action=type">Training Type</a></li>
									</ul>
								</li>
								<li class="submenu">
									<a href="javascript:void(0);">
										<i class="ti ti-edit"></i><span>Reports</span>
										<span class="menu-arrow"></span>
									</a>
									<ul>
										<li><a href="${pageContext.request.contextPath}/admin/report?type=employee">Employee Report</a></li>
										<li><a href= "${pageContext.request.contextPath}/admin/report?type=attendance">Attendance Report</a></li>
										<li><a href= "${pageContext.request.contextPath}/admin/report?type=payslip">Payslip Report</a></li>
										<li><a href= "${pageContext.request.contextPath}/admin/report?type=project">Project Report</a></li>
										<li><a href= "${pageContext.request.contextPath}/admin/report?type=leave">Leave Report</a></li>
										<li><a href= "${pageContext.request.contextPath}/admin/report?type=task">Task Report</a></li>
										<li><a href= "${pageContext.request.contextPath}/admin/report?type=daily">Daily Report</a></li>
									</ul>
								</li>
								<li class="submenu">
									<a href="javascript:void(0);">
										<i class="ti ti-school"></i><span>Attendance</span>
										<span class="menu-arrow"></span>
									</a>
									<ul>
										<li class="submenu">
											<a href="javascript:void(0);">
												<i class="ti ti-ticket"></i><span>Leaves</span>
												<span class="menu-arrow"></span>
											</a>
											<ul>
												<li><a href="#">Add Leave Type</a></li>
												<li><a href="#">Add Leave</a></li>
												<li><a href="#">Department Leave Details</a></li>
												<li><a href="#">Leave Settings</a></li>
										
											</ul>
										</li>
										
										<li><a href="#">Attendance Admin</a></li>
										<li><a href="#">TimeSheet</a></li>
										
									</ul>
								</li>
								<li class="submenu">
									<a href="javascript:void(0);">
										<i class="ti ti-edit"></i><span>Payroll</span>
										<span class="menu-arrow"></span>
									</a>
									<ul>
										<li><a href="training.html">Add Employee Salary</a></li>
										<li><a href="trainers.html">Master Payroll</a></li>
										<li><a href="training-type.html">Employee Salary List</a></li>
										<li><a href="training.html">Generate Payslip Monthly</a></li>
										<li><a href="trainers.html">Transaction History</a></li>
										
									</ul>
								</li>
								<li>
									<a href="promotion.html">
										<i class="ti ti-speakerphone"></i><span>Promotion</span>
									</a>
								</li>
								<li>
									<a href="resignation.html">
										<i class="ti ti-external-link"></i><span>Resignation</span>
									</a>
								</li>
								<li>
									<a href="termination.html">
										<i class="ti ti-circle-x"></i><span>Termination</span>
									</a>
								</li>
								<li class="submenu">
									<a href="javascript:void(0);">
										<i class="ti ti-edit"></i><span>Help & Support</span>
										<span class="menu-arrow"></span>
									</a>
									<ul>
										<li><a href="training.html">Knowledge Base</a></li>
										<li><a href="trainers.html">Activities</a></li>
							
										
									</ul>
								</li>
							</ul>
						</li>
						
					</ul>
				</div>
			</div>
		</div>
		<!-- /Sidebar -->
		
		<!-- Page Wrapper -->
<div class="page-wrapper">
    <div class="content">
        <jsp:doBody/>
    </div>

    <div class="footer d-sm-flex align-items-center justify-content-between border-top bg-white p-3">
        <p class="mb-0">2014 - 2025 &copy; SmartHR.</p>
        <p>Designed &amp; Developed By <a href="javascript:void(0);" class="text-primary">Dreams</a></p>
    </div>
</div>
<!-- /Page Wrapper -->
</div>
<!-- /Main Wrapper -->

<!-- jQuery -->
	<script src="${pageContext.request.contextPath}/assets/js/jquery-3.7.1.min.js"></script>

	<!-- Bootstrap Core JS -->
	<script src="${pageContext.request.contextPath}/assets/js/bootstrap.bundle.min.js"></script>

	<!-- Feather Icon JS -->
	<script src="${pageContext.request.contextPath}/assets/js/feather.min.js"></script>

	<!-- Slimscroll JS -->
	<script src="${pageContext.request.contextPath}/assets/js/jquery.slimscroll.min.js"></script>

	<!-- Chart JS -->
	<script src="${pageContext.request.contextPath}/assets/plugins/apexchart/apexcharts.min.js"></script>
	<script src="${pageContext.request.contextPath}/assets/plugins/apexchart/chart-data.js"></script>

	<!-- Chart JS -->
	<script src="${pageContext.request.contextPath}/assets/plugins/chartjs/chart.min.js"></script>
	<script src="${pageContext.request.contextPath}/assets/plugins/chartjs/chart-data.js"></script>

	<!-- Datetimepicker JS -->
	<script src="${pageContext.request.contextPath}/assets/js/moment.js"></script>
	<script src="${pageContext.request.contextPath}/assets/js/bootstrap-datetimepicker.min.js"></script>

	<!-- Daterangepikcer JS -->
	<script src="${pageContext.request.contextPath}/assets/plugins/daterangepicker/daterangepicker.js"></script>

	<!-- Summernote JS -->
	<script src="${pageContext.request.contextPath}/assets/plugins/summernote/summernote-lite.min.js"></script>

	<!-- Bootstrap Tagsinput JS -->
	<script src="${pageContext.request.contextPath}/assets/plugins/bootstrap-tagsinput/bootstrap-tagsinput.js"></script>

	<!-- Select2 JS -->
	<script src="${pageContext.request.contextPath}/assets/plugins/select2/js/select2.min.js"></script>

	<!-- Datatable JS -->
	<script src="${pageContext.request.contextPath}/assets/js/jquery.dataTables.min.js"></script>
	<script src="${pageContext.request.contextPath}/assets/js/dataTables.bootstrap5.min.js"></script>

	<!-- Color Picker JS -->
	<script src="${pageContext.request.contextPath}/assets/plugins/@simonwep/pickr/pickr.es5.min.js"></script>

	<!-- Custom JS -->
	<script src="${pageContext.request.contextPath}/assets/js/todo.js"></script>
	<script src="${pageContext.request.contextPath}/assets/js/theme-colorpicker.js"></script>
	<script>
    if (window.jQuery) {
        jQuery.each(['datetimepicker', 'theiaStickySidebar'], function (i, name) {
            if (!jQuery.fn[name]) {
                console.warn(name + ' plugin is not loaded');
                jQuery.fn[name] = function () { return this; };
            }
        });
    }
</script>
	<script src="${pageContext.request.contextPath}/assets/js/script.js"></script>
   

</body>
</html>