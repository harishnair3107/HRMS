<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="ui" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<ui:layout>
    <!-- Breadcrumb -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto mb-2">
            <h2 class="mb-1">Tasks</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="${pageContext.request.contextPath}/admin/task?action=list"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">Employee</li>
                    <li class="breadcrumb-item active" aria-current="page">Tasks</li>
                </ol>
            </nav>
        </div>
        <div class="mb-2">
            <a href="#" data-bs-toggle="modal" data-bs-target="#add_task" class="btn btn-primary d-flex align-items-center">
                <i class="ti ti-circle-plus me-2"></i>Add Task
            </a>
        </div>
    </div>
    <!-- /Breadcrumb -->

    <!-- Priority Filter Bar & Date Box -->
    <div class="d-flex justify-content-between align-items-center flex-wrap row-gap-3 mb-4">
        <div class="d-flex align-items-center bg-white border rounded p-2">
            <h6 class="me-3 mb-0">Priority</h6>
            <ul class="nav nav-pills nav-pills-solid" role="tablist">
                <li class="nav-item me-1">
                    <a class="nav-link active py-1 px-3" data-bs-toggle="tab" href="#prio_All" role="tab">All</a>
                </li>
                <li class="nav-item me-1">
                    <a class="nav-link py-1 px-3" data-bs-toggle="tab" href="#prio_High" role="tab">High</a>
                </li>
                <li class="nav-item me-1">
                    <a class="nav-link py-1 px-3" data-bs-toggle="tab" href="#prio_Medium" role="tab">Medium</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link py-1 px-3" data-bs-toggle="tab" href="#prio_Low" role="tab">Low</a>
                </li>
            </ul>
        </div>
        <div class="d-flex align-items-center">
            <div class="input-icon-end position-relative">
                <input type="text" class="form-control datetimepicker" placeholder="dd-mm-yyyy">
                <span class="input-icon-addon"><i class="ti ti-calendar text-gray-7"></i></span>
            </div>
        </div>
    </div>
    <!-- 4 Working Priority Tabs -->
    <div class="tab-content">
        <c:forEach var="prioTab" items="All,High,Medium,Low">
            <div class="tab-pane fade ${prioTab == 'All' ? 'show active' : ''}" id="prio_${prioTab}" role="tabpanel">
                <c:forEach var="proj" items="${projectList}">
                    <c:set var="totalT" value="0" />
                    <c:set var="doneT" value="0" />
                    <c:forEach var="tk" items="${taskList}">
                        <c:if test="${tk.projectId == proj.projectId && (prioTab == 'All' || tk.priority == prioTab)}">
                            <c:set var="totalT" value="${totalT + 1}" />
                            <c:if test="${tk.status == 'Completed'}">
                                <c:set var="doneT" value="${doneT + 1}" />
                            </c:if>
                        </c:if>
                    </c:forEach>
                    <c:set var="pct" value="${totalT > 0 ? (doneT * 100) / totalT : 0}" />

                    <div class="row mb-3">
                        <!-- Left Project Card -->
                        <div class="col-xl-5">
                            <div class="card">
                                <div class="card-body">
                                    <div class="d-flex align-items-center pb-3 mb-3 border-bottom">
                                        <span class="avatar avatar-xl me-3">
                                            <img src="${not empty proj.logoPath ? proj.logoPath : pageContext.request.contextPath.concat('/assets/img/social/project-01.svg')}" alt="Img" onerror="this.src='${pageContext.request.contextPath}/assets/img/social/project-01.svg'">
                                        </span>
                                        <div>
                                            <h6>${proj.projectName}</h6>
                                            <div class="d-flex align-items-center">
                                                <span class="mb-0 fs-13">${totalT} tasks</span>
                                                <span class="mx-1"><i class="ti ti-point-filled text-primary"></i></span>
                                                <span class="fs-13">${doneT} Completed</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-6">
                                            <div class="mb-3">
                                                <span class="mb-1 d-block fs-13">Deadline</span>
                                                <p class="text-dark fw-medium mb-1">Due on: <fmt:formatDate value="${proj.endDate}" pattern="dd MMM yyyy"/></p>
                                                <span class="badge badge-light text-dark border">${proj.priceType}</span>
                                            </div>
                                        </div>
                                        <div class="col-sm-6">
                                            <div class="mb-3">
                                                <span class="mb-1 d-block fs-13">Value</span>
                                                <p class="text-dark fw-medium">${proj.priceType} ${proj.projectValue}</p>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="bg-light p-2 rounded">
                                        <div class="row align-items-center">
                                            <div class="col-6">
                                                <span class="fw-medium d-flex align-items-center text-warning">
                                                    <i class="ti ti-clock text-primary me-2"></i>Total ${totalT * 48} Hrs
                                                </span>
                                            </div>
                                            <div class="col-6">
                                                <div>
                                                    <div class="d-flex align-items-center justify-content-between mb-1">
                                                        <small class="text-dark"><fmt:formatNumber value="${pct}" maxFractionDigits="0"/>% Completed</small>
                                                    </div>
                                                    <div class="progress progress-xs flex-grow-1">
                                                        <div class="progress-bar bg-info rounded" role="progressbar" style="width: ${pct}%;"></div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                            <!-- Right Tasks Card -->
                        <div class="col-xl-7">
                            <div class="card">
                                <div class="card-body">
                                    <h5 class="mb-3">${proj.projectName}</h5>
                                    <div class="bg-light p-3 rounded mb-3">
                                        <div class="d-flex align-items-center justify-content-between mb-1">
                                            <span class="fs-13">Tasks Done</span>
                                            <span class="fs-13"><fmt:formatNumber value="${pct}" maxFractionDigits="0"/>%</span>
                                        </div>
                                        <h5 class="mb-2">${doneT}/${totalT}</h5>
                                        <div class="progress progress-xs flex-grow-1">
                                            <div class="progress-bar bg-primary rounded" role="progressbar" style="width: ${pct}%;"></div>
                                        </div>
                                    </div>

                                    <div class="collapse show" id="projTasks_${prioTab}_${proj.projectId}">
                                        <c:forEach var="t" items="${taskList}">
                                            <c:if test="${t.projectId == proj.projectId && (prioTab == 'All' || t.priority == prioTab)}">
                                                <div class="list-group-item border rounded p-3 mb-2">
                                                    <div class="row align-items-center row-gap-2">
                                                        <div class="col-md-7">
                                                            <div class="todo-inbox-check d-flex align-items-center">
                                                                <span class="me-2"><i class="ti ti-grid-dots text-dark"></i></span>
                                                                <h6 class="fw-medium mb-0 me-2">${t.title}</h6>
                                                                <span class="badge ${t.priority == 'High' ? 'badge-soft-danger' : (t.priority == 'Medium' ? 'badge-soft-warning' : 'badge-soft-success')}">
                                                                    <i class="ti ti-point-filled me-1"></i>${t.priority}
                                                                </span>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-5">
                                                            <div class="d-flex align-items-center justify-content-md-end flex-wrap row-gap-2">
                                                                <span class="me-2 fs-12"><fmt:formatDate value="${t.deadline}" pattern="dd MMM yyyy"/></span>
                                                                <span class="badge ${t.status == 'Completed' ? 'badge-soft-success' : 'badge-soft-purple'} d-inline-flex align-items-center me-2">
                                                                    <i class="ti ti-point-filled me-1"></i>${t.status}
                                                                </span>
                                                                <a href="${pageContext.request.contextPath}/admin/task?action=delete&id=${t.taskId}" class="text-danger">
                                                                    <i class="ti ti-trash"></i>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </c:if>
                                        </c:forEach>
                                    </div>

                                    <div class="d-flex align-items-center justify-content-between pt-3 mt-2 border-top">
                                        <div class="d-flex align-items-center fs-13">
                                            <i class="ti ti-folder text-warning me-1"></i>
                                            <span class="fw-medium text-dark me-2">${proj.projectName}</span>
                                            <i class="ti ti-calendar me-1"></i>
                                            <span><fmt:formatDate value="${proj.endDate}" pattern="dd MMM yyyy"/></span>
                                        </div>
                                        <div class="d-flex align-items-center gap-2">
                                            <span class="badge badge-info">${totalT} tasks</span>
                                            <a href="#projTasks_${prioTab}_${proj.projectId}" data-bs-toggle="collapse" class="btn btn-sm btn-soft-danger py-0 px-2">
                                                <i class="ti ti-eye"></i>
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:forEach>
    </div>
        <!-- Add New Task Modal -->
    <div class="modal fade" id="add_task">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Add New Task</h4>
                    <button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close">
                        <i class="ti ti-x"></i>
                    </button>
                </div>
                <form action="${pageContext.request.contextPath}/admin/task" method="post" enctype="multipart/form-data">
                      <input type="hidden" name="action" value="add">
    					<input type="hidden" name="redirectPage" value="list">
                    
                    <div class="modal-body pb-0">
                        <div class="row">
                            <div class="col-12 mb-3">
                                <label class="form-label">Title</label>
                                <input type="text" name="title" class="form-control" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Due Date</label>
                                <input type="date" name="deadline" class="form-control" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Select Project</label>
                                <select name="projectId" class="select" required>
                                    <c:forEach var="p" items="${projectList}">
                                        <option value="${p.projectId}">${p.projectName}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Team Members</label>
                                <select name="taskMembers" class="select2" multiple="multiple">
                                    <c:forEach var="u" items="${userList}">
                                        <option value="${u.userId}">${u.firstName} ${u.lastName}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Status</label>
                                <select name="status" class="select">
                                    <option value="Pending">Pending</option>
                                    <option value="Inprogress">Inprogress</option>
                                    <option value="Onhold">Onhold</option>
                                    <option value="Completed">Completed</option>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Priority</label>
                                <select name="priority" class="select">
                                    <option value="High">High</option>
                                    <option value="Medium" selected>Medium</option>
                                    <option value="Low">Low</option>
                                </select>
                            </div>
                            <div class="col-12 mb-3">
                                <label class="form-label">Description</label>
                                <textarea name="description" class="form-control" rows="3"></textarea>
                            </div>
                            <div class="col-12 mb-3">
                                <label class="form-label">Upload Attachment</label>
                                <input type="file" name="attachment" class="form-control">
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-light me-2" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary">Add New Task</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</ui:layout>
    