<%@ tag language="java" pageEncoding="UTF-8" body-content="scriptless" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee | Pulse360 HRMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/plugins/tabler-icons/tabler-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/plugins/fontawesome/css/fontawesome.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/plugins/fontawesome/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="main-wrapper">

    <!-- HEADER -->
    <div class="header">
        <div class="main-header">
            <div class="header-left">
                <a href="${pageContext.request.contextPath}/employee/dashboard" class="logo logo-normal">
                    <span style="font-size:25px;font-weight:800;color:#222;">Pulse<span style="color:#f47721;">360</span></span>
                </a>
            </div>

            <a id="mobile_btn" class="mobile_btn" href="#sidebar">
                <span class="bar-icon"><span></span><span></span><span></span></span>
            </a>

            <div class="header-user">
                <div class="nav user-menu nav-list">
                    <div class="me-auto d-flex align-items-center" id="header-search">
                        <a id="toggle_btn" href="javascript:void(0);" class="btn btn-menubar me-1">
                            <i class="ti ti-arrow-bar-to-left"></i>
                        </a>
                        <div class="input-group input-group-flat d-inline-flex me-1">
                            <span class="input-icon-addon"><i class="ti ti-search"></i></span>
                            <input type="text" class="form-control" placeholder="Search in Pulse360">
                            <span class="input-group-text"><kbd>CTRL + /</kbd></span>
                        </div>
                    </div>

                    <div class="d-flex align-items-center">
                        <div class="me-1">
                            <a href="javascript:void(0);" class="btn btn-menubar btnFullscreen" title="Fullscreen">
                                <i class="ti ti-maximize"></i>
                            </a>
                        </div>
                        <div class="me-1">
                            <a href="javascript:void(0);" class="btn btn-menubar" title="Settings">
                                <i class="ti ti-settings"></i>
                            </a>
                        </div>
                        <div class="me-1 notification_item">
                            <a href="javascript:void(0);" class="btn btn-menubar position-relative" title="Notifications">
                                <i class="ti ti-bell"></i>
                            </a>
                        </div>
                        <div class="dropdown profile-dropdown">
                            <a href="javascript:void(0);" class="dropdown-toggle d-flex align-items-center"
                               data-bs-toggle="dropdown" aria-expanded="false">
                                <span class="avatar avatar-sm online">
                                    <img src="${pageContext.request.contextPath}/assets/img/profiles/avatar-12.jpg"
                                         alt="Employee" class="img-fluid rounded-circle">
                                </span>
                            </a>
                            <div class="dropdown-menu dropdown-menu-end">
                                <div class="card mb-0">
                                    <div class="card-header">
                                        <h6 class="mb-0">Employee</h6>
                                        <small>Employee Account</small>
                                    </div>
                                    <div class="card-body">
                                        <a class="dropdown-item" href="${pageContext.request.contextPath}/employee/profile">
                                            <i class="ti ti-user me-2"></i>My Profile
                                        </a>
                                    </div>
                                    <div class="card-footer">
                                        <a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout">
                                            <i class="ti ti-logout me-2"></i>Logout
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="dropdown mobile-user-menu">
                <a href="javascript:void(0);" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                    <i class="fa fa-ellipsis-v"></i>
                </a>
                <div class="dropdown-menu dropdown-menu-end">
                    <a class="dropdown-item" href="${pageContext.request.contextPath}/employee/profile">My Profile</a>
                    <a class="dropdown-item" href="${pageContext.request.contextPath}/logout">Logout</a>
                </div>
            </div>
        </div>
    </div>
    <!-- /HEADER -->

    <!-- EMPLOYEE SIDEBAR -->
    <div class="sidebar" id="sidebar">
        <div class="sidebar-logo">
            <a href="${pageContext.request.contextPath}/employee/dashboard" class="logo logo-normal">
                <span style="font-size:25px;font-weight:800;color:#222;">Pulse<span style="color:#f47721;">360</span></span>
            </a>
        </div>

        <div class="sidebar-inner slimscroll">
            <div id="sidebar-menu" class="sidebar-menu">
                <ul>
                    <li class="menu-title"><span>MAIN MENU</span></li>

                    <li>
                        <a href="${pageContext.request.contextPath}/employee/dashboard">
                            <i class="ti ti-layout-dashboard"></i><span>Dashboard</span>
                            <span class="badge badge-danger ms-auto">Hot</span>
                        </a>
                    </li>

                    <li class="submenu">
                        <a href="javascript:void(0);">
                            <i class="ti ti-users"></i><span>Employees</span><span class="menu-arrow"></span>
                        </a>
                        <ul>
                            <li><a href="${pageContext.request.contextPath}/employee/profile">User Profile</a></li>
                        </ul>
                    </li>

                    <li class="submenu">
                        <a href="javascript:void(0);">
                            <i class="ti ti-calendar-check"></i><span>Attendance</span><span class="menu-arrow"></span>
                        </a>
                        <ul>
                             <li class="submenu">
		                        <a href="javascript:void(0);">
		                            <i class="ti ti-users"></i><span>Leaves</span><span class="menu-arrow"></span>
		                        </a>
		                        <ul>
		                            <li><a href="${pageContext.request.contextPath}/employee/profile">Apply Leave</a></li>
		                            <li><a href="${pageContext.request.contextPath}/employee/profile">Leave Details</a></li>
		                        </ul>
		                    </li>
                            <li><a href="${pageContext.request.contextPath}/employee/attendance">Attendance (Employee)</a></li>
                            <li><a href="${pageContext.request.contextPath}/employee/timesheet">Timesheet</a></li>
                        </ul>
                    </li>

                    <li class="submenu">
                        <a href="javascript:void(0);">
                            <i class="ti ti-wallet"></i><span>Payroll</span><span class="menu-arrow"></span>
                        </a>
                        <ul>
                            <li><a href="${pageContext.request.contextPath}/employee/payslip">Payslip</a></li>
                        </ul>
                    </li>

                    <li class="submenu">
                        <a href="javascript:void(0);">
                            <i class="ti ti-calendar-event"></i><span>Calendar</span><span class="menu-arrow"></span>
                        </a>
                        <ul>
                            <li><a href="${pageContext.request.contextPath}/employee/events">Events</a></li>
                        </ul>
                    </li>

                    <li class="submenu">
                        <a href="javascript:void(0);">
                            <i class="ti ti-chart-bar"></i><span>Performance</span><span class="menu-arrow"></span>
                        </a>
                        <ul>
                            <li><a href="${pageContext.request.contextPath}/employee/performance-review">Performance Review</a></li>
                        </ul>
                    </li>

                    <li class="submenu">
                        <a href="javascript:void(0);">
                            <i class="ti ti-file-text"></i><span>Documents</span><span class="menu-arrow"></span>
                        </a>
                        <ul>
                            <li><a href="${pageContext.request.contextPath}/employee/company-letters">Company Letters</a></li>
                            <li><a href="${pageContext.request.contextPath}/employee/my-documents">My Document</a></li>
                            <li><a href="${pageContext.request.contextPath}/employee/upload-document">Upload Document</a></li>
                        </ul>
                    </li>

                    <li class="submenu">
                        <a href="javascript:void(0);">
                            <i class="ti ti-help-circle"></i><span>Help &amp; Supports</span><span class="menu-arrow"></span>
                        </a>
                        <ul>
                            <li><a href="${pageContext.request.contextPath}/employee/knowledge-base">Knowledge Base</a></li>
                            <li><a href="${pageContext.request.contextPath}/employee/activities">Activities</a></li>
                        </ul>
                    </li>

                    <li class="submenu">
                        <a href="javascript:void(0);">
                            <i class="ti ti-ticket"></i><span>Tickets</span><span class="menu-arrow"></span>
                        </a>
                        <ul>
                            <li><a href="${pageContext.request.contextPath}/employee/tickets">Tickets</a></li>
                            <li><a href="${pageContext.request.contextPath}/employee/ticket-details">Ticket Details</a></li>
                        </ul>
                    </li>

                    <li class="mt-3">
                        <a href="${pageContext.request.contextPath}/logout">
                            <i class="ti ti-logout"></i><span>Logout</span>
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </div>
    <!-- /EMPLOYEE SIDEBAR -->

    <!-- EMPTY CONTENT AREA: page JSP content is inserted here -->
    <div class="page-wrapper">
        <div class="content">
            <jsp:doBody/>
        </div>
    </div>

</div>

<script src="${pageContext.request.contextPath}/assets/js/jquery-3.7.1.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/feather.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/jquery.slimscroll.min.js"></script>
<script>
    // Keeps script.js from crashing when a plugin it calls is not loaded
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
