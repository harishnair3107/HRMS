<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<layout:layout>
    <!-- Breadcrumb -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto mb-2">
            <h2 class="mb-1">Projects</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="${pageContext.request.contextPath}/admin/projects?action=list"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">Employee</li>
                    <li class="breadcrumb-item active" aria-current="page">Projects List</li>
                </ol>
            </nav>
        </div>
        <div class="d-flex my-xl-auto right-content align-items-center flex-wrap">
            <div class="me-2 mb-2">
                <ul class="nav nav-pills d-flex align-items-center border bg-white rounded p-1 me-2 icon-list" role="tablist">
                    <li class="nav-item" role="presentation">
                        <a href="#project_list_tab" data-bs-toggle="tab" class="btn btn-icon btn-sm active me-1" role="tab" aria-selected="true">
                            <i class="ti ti-list-tree"></i>
                        </a>
                    </li>
                    <li class="nav-item" role="presentation">
                        <a href="#project_grid_tab" data-bs-toggle="tab" class="btn btn-icon btn-sm" role="tab" aria-selected="false">
                            <i class="ti ti-layout-grid"></i>
                        </a>
                    </li>
                </ul>
            </div>
            <div class="me-2 mb-2">
                <div class="dropdown">
                    <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                        <i class="ti ti-file-export me-1"></i>Export
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end p-3">
                        <li>
                            <a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="window.print()"><i class="ti ti-file-type-pdf me-1"></i>Export as PDF</a>
                        </li>
                        <li>
                            <a href="javascript:void(0);" class="dropdown-item rounded-1"><i class="ti ti-file-type-xls me-1"></i>Export as Excel</a>
                        </li>
                    </ul>
                </div>
            </div>
            <div class="mb-2">
                <a href="#" data-bs-toggle="modal" data-bs-target="#add_project" class="btn btn-primary d-flex align-items-center">
                    <i class="ti ti-circle-plus me-2"></i>Add Project
                </a>
            </div>
        </div>
    </div>
    <!-- /Breadcrumb -->

    <div class="tab-content">
        <!-- TAB 1: PROJECT LIST VIEW -->
        <div class="tab-pane fade show active" id="project_list_tab" role="tabpanel">
            <div class="card">
                <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">
                    <h5>Project List</h5>
                    <div class="d-flex my-xl-auto right-content align-items-center flex-wrap row-gap-3">
                        <div class="dropdown me-3">
                            <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                                Select Status
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end p-3">
                                <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(5).search('').draw();">All</a></li>
                                <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(5).search('^Active$', true, false).draw();">Active</a></li>
                                <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('.datatable').DataTable().column(5).search('^Inactive$', true, false).draw();">Inactive</a></li>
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
                                    <th>Project Id</th>
                                    <th>Project Name</th>
                                    <th>Team Members</th>
                                    <th>Deadline</th>
                                    <th>Priority</th>
                                    <th>Status</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="p" items="${projectList}">
                                    <tr>
                                        <td>${p.projectId}</td>
                                        <td>
                                            <h6 class="fw-medium"><a href="javascript:void(0);">${p.projectName}</a></h6>
                                        </td>
                                        <td>
                                            <div class="avatar-list-stacked avatar-group-sm">
                                                <span class="avatar avatar-rounded">
                                                    <img class="border border-white" src="${pageContext.request.contextPath}/assets/img/profiles/avatar-02.jpg" alt="img">
                                                </span>
                                                <span class="avatar avatar-rounded">
                                                    <img class="border border-white" src="${pageContext.request.contextPath}/assets/img/profiles/avatar-03.jpg" alt="img">
                                                </span>
                                                <span class="avatar avatar-rounded">
                                                    <img class="border border-white" src="${pageContext.request.contextPath}/assets/img/profiles/avatar-05.jpg" alt="img">
                                                </span>
                                            </div>
                                        </td>
                                        <td><fmt:formatDate value="${p.endDate}" pattern="yyyy-MM-dd"/></td>
                                        <td>
                                            <span class="badge badge-xs ${p.priority == 'High' ? 'badge-soft-danger' : (p.priority == 'Medium' ? 'badge-soft-warning' : 'badge-soft-success')}">
                                                <i class="ti ti-point-filled me-1"></i>${p.priority}
                                            </span>
                                        </td>
                                        <td>
                                            <span class="badge ${p.status == 'Active' ? 'badge-success' : 'badge-danger'} d-inline-flex align-items-center badge-xs">
                                                <i class="ti ti-point-filled me-1"></i>${p.status}
                                            </span>
                                        </td>
                                        <td>
                                            <div class="action-icon d-inline-flex">
                                                <a href="#" class="me-2" data-bs-toggle="modal" data-bs-target="#edit_project_${p.projectId}"><i class="ti ti-edit"></i></a>
                                                <a href="${pageContext.request.contextPath}/admin/project?action=delete&id=${p.projectId}"><i class="ti ti-trash"></i></a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
        <!-- /TAB 1: PROJECT LIST VIEW -->
        <!-- TAB 2: PROJECT GRID VIEW -->
        <div class="tab-pane fade" id="project_grid_tab" role="tabpanel">
            <div class="card mb-3">
                <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">
                    <h5>Project Grid</h5>
                    <div class="d-flex my-xl-auto right-content align-items-center flex-wrap row-gap-3">
                        <div class="dropdown me-3">
                            <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                                Select Status
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end p-3">
                                <li><a href="javascript:void(0);" class="dropdown-item rounded-1">Active</a></li>
                                <li><a href="javascript:void(0);" class="dropdown-item rounded-1">Inactive</a></li>
                            </ul>
                        </div>
                        <div class="dropdown">
                            <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                                Sort By : Last 7 Days
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end p-3">
                                <li><a href="javascript:void(0);" class="dropdown-item rounded-1">Recently Added</a></li>
                                <li><a href="javascript:void(0);" class="dropdown-item rounded-1">Ascending</a></li>
                                <li><a href="javascript:void(0);" class="dropdown-item rounded-1">Descending</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row">
                <c:forEach var="p" items="${projectList}">
                    <div class="col-xxl-3 col-lg-4 col-md-6">
                        <div class="card">
                            <div class="card-body">
                                <div class="d-flex align-items-center justify-content-between mb-2">
                                    <h6><a href="javascript:void(0);">${p.projectName}</a></h6>
                                    <div class="dropdown">
                                        <a href="javascript:void(0);" class="d-inline-flex align-items-center" data-bs-toggle="dropdown" aria-expanded="false">
                                            <i class="ti ti-dots-vertical"></i>
                                        </a>
                                        <ul class="dropdown-menu dropdown-menu-end p-3">
                                            <li>
                                                <a href="javascript:void(0);" class="dropdown-item rounded-1" data-bs-toggle="modal" data-bs-target="#edit_project_${p.projectId}">
                                                    <i class="ti ti-edit me-2"></i>Edit
                                                </a>
                                            </li>
                                            <li>
                                                <a href="${pageContext.request.contextPath}/admin/project?action=delete&id=${p.projectId}" class="dropdown-item rounded-1">
                                                    <i class="ti ti-trash me-1"></i>Delete
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="mb-3 pb-3 border-bottom">
                                    <p class="text-truncate line-clamb-3 mb-0">${p.description}</p>
                                </div>
                                <div class="d-flex align-items-center justify-content-between mb-3 pb-3 border-bottom">
                                    <div class="d-flex align-items-center file-name-icon">
                                        <a href="javascript:void(0);" class="avatar avatar-sm avatar-rounded flex-shrink-0">
                                            <img src="${pageContext.request.contextPath}/assets/img/profiles/avatar-02.jpg" class="img-fluid" alt="img">
                                        </a>
                                        <div class="ms-2">
                                            <h6 class="fw-normal fs-12"><a href="javascript:void(0);">${not empty p.managerName ? p.managerName : p.clientName}</a></h6>
                                            <span class="fs-12 fw-normal">Project Leader</span>
                                        </div>
                                    </div>
                                    <div class="d-flex align-items-center">
                                        <div>
                                            <span class="fs-12 fw-normal">Deadline</span>
                                            <p class="mb-0 fs-12"><fmt:formatDate value="${p.endDate}" pattern="dd-MM-yyyy"/></p>
                                        </div>
                                    </div>
                                </div>
                                <div class="d-flex align-items-center justify-content-between">
                                    <div class="d-flex align-items-center">
                                        <span class="avatar avatar-sm avatar-rounded bg-success-transparent flex-shrink-0 me-2">
                                            <i class="ti ti-checklist text-success fs-16"></i>
                                        </span>
                                        <p class="mb-0"><small>Tasks : </small><span class="text-dark">0/0</span></p>
                                    </div>
                                    <div class="avatar-list-stacked avatar-group-sm">
                                        <span class="avatar avatar-rounded">
                                            <img class="border border-white" src="${pageContext.request.contextPath}/assets/img/profiles/avatar-02.jpg" alt="img">
                                        </span>
                                        <span class="avatar avatar-rounded">
                                            <img class="border border-white" src="${pageContext.request.contextPath}/assets/img/profiles/avatar-03.jpg" alt="img">
                                        </span>
                                        <span class="avatar avatar-rounded">
                                            <img class="border border-white" src="${pageContext.request.contextPath}/assets/img/profiles/avatar-05.jpg" alt="img">
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
        <!-- /TAB 2: PROJECT GRID VIEW -->
    </div>
            <!-- Add Project Modal -->
    <div class="modal fade" id="add_project">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Add Project</h4>
                    <button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close">
                        <i class="ti ti-x"></i>
                    </button>
                </div>
                <form action="${pageContext.request.contextPath}/admin/project" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="action" value="add">
                    <div class="modal-body pb-0">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Project Name</label>
                                <input type="text" name="projectName" class="form-control" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Client Name</label>
                                <input type="text" name="clientName" class="form-control" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Start Date</label>
                                <input type="date" name="startDate" class="form-control" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">End Date</label>
                                <input type="date" name="endDate" class="form-control" required>
                            </div>
                            <div class="col-md-3 mb-3">
                                <label class="form-label">Priority</label>
                                <select name="priority" class="select">
                                    <option value="High">High</option>
                                    <option value="Medium" selected>Medium</option>
                                    <option value="Low">Low</option>
                                </select>
                            </div>
                            <div class="col-md-3 mb-3">
                                <label class="form-label">Project Value</label>
                                <input type="number" step="0.01" name="projectValue" class="form-control" value="0">
                            </div>
                            <div class="col-md-3 mb-3">
                                <label class="form-label">Price Type</label>
                                <select name="priceType" class="select">
                                    <option value="INR">INR (₹)</option>
                                    <option value="USD" selected>USD ($)</option>
                                    <option value="EUR">EUR (€)</option>
                                    <option value="GBP">GBP (£)</option>
                                    <option value="AED">AED</option>
                                </select>
                            </div>
                            <div class="col-md-3 mb-3">
                                <label class="form-label">Status</label>
                                <select name="status" class="select">
                                    <option value="Active" selected>Active</option>
                                    <option value="Inactive">Inactive</option>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Team Members</label>
                                <select name="teamMembers" class="select2" multiple="multiple">
                           <c:forEach var="u" items="${userList}">
                                        <option value="${u.userId}">${u.firstName} ${u.lastName}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Manager Name</label>
                                <select name="managerName" class="select">
                                    <c:forEach var="u" items="${userList}">
                                        <option value="${u.firstName} ${u.lastName}">${u.firstName} ${u.lastName}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Upload Project Logo</label>
                                <input type="file" name="projectLogo" class="form-control">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Upload File</label>
                                <input type="file" name="projectFile" class="form-control">
                            </div>
                            <div class="col-md-12 mb-3">
                                <label class="form-label">Description</label>
                                <textarea name="description" class="form-control" rows="3"></textarea>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-light me-2" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary">Save</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
            <!-- Edit Project Modals -->
    <c:forEach var="p" items="${projectList}">
        <fmt:formatDate value="${p.startDate}" pattern="yyyy-MM-dd" var="sDateEdit"/>
        <fmt:formatDate value="${p.endDate}" pattern="yyyy-MM-dd" var="eDateEdit"/>
        <div class="modal fade" id="edit_project_${p.projectId}">
            <div class="modal-dialog modal-dialog-centered modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h4 class="modal-title">Edit Project</h4>
                        <button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close">
                            <i class="ti ti-x"></i>
                        </button>
                    </div>
                    <form action="${pageContext.request.contextPath}/admin/project" method="post" enctype="multipart/form-data">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="projectId" value="${p.projectId}">
                        <div class="modal-body pb-0">
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Project Name</label>
                                    <input type="text" name="projectName" value="${p.projectName}" class="form-control" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Client Name</label>
                                    <input type="text" name="clientName" value="${p.clientName}" class="form-control" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Start Date</label>
                                    <input type="date" name="startDate" value="${sDateEdit}" class="form-control" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">End Date</label>
                                    <input type="date" name="endDate" value="${eDateEdit}" class="form-control" required>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <label class="form-label">Priority</label>
                                    <select name="priority" class="select">
                                        <option value="High" ${p.priority == 'High' ? 'selected' : ''}>High</option>
                                        <option value="Medium" ${p.priority == 'Medium' ? 'selected' : ''}>Medium</option>
                                        <option value="Low" ${p.priority == 'Low' ? 'selected' : ''}>Low</option>
                                    </select>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <label class="form-label">Project Value</label>
                                    <input type="number" step="0.01" name="projectValue" value="${p.projectValue}" class="form-control">
                                </div>
                                <div class="col-md-3 mb-3">
                                    <label class="form-label">Price Type</label>
                                    <select name="priceType" class="select">
                                        <option value="INR" ${p.priceType == 'INR' ? 'selected' : ''}>INR</option>
                                        <option value="USD" ${p.priceType == 'USD' ? 'selected' : ''}>USD</option>
                                        <option value="EUR" ${p.priceType == 'EUR' ? 'selected' : ''}>EUR</option>
                                        <option value="GBP" ${p.priceType == 'GBP' ? 'selected' : ''}>GBP</option>
                                        <option value="AED" ${p.priceType == 'AED' ? 'selected' : ''}>AED</option>
                                    </select>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <label class="form-label">Status</label>
                                    <select name="status" class="select">
                                        <option value="Active" ${p.status == 'Active' ? 'selected' : ''}>Active</option>
                                        <option value="Inactive" ${p.status == 'Inactive' ? 'selected' : ''}>Inactive</option>
                                    </select>
                                </div>
                                <div class="col-md-12 mb-3">
                                    <label class="form-label">Manager Name</label>
                                    <input type="text" name="managerName" value="${p.managerName}" class="form-control">
                                </div>
                                <div class="col-md-12 mb-3">
                                    <label class="form-label">Description</label>
                                    <textarea name="description" class="form-control" rows="3">${p.description}</textarea>
                                </div>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-light me-2" data-bs-dismiss="modal">Cancel</button>
                            <button type="submit" class="btn btn-primary">Save</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </c:forEach>
</layout:layout>
        