<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<layout:layout>
	
		<!-- Page Wrapper -->
		<div class="page-wrapper">
			<div class="content">

				<!-- Breadcrumb -->
				<div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
					<div class="my-auto mb-2">
						<h2 class="mb-1">Departments</h2>
						<nav>
							<ol class="breadcrumb mb-0">
								<li class="breadcrumb-item">
									<a href="index.html"><i class="ti ti-smart-home"></i></a>
								</li>
								<li class="breadcrumb-item">
									Employee
								</li>
								<li class="breadcrumb-item active" aria-current="page">Departments</li>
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
										<a href="javascript:void(0);" class="dropdown-item rounded-1"><i class="ti ti-file-type-pdf me-1"></i>Export as PDF</a>
									</li>
									<li>
										<a href="javascript:void(0);" class="dropdown-item rounded-1"><i class="ti ti-file-type-xls me-1"></i>Export as Excel </a>
									</li>
								</ul>
							</div>
						</div>
						<div class="mb-2">
							<a href="#" data-bs-toggle="modal" data-bs-target="#add_department" class="btn btn-primary d-flex align-items-center"><i class="ti ti-circle-plus me-2"></i>Add Department</a>
						</div>
						<div class="head-icons ms-2">
							<a href="javascript:void(0);" class="" data-bs-toggle="tooltip" data-bs-placement="top" data-bs-original-title="Collapse" id="collapse-header">
								<i class="ti ti-chevrons-up"></i>
							</a>
						</div>
					</div>
				</div>
				<!-- /Breadcrumb -->

				<!-- Performance Indicator list -->
				<div class="card">
					<div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">
						<h5>Department List</h5>
						<div class="d-flex my-xl-auto right-content align-items-center flex-wrap row-gap-3">
							<div class="dropdown me-3">
								<a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
									Status
								</a>
								<ul class="dropdown-menu  dropdown-menu-end p-3">
									<li>
										<a href="javascript:void(0);" class="dropdown-item rounded-1">Active</a>
									</li>
									<li>
										<a href="javascript:void(0);" class="dropdown-item rounded-1">Inactive</a>
									</li>
								</ul>
							</div>
							<div class="dropdown">
								<a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
									Sort By : Last 7 Days
								</a>
								<ul class="dropdown-menu  dropdown-menu-end p-3">
									<li>
										<a href="javascript:void(0);" class="dropdown-item rounded-1">Recently Added</a>
									</li>
									<li>
										<a href="javascript:void(0);" class="dropdown-item rounded-1">Ascending</a>
									</li>
									<li>
										<a href="javascript:void(0);" class="dropdown-item rounded-1">Desending</a>
									</li>
									<li>
										<a href="javascript:void(0);" class="dropdown-item rounded-1">Last Month</a>
									</li>
									<li>
										<a href="javascript:void(0);" class="dropdown-item rounded-1">Last 7 Days</a>
									</li>
								</ul>
							</div>
						</div>
					</div>
					<div class="card-body p-0">
						<div class="custom-datatable-filter table-responsive">
							<table class="table datatable">
								<thead class="thead-light">
									<tr>
										<th class="no-sort">
											<div class="form-check form-check-md">
												<input class="form-check-input" type="checkbox" id="select-all">
											</div>
										</th>
										<th>Department </th>
										<th>No of Employees</th>
										<th>Status</th>
										<th></th>
									</tr>
								</thead>
								<tbody>

								    <c:choose>
								
								        <c:when test="${not empty departments}">
								
								            <c:forEach var="department" items="${departments}">
								
								                <tr>
								
								                    <td>
								                        <div class="form-check form-check-md">
								                            <input class="form-check-input"
								                                   type="checkbox"
								                                   value="${department.departmentId}">
								                        </div>
								                    </td>
								
								                    <td>
								                        <h6 class="fw-medium">
								                            ${department.name}
								                        </h6>
								                    </td>
								
								                    <td>
								                        ${department.employeeCount}
								                    </td>
								
								                    <td>
								                        <c:choose>
								
								                            <c:when test="${department.status eq 'Active'}">
								                                <span class="badge badge-success d-inline-flex align-items-center badge-xs">
								                                    <i class="ti ti-point-filled me-1"></i>
								                                    Active
								                                </span>
								                            </c:when>
								
								                            <c:otherwise>
								                                <span class="badge badge-danger d-inline-flex align-items-center badge-xs">
								                                    <i class="ti ti-point-filled me-1"></i>
								                                    Inactive
								                                </span>
								                            </c:otherwise>
								
								                        </c:choose>
								                    </td>
								
								                    <td>
								                        <div class="action-icon d-inline-flex">
								
								                            <a href="#"
								                               class="me-2"
								                               title="Edit">
								                                <i class="ti ti-edit"></i>
								                            </a>
								
								                            <a href="javascript:void(0);"
								                               title="Delete">
								                                <i class="ti ti-trash"></i>
								                            </a>
								
								                        </div>
								                    </td>
								
								                </tr>
								
								            </c:forEach>
								
								        </c:when>
								
								        <c:otherwise>
								
								            <tr>
								                <td colspan="5" class="text-center">
								                    No departments found.
								                </td>
								            </tr>
								
								        </c:otherwise>
								
								    </c:choose>
								
								</tbody>
							</table>
						</div>
					</div>
				</div>
				<!-- /Performance Indicator list -->

			</div>

			

		</div>
		<!-- /Page Wrapper -->

		<!-- Add Department -->
		<div class="modal fade" id="add_department">
			<div class="modal-dialog modal-dialog-centered modal-md">
				<div class="modal-content">
					<div class="modal-header">
						<h4 class="modal-title">Add Department</h4>
						<button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close">
							<i class="ti ti-x"></i>
						</button>
					</div>
					<form action="${pageContext.request.contextPath}/admin/addDepartment"
							      method="post">
							
							    <div class="modal-body pb-0">
							        <div class="row">
							
							            <!-- Department Name -->
							            <div class="col-md-12">
							                <div class="mb-3">
							                    <label class="form-label">Department Name</label>
							
							                    <input type="text"
							                           name="departmentName"
							                           class="form-control"
							                           placeholder="Enter department name"
							                           maxlength="100"
							                           required>
							                </div>
							            </div>
							
							            <!-- Status -->
							            <div class="col-md-12">
							                <div class="mb-3">
							                    <label class="form-label">Status</label>
							
							                    <select name="status"
							                            class="form-select"
							                            required>
							
							                        <option value="">Select Status</option>
							                        <option value="Active">Active</option>
							                        <option value="Inactive">Inactive</option>
							
							                    </select>
							                </div>
							            </div>
							
							        </div>
							    </div>
							
							    <div class="modal-footer">
							        <button type="button"
							                class="btn btn-light me-2"
							                data-bs-dismiss="modal">
							            Cancel
							        </button>
							
							        <button type="submit" class="btn btn-primary">
							            Add Department
							        </button>
							    </div>
							
							</form>
				</div>
			</div>
							<c:if test="${param.success == '1'}">
				    <div class="alert alert-success">
				        Department added successfully!
				    </div>
				</c:if>
				
				<c:if test="${not empty errorMessage}">
				    <div class="alert alert-danger">
				        <c:out value="${errorMessage}"/>
				    </div>
				</c:if>
		</div>
		<!-- /Add Department -->

		<!-- Edit Department -->
		<div class="modal fade" id="edit_department">
			<div class="modal-dialog modal-dialog-centered modal-md">
				<div class="modal-content">
					<div class="modal-header">
						<h4 class="modal-title">Edit Department</h4>
						<button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close">
							<i class="ti ti-x"></i>
						</button>
					</div>
					<form action="departments.html">
						<div class="modal-body pb-0">
							<div class="row">
								<div class="col-md-12">
									<div class="mb-3">
										<label class="form-label">Department Name</label>
										<input type="text" class="form-control" value="Finance">
									</div>	
								</div>
								<div class="col-md-12">
									<div class="mb-3">
										<label class="form-label">Status</label>
										<select class="select">
											<option>Select</option>
											<option selected>Active</option>
											<option>Inactive</option>
										</select>
									</div>
								</div>
							</div>
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-light me-2" data-bs-dismiss="modal">Cancel</button>
							<button type="submit" class="btn btn-primary">Save Department</button>
						</div>
					</form>
				</div>
			</div>
		</div>
		<!-- /Edit Department -->

		<!-- Delete Modal -->
		<div class="modal fade" id="delete_modal">
			<div class="modal-dialog modal-dialog-centered">
				<div class="modal-content">
					<div class="modal-body text-center">
						<span class="avatar avatar-xl bg-transparent-danger text-danger mb-3">
							<i class="ti ti-trash-x fs-36"></i>
						</span>
						<h4 class="mb-1">Confirm Delete</h4>
						<p class="mb-3">You want to delete all the marked items, this cant be undone once you delete.</p>
						<div class="d-flex justify-content-center">
							<a href="javascript:void(0);" class="btn btn-light me-3" data-bs-dismiss="modal">Cancel</a>
							<a href="departments.html" class="btn btn-danger">Yes, Delete</a>
						</div>
					</div>
				</div>
			</div>
		</div>
		<!-- /Delete Modal -->
		<div class="modal fade" id="delete_modal">
			<div class="modal-dialog modal-dialog-centered">
				<div class="modal-content">
					<div class="modal-body text-center">
						<span class="avatar avatar-xl bg-transparent-danger text-danger mb-3">
							<i class="ti ti-trash-x fs-36"></i>
						</span>
						<h4 class="mb-1">Confirm Delete</h4>
						<p class="mb-3">You want to delete all the marked items, this cant be undone once you delete.</p>
						<div class="d-flex justify-content-center">
							<a href="javascript:void(0);" class="btn btn-light me-3" data-bs-dismiss="modal">Cancel</a>
							<a href="designations.html" class="btn btn-danger">Yes, Delete</a>
						</div>
					</div>
				</div>
			</div>
		</div>
	
</layout:layout>