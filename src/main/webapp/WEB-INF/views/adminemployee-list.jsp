<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>



<layout:layout>



    <!-- Error Message -->

    <c:if test="${not empty sessionScope.errorMessage}">

        <div class="alert alert-danger alert-dismissible fade show m-3" role="alert">

            <c:out value="${sessionScope.errorMessage}" />

            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>

        </div>

        <c:remove var="errorMessage" scope="session"/>

    </c:if>



    <!-- Breadcrumb / Page Header -->

    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">

        <div class="my-auto mb-2">

            <h2 class="mb-1">Employees</h2>

            <nav>

                <ol class="breadcrumb mb-0">

                    <li class="breadcrumb-item">Employee</li>

                    <li class="breadcrumb-item active">Employee List</li>

                </ol>

            </nav>

        </div>



        <div class="d-flex align-items-center">

            <a href="#" data-bs-toggle="modal" data-bs-target="#add_employee"

               class="btn btn-primary d-flex align-items-center">

                <i class="ti ti-circle-plus me-2"></i>Add Employee

            </a>

        </div>

    </div>



    <!-- Statistics -->

    <div class="row">



        <div class="col-lg-3 col-md-6 d-flex">

            <div class="card flex-fill">

                <div class="card-body d-flex align-items-center">

                    <span class="avatar avatar-lg bg-dark rounded-circle">

                        <i class="ti ti-users"></i>

                    </span>

                    <div class="ms-2">

                        <p class="fs-12 fw-medium mb-1">Total Employees</p>

                        <h4>${totalEmployees}</h4>

                    </div>

                </div>

            </div>

        </div>



        <div class="col-lg-3 col-md-6 d-flex">

            <div class="card flex-fill">

                <div class="card-body d-flex align-items-center">

                    <span class="avatar avatar-lg bg-success rounded-circle">

                        <i class="ti ti-user-check"></i>

                    </span>

                    <div class="ms-2">

                        <p class="fs-12 fw-medium mb-1">Active Employees</p>

                        <h4>${activeEmployees}</h4>

                    </div>

                </div>

            </div>

        </div>



        <div class="col-lg-3 col-md-6 d-flex">

            <div class="card flex-fill">

                <div class="card-body d-flex align-items-center">

                    <span class="avatar avatar-lg bg-danger rounded-circle">

                        <i class="ti ti-user-x"></i>

                    </span>

                    <div class="ms-2">

                        <p class="fs-12 fw-medium mb-1">Inactive Employees</p>

                        <h4>${inactiveEmployees}</h4>

                    </div>

                </div>

            </div>

        </div>



        <div class="col-lg-3 col-md-6 d-flex">

            <div class="card flex-fill">

                <div class="card-body d-flex align-items-center">

                    <span class="avatar avatar-lg bg-info rounded-circle">

                        <i class="ti ti-user-plus"></i>

                    </span>

                    <div class="ms-2">

                        <p class="fs-12 fw-medium mb-1">New Joiners (7 Days)</p>

                        <h4>${newJoiners}</h4>

                    </div>

                </div>

            </div>

        </div>



    </div>



    <!-- Employee List -->

    <div class="card">



        <div class="card-header">

            <h5>Employee List</h5>

        </div>



        <!-- Filters -->

        <div class="card-body border-bottom">



            <form action="${pageContext.request.contextPath}/admin/employee-list"

                  method="get">



                <div class="row align-items-end">



                    <div class="col-md-3 mb-3">

                        <label class="form-label">From Date</label>

                        <input type="date"

                               name="fromDate"

                               class="form-control"

                               value="${fromDate}">

                    </div>



                    <div class="col-md-3 mb-3">

                        <label class="form-label">To Date</label>

                        <input type="date"

                               name="toDate"

                               class="form-control"

                               value="${toDate}">

                    </div>



                    <div class="col-md-2 mb-3">

                        <label class="form-label">Designation</label>

                        <select name="designation" class="form-select">

                            <option value="">All Designations</option>



                            <c:forEach var="des" items="${designations}">

                                <option value="${des}"

                                    ${selectedDesignation == des ? 'selected' : ''}>

                                    <c:out value="${des}"/>

                                </option>

                            </c:forEach>

                        </select>

                    </div>



                    <div class="col-md-2 mb-3">

                        <label class="form-label">Status</label>

                        <select name="status" class="form-select">

                            <option value="" ${selectedStatus == '' ? 'selected' : ''}>

                                All

                            </option>

                            <option value="Active" ${selectedStatus == 'Active' ? 'selected' : ''}>

                                Active

                            </option>

                            <option value="Inactive" ${selectedStatus == 'Inactive' ? 'selected' : ''}>

                                Inactive

                            </option>

                        </select>

                    </div>



                    <div class="col-md-2 mb-3">

                        <label class="form-label">Sort By</label>

                        <select name="sort" class="form-select">

                            <option value="desc" ${selectedSort == 'desc' ? 'selected' : ''}>

                                Newest First

                            </option>

                            <option value="asc" ${selectedSort == 'asc' ? 'selected' : ''}>

                                Name A-Z

                            </option>

                            <option value="last7" ${selectedSort == 'last7' ? 'selected' : ''}>

                                Last 7 Days

                            </option>

                        </select>

                    </div>



                    <div class="col-md-12 mb-2">

                        <button type="submit" class="btn btn-primary me-2">

                            <i class="ti ti-filter me-1"></i>Apply Filters

                        </button>



                        <a href="${pageContext.request.contextPath}/admin/employee-list"

                           class="btn btn-light">

                            Reset

                        </a>

                    </div>



                </div>

            </form>

        </div>



        <!-- Employee Table -->

        <div class="card-body p-0">



            <div class="table-responsive">

                <table class="table">

                    <thead class="thead-light">

                        <tr>

                            <th>Emp ID</th>

                            <th>Name</th>

                            <th>Email</th>

                            <th>Phone</th>

                            <th>Designation</th>

                            <th>Joining Date</th>

                            <th>Status</th>

                            <th>Actions</th>

                        </tr>

                    </thead>



                    <tbody>



                        <c:forEach var="emp" items="${employees}">

                            <tr>



                                <td>

                                    <c:out value="${emp.employeeId}"/>

                                </td>



                                <td>

                                    <div>

                                        <p class="text-dark mb-0">

                                            <c:out value="${emp.employeeName}"/>

                                        </p>

                                        <span class="fs-12">

                                            <c:out value="${emp.department}"/>

                                        </span>

                                    </div>

                                </td>



                                <td>

                                    <c:out value="${emp.email}"/>

                                </td>



                                <td>

                                    <c:out value="${emp.phone}"/>

                                </td>



                                <td>

                                    <c:out value="${emp.designation}"/>

                                </td>



                                <td>

                                    <c:out value="${emp.joiningDate}"/>

                                </td>



                                <!-- Status Toggle -->

                                <td>

                                    <form action="${pageContext.request.contextPath}/employee-status"

                                          method="post"

                                          class="m-0">



                                        <input type="hidden"

                                               name="employeeId"

                                               value="${emp.employeeId}">



                                        <input type="hidden"

                                               name="page"

                                               value="${currentPage}">



                                        <input type="hidden" name="fromDate" value="${fromDate}">

                                        <input type="hidden" name="toDate" value="${toDate}">

                                        <input type="hidden" name="designation" value="${selectedDesignation}">

                                        <input type="hidden" name="status" value="${selectedStatus}">

                                        <input type="hidden" name="sort" value="${selectedSort}">



                                        <c:choose>

                                            <c:when test="${emp.status == 'Active'}">

                                                <button type="submit"

                                                        class="badge badge-success badge-xs border-0"

                                                        style="cursor:pointer"

                                                        title="Click to deactivate">

                                                    <i class="ti ti-point-filled me-1"></i>

                                                    Active

                                                </button>

                                            </c:when>



                                            <c:otherwise>

                                                <button type="submit"

                                                        class="badge badge-danger badge-xs border-0"

                                                        style="cursor:pointer"

                                                        title="Click to activate">

                                                    <i class="ti ti-point-filled me-1"></i>

                                                    Inactive

                                                </button>

                                            </c:otherwise>

                                        </c:choose>

                                    </form>

                                </td>



                                <td>

                                    <div class="action-icon d-inline-flex">

                                        <a href="#" class="me-2 edit-employee-btn" title="Edit Employee"
                                           data-bs-toggle="modal" data-bs-target="#edit_employee"
                                           data-id="${emp.employeeId}"
                                           data-name="${emp.employeeName}"
                                           data-email="${emp.email}"
                                           data-phone="${emp.phone}"
                                           data-department="${emp.department}"
                                           data-designation="${emp.designation}"
                                           data-joining-date="${emp.joiningDate}"
                                           data-status="${emp.status}">
                                            <i class="ti ti-edit"></i>
                                        </a>



                                        <a href="#" title="Delete">

                                            <i class="ti ti-trash"></i>

                                        </a>

                                    </div>

                                </td>



                            </tr>

                        </c:forEach>



                        <c:if test="${empty employees}">

                            <tr>

                                <td colspan="8" class="text-center py-4">

                                    No employees found.

                                </td>

                            </tr>

                        </c:if>



                    </tbody>

                </table>

            </div>



            <!-- Pagination -->

            <div class="d-flex justify-content-between align-items-center p-3">



                <div>

                    Showing ${startEntry} - ${endEntry}

                    of ${totalEmployees} entries

                </div>



                <nav>

                    <ul class="pagination mb-0">



                        <c:if test="${currentPage > 1}">

                            <li class="page-item">

                                <c:url var="previousUrl" value="/admin/employee-list">

                                    <c:param name="page" value="${currentPage - 1}"/>

                                    <c:param name="fromDate" value="${fromDate}"/>

                                    <c:param name="toDate" value="${toDate}"/>

                                    <c:param name="designation" value="${selectedDesignation}"/>

                                    <c:param name="status" value="${selectedStatus}"/>

                                    <c:param name="sort" value="${selectedSort}"/>

                                </c:url>



                                <a class="page-link"

                                   href="${previousUrl}">

                                    Previous

                                </a>

                            </li>

                        </c:if>



                        <c:forEach begin="1" end="${totalPages}" var="p">

                            <li class="page-item ${p == currentPage ? 'active' : ''}">



                                <c:url var="pageUrl" value="/admin/employee-list">

                                    <c:param name="page" value="${p}"/>

                                    <c:param name="fromDate" value="${fromDate}"/>

                                    <c:param name="toDate" value="${toDate}"/>

                                    <c:param name="designation" value="${selectedDesignation}"/>

                                    <c:param name="status" value="${selectedStatus}"/>

                                    <c:param name="sort" value="${selectedSort}"/>

                                </c:url>



                                <a class="page-link"

                                   href="${pageUrl}">

                                    ${p}

                                </a>

                            </li>

                        </c:forEach>



                        <c:if test="${currentPage < totalPages}">

                            <li class="page-item">



                                <c:url var="nextUrl" value="/admin/employee-list">

                                    <c:param name="page" value="${currentPage + 1}"/>

                                    <c:param name="fromDate" value="${fromDate}"/>

                                    <c:param name="toDate" value="${toDate}"/>

                                    <c:param name="designation" value="${selectedDesignation}"/>

                                    <c:param name="status" value="${selectedStatus}"/>

                                    <c:param name="sort" value="${selectedSort}"/>

                                </c:url>



                                <a class="page-link"

                                   href="${nextUrl}">

                                    Next

                                </a>

                            </li>

                        </c:if>



                    </ul>

                </nav>

            </div>



        </div>

    </div>



    <!-- Add Employee Modal -->

    <div class="modal fade" id="add_employee">

        <div class="modal-dialog modal-dialog-centered modal-lg">

            <div class="modal-content">



                <div class="modal-header">

                    <h4 class="modal-title">Add New Employee</h4>

                    <button type="button" class="btn-close"

                            data-bs-dismiss="modal"></button>

                </div>



                <form action="${pageContext.request.contextPath}/add-employee"

                      method="post"

                      enctype="multipart/form-data"

                      id="addEmployeeForm">



                    <div class="modal-body">

                        <div class="row">



                            <div class="col-md-6 mb-3">

                                <label class="form-label">First Name</label>

                                <input type="text" name="firstName"

                                       class="form-control" required>

                            </div>



                            <div class="col-md-6 mb-3">

                                <label class="form-label">Last Name</label>

                                <input type="text" name="lastName"

                                       class="form-control">

                            </div>



                            <div class="col-md-6 mb-3">

                                <label class="form-label">Joining Date</label>

                                <input type="date" name="joiningDate"

                                       class="form-control" required>

                            </div>



                            <div class="col-md-6 mb-3">

                                <label class="form-label">Email</label>

                                <input type="email" name="email"

                                       class="form-control" required>

                            </div>



                            <div class="col-md-6 mb-3">

                                <label class="form-label">Password</label>

                                <input type="password" name="password"

                                       class="form-control" required>

                            </div>



                            <div class="col-md-6 mb-3">

                                <label class="form-label">Confirm Password</label>

                                <input type="password" name="confirmPassword"

                                       class="form-control" required>

                            </div>



                            <div class="col-md-6 mb-3">

                                <label class="form-label">Phone Number</label>

                                <input type="text" name="phoneNumber"

                                       class="form-control" required>

                            </div>



                            <div class="col-md-6 mb-3">

                                <label class="form-label">Profile Image</label>

                                <input type="file" name="profileImage"

                                       class="form-control" accept="image/*">

                            </div>



                            <div class="col-md-6 mb-3">

                                <label class="form-label">Department</label>

                                <select class="form-select"

                                        id="department"

                                        name="departmentId"

                                        required>

                                    <option value="">Select Department</option>

                                </select>

                            </div>



                            <div class="col-md-6 mb-3">

                                <label class="form-label">Designation</label>

                                <select class="form-select"

                                        id="designation"

                                        name="designationId"

                                        required disabled>

                                    <option value="">Select Department First</option>

                                </select>

                            </div>



                            <div class="col-md-12 mb-3">

                                <label class="form-label">About Employee</label>

                                <textarea name="aboutEmployee"

                                          class="form-control"

                                          rows="3"></textarea>

                            </div>



                        </div>

                    </div>



                    <div class="modal-footer">

                        <button type="button" class="btn btn-light"

                                data-bs-dismiss="modal">

                            Cancel

                        </button>



                        <button type="submit" class="btn btn-primary">

                            Save Employee

                        </button>

                    </div>



                </form>

            </div>

        </div>

    </div>




    <!-- Edit Employee Modal (restored) -->
    <div class="modal fade" id="edit_employee" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <div class="d-flex align-items-center">
                        <h4 class="modal-title me-2">Edit Employee</h4>
                        <span class="text-muted" id="editEmployeeIdLabel"></span>
                    </div>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <!-- Connect this form to your update servlet when its URL is confirmed. -->
                <form id="editEmployeeForm" action="#" method="post">
                    <div class="modal-body">
                        <input type="hidden" name="employeeId" id="editEmployeeId">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="editEmployeeName" class="form-label">Employee Name</label>
                                <input type="text" class="form-control" id="editEmployeeName" name="employeeName">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="editEmployeeEmail" class="form-label">Email</label>
                                <input type="email" class="form-control" id="editEmployeeEmail" name="email">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="editEmployeePhone" class="form-label">Phone Number</label>
                                <input type="text" class="form-control" id="editEmployeePhone" name="phoneNumber">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="editEmployeeDepartment" class="form-label">Department</label>
                                <select class="form-select" id="editEmployeeDepartment" name="departmentId" required>
                                    <option value="">Select Department</option>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="editEmployeeDesignation" class="form-label">Designation</label>
                                <select class="form-select" id="editEmployeeDesignation" name="designationId" required disabled>
                                    <option value="">Select Department First</option>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="editEmployeeJoiningDate" class="form-label">Joining Date</label>
                                <input type="text" class="form-control" id="editEmployeeJoiningDate" name="joiningDate" readonly>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="editEmployeeStatus" class="form-label">Status</label>
                                <input type="text" class="form-control" id="editEmployeeStatus" name="status" readonly>
                            </div>
                            <div class="col-md-12 mb-3">
                                <label for="editEmployeeAbout" class="form-label">About Employee</label>
                                <textarea class="form-control" id="editEmployeeAbout" name="aboutEmployee" rows="3"></textarea>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                        <button type="button" class="btn btn-primary" disabled title="Connect your update servlet to enable saving">Save Changes</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
    document.addEventListener('DOMContentLoaded', function () {
        const $ = window.jQuery;
        if (!$) return;

        const contextPath = "${pageContext.request.contextPath}";

        function loadDesignations($desigSelect, departmentId, selectedDesigName) {
            $desigSelect.empty();

            if (!departmentId) {
                $desigSelect.append($("<option>", {
                    value: "",
                    text: "Select Department First"
                })).prop("disabled", true);
                return;
            }

            $desigSelect.append($("<option>", {
                value: "",
                text: "Loading designations..."
            })).prop("disabled", true);

            $.ajax({
                url: contextPath + "/designations",
                type: "GET",
                data: { departmentId: departmentId },
                dataType: "json",
                success: function (designations) {
                    $desigSelect.empty().append($("<option>", {
                        value: "",
                        text: "Select Designation"
                    }));

                    if (!designations || designations.length === 0) {
                        $desigSelect.empty().append($("<option>", {
                            value: "",
                            text: "No designations available"
                        })).prop("disabled", true);
                        return;
                    }

                    let matchedId = "";
                    const targetName = (selectedDesigName || "").trim().toLowerCase();

                    $.each(designations, function (_, designation) {
                        $desigSelect.append($("<option>", {
                            value: designation.designationId,
                            text: designation.name
                        }));
                        if (targetName && (designation.name || "").trim().toLowerCase() === targetName) {
                            matchedId = String(designation.designationId);
                        }
                    });

                    $desigSelect.prop("disabled", false);
                    if (matchedId) {
                        $desigSelect.val(matchedId);
                    }
                },
                error: function () {
                    $desigSelect.empty().append($("<option>", {
                        value: "",
                        text: "Failed to load designations"
                    })).prop("disabled", true);
                }
            });
        }

        function loadDepartments($deptSelect, $desigSelect, selectedDeptName, selectedDesigName) {
            $deptSelect.empty().append($("<option>", {
                value: "",
                text: "Loading departments..."
            }));

            $desigSelect.empty().append($("<option>", {
                value: "",
                text: "Select Department First"
            })).prop("disabled", true);

            $.ajax({
                url: contextPath + "/departments",
                type: "GET",
                dataType: "json",
                success: function (departments) {
                    $deptSelect.empty().append($("<option>", {
                        value: "",
                        text: "Select Department"
                    }));

                    if (!departments || departments.length === 0) {
                        $deptSelect.empty().append($("<option>", {
                            value: "",
                            text: "No active departments available"
                        }));
                        return;
                    }

                    let matchedDeptId = "";
                    const targetName = (selectedDeptName || "").trim().toLowerCase();

                    $.each(departments, function (_, department) {
                        $deptSelect.append($("<option>", {
                            value: department.departmentId,
                            text: department.name
                        }));
                        if (targetName && (department.name || "").trim().toLowerCase() === targetName) {
                            matchedDeptId = String(department.departmentId);
                        }
                    });

                    if (matchedDeptId) {
                        $deptSelect.val(matchedDeptId);
                        loadDesignations($desigSelect, matchedDeptId, selectedDesigName);
                    }
                },
                error: function () {
                    $deptSelect.empty().append($("<option>", {
                        value: "",
                        text: "Failed to load departments"
                    }));
                }
            });
        }

        // Insert Modal: load departments on open & designations on department change
        const $addDept = $("#department");
        const $addDesig = $("#designation");

        $("#add_employee").on("show.bs.modal", function () {
            $("#addEmployeeForm")[0].reset();
            loadDepartments($addDept, $addDesig, null, null);
        });

        $addDept.on("change", function () {
            loadDesignations($addDesig, $(this).val(), null);
        });

        // Edit Modal: populate fields and load departments & designations on open
        const $editModal = $("#edit_employee");
        const $editDept = $("#editEmployeeDepartment");
        const $editDesig = $("#editEmployeeDesignation");

        $editModal.on("show.bs.modal", function (event) {
            const $btn = $(event.relatedTarget);
            if (!$btn.length) return;

            $("#editEmployeeId").val($btn.data("id") || "");
            $("#editEmployeeIdLabel").text("Employee ID: " + ($btn.data("id") || ""));
            $("#editEmployeeName").val($btn.data("name") || "");
            $("#editEmployeeEmail").val($btn.data("email") || "");
            $("#editEmployeePhone").val($btn.data("phone") || "");
            $("#editEmployeeJoiningDate").val($btn.data("joiningDate") || "");
            $("#editEmployeeStatus").val($btn.data("status") || "");
            $("#editEmployeeAbout").val("");

            loadDepartments(
                $editDept,
                $editDesig,
                $btn.data("department") || "",
                $btn.data("designation") || ""
            );
        });

        $editDept.on("change", function () {
            loadDesignations($editDesig, $(this).val(), null);
        });
    });
    </script>

</layout:layout>
