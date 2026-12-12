<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="ui" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<ui:layout>
    <!-- Breadcrumb -->
    <div id="boardTopBar" class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto mb-2">
            <h2 class="mb-1">Task Board</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="${pageContext.request.contextPath}/admin/project?action=list"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">Projects</li>
                    <li class="breadcrumb-item active" aria-current="page">Task Board</li>
                </ol>
            </nav>
        </div>
        <div class="d-flex my-xl-auto right-content align-items-center flex-wrap">
            <div class="dropdown me-2 mb-2">
                <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                    <i class="ti ti-file-export me-2"></i>Export
                </a>
                <ul class="dropdown-menu dropdown-menu-end p-3">
                    <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="window.print()"><i class="ti ti-file-type-pdf me-1"></i>Export as PDF</a></li>
                    <li><a href="javascript:void(0);" class="dropdown-item rounded-1"><i class="ti ti-file-type-xls me-1"></i>Export as Excel</a></li>
                </ul>
            </div>
            <div class="mb-2">
                <a href="javascript:void(0);" class="btn btn-primary d-inline-flex align-items-center"
                   onclick="$('#boardTopBar, #boardMainContainer').addClass('d-none'); $('#fullPageAddTaskForm').removeClass('d-none'); $('#fpTeamMembers').select2({ width: '100%' });">
                    <i class="ti ti-circle-plus me-1"></i>Add New Board
                </a>
            </div>
        </div>
    </div>
    <!-- /Breadcrumb -->

    <!-- Main Kanban Board List -->
    <div id="boardMainContainer">
        <c:forEach var="proj" items="${projectList}">
            <c:set var="tot" value="0" />
            <c:set var="pen" value="0" />
            <c:set var="cmp" value="0" />
            <c:forEach var="tk" items="${taskList}">
                <c:if test="${tk.projectId == proj.projectId}">
                    <c:set var="tot" value="${tot + 1}" />
                    <c:if test="${tk.status == 'Pending'}"><c:set var="pen" value="${pen + 1}" /></c:if>
                    <c:if test="${tk.status == 'Completed'}"><c:set var="cmp" value="${cmp + 1}" /></c:if>
                </c:if>
            </c:forEach>

            <div class="card mb-4" id="projCard_${proj.projectId}">
                <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">
                    <h4>${proj.projectName}</h4>
                    <div class="d-flex align-items-center flex-wrap row-gap-3">
                        <div class="d-flex align-items-center me-3">
                            <p class="mb-0 me-3 pe-3 border-end fs-14">Total Task : <span class="text-dark">${tot}</span></p>
                            <p class="mb-0 me-3 pe-3 border-end fs-14">Pending : <span class="text-dark">${pen}</span></p>
                            <p class="mb-0 fs-14">Completed : <span class="text-dark">${cmp}</span></p>
                        </div>
                        <div class="input-icon-start position-relative">
                            <span class="input-icon-addon"><i class="ti ti-search"></i></span>
                            <input type="text" class="form-control" placeholder="Search Task" onkeyup="var v=$(this).val().toLowerCase(); $('#projCard_${proj.projectId} .kanban-card').each(function(){ $(this).toggle($(this).text().toLowerCase().indexOf(v) > -1); });">
                        </div>
                    </div>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-lg-6">
                            <div class="d-flex align-items-center flex-wrap row-gap-3 mb-3">
                                <h6 class="me-2 mb-0">Priority</h6>
                                <ul class="nav nav-pills border d-inline-flex p-1 rounded bg-light todo-tabs" role="tablist">
                                    <li class="nav-item" role="presentation">
                                        <button class="nav-link btn btn-sm btn-icon py-1 px-2 d-flex align-items-center justify-content-center w-auto active" data-bs-toggle="tab" data-bs-target="#tb_${proj.projectId}_All" type="button" role="tab">All</button>
                                    </li>
                                    <li class="nav-item" role="presentation">
                                        <button class="nav-link btn btn-sm btn-icon py-1 px-2 d-flex align-items-center justify-content-center w-auto" data-bs-toggle="tab" data-bs-target="#tb_${proj.projectId}_High" type="button" role="tab">High</button>
                                    </li>
                                    <li class="nav-item" role="presentation">
                                        <button class="nav-link btn btn-sm btn-icon py-1 px-2 d-flex align-items-center justify-content-center w-auto" data-bs-toggle="tab" data-bs-target="#tb_${proj.projectId}_Medium" type="button" role="tab">Medium</button>
                                    </li>
                                    <li class="nav-item" role="presentation">
                                        <button class="nav-link btn btn-sm btn-icon py-1 px-2 d-flex align-items-center justify-content-center w-auto" data-bs-toggle="tab" data-bs-target="#tb_${proj.projectId}_Low" type="button" role="tab">Low</button>
                                    </li>
                                </ul>
                            </div>
                        </div>
                        <div class="col-lg-6">
                            <div class="d-flex align-items-center justify-content-lg-end flex-wrap row-gap-3 mb-3">
                                <div class="dropdown">
                                    <a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
                                        Select Status
                                    </a>
                                    <ul class="dropdown-menu dropdown-menu-end p-3">
                                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('#projCard_${proj.projectId} .project-status > div').show();">All Status</a></li>
                                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('#projCard_${proj.projectId} .project-status > div').hide().filter(':contains(Pending)').show();">Pending</a></li>
                                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('#projCard_${proj.projectId} .project-status > div').hide().filter(':contains(Inprogress)').show();">Inprogress</a></li>
                                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('#projCard_${proj.projectId} .project-status > div').hide().filter(':contains(Onhold)').show();">Onhold</a></li>
                                        <li><a href="javascript:void(0);" class="dropdown-item rounded-1" onclick="$('#projCard_${proj.projectId} .project-status > div').hide().filter(':contains(Completed)').show();">Completed</a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="tab-content">
                        <c:forEach var="pTab" items="All,High,Medium,Low">
                            <div class="tab-pane fade ${pTab == 'All' ? 'show active' : ''}" id="tb_${proj.projectId}_${pTab}" role="tabpanel">
                                <div class="d-flex align-items-start overflow-auto project-status pb-3">
                                    <c:forEach var="colStatus" items="Pending,Inprogress,Onhold,Completed">
                                        <c:set var="colCount" value="0" />
                                        <div class="p-3 rounded bg-light w-100 me-3" style="min-width: 260px;">
                                            <div class="bg-white p-2 rounded mb-2">
                                                <div class="d-flex align-items-center justify-content-center">
                                                    <h6 class="mb-0">${colStatus}</h6>
                                                </div>
                                            </div>

                                            <div class="kanban-drag-wrap">
                                                <c:forEach var="t" items="${taskList}">
                                                    <c:if test="${t.projectId == proj.projectId && t.status == colStatus && (pTab == 'All' || t.priority == pTab)}">
                                                        <c:set var="colCount" value="${colCount + 1}" />
                                                        <div class="card kanban-card mb-2">
                                                            <div class="card-body">
                                                                <div class="d-flex align-items-center justify-content-between mb-3">
                                                                    <span class="badge badge-xs ${t.priority == 'High' ? 'badge-soft-danger' : (t.priority == 'Medium' ? 'badge-soft-warning' : 'badge-soft-success')} d-flex align-items-center">
                                                                        <i class="ti ti-point-filled me-1"></i>${t.priority}
                                                                    </span>
                                                                    <div class="dropdown">
                                                                        <a href="javascript:void(0);" class="d-inline-flex align-items-center" data-bs-toggle="dropdown">
                                                                            <i class="ti ti-dots-vertical"></i>
                                                                        </a>
                                                                        <ul class="dropdown-menu dropdown-menu-end p-2">
                                                                            <li>
                                                                                <a href="${pageContext.request.contextPath}/admin/task?action=delete&id=${t.taskId}" class="dropdown-item rounded-1 text-danger">
                                                                                    <i class="ti ti-trash me-1"></i>Delete
                                                                                </a>
                                                                            </li>
                                                                        </ul>
                                                                    </div>
                                                                </div>
                                                                <div class="mb-2">
                                                                    <h6 class="d-flex align-items-center mb-1">${t.title}</h6>
                                                                </div>
                                                                <div class="d-flex align-items-center mb-2">
                                                                    <div class="progress progress-sm flex-fill">
                                                                        <div class="progress-bar ${colStatus == 'Completed' ? 'bg-success' : (colStatus == 'Inprogress' ? 'bg-warning' : 'bg-danger')}" role="progressbar" style="width: ${colStatus == 'Completed' ? '100' : (colStatus == 'Inprogress' ? '50' : '20')}%"></div>
                                                                    </div>
                                                                </div>
                                                                <div class="d-flex align-items-center justify-content-between border-top pt-2 mt-2">
                                                                    <div class="avatar-list-stacked avatar-group-sm">
                                                                        <span class="avatar avatar-rounded">
                                                                            <img class="border border-white" src="${pageContext.request.contextPath}/assets/img/profiles/avatar-19.jpg" alt="img">
                                                                        </span>
                                                                    </div>
                                                                    <span class="fs-12 text-muted">Due on : <fmt:formatDate value="${t.deadline}" pattern="dd MMM yyyy"/></span>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </c:if>
                                                </c:forEach>

                                                <c:if test="${colCount == 0}">
                                                    <div class="text-center text-muted fs-12 py-3">No tasks</div>
                                                </c:if>
                                            </div>

                                            <div class="pt-2">
                                                <a href="javascript:void(0);" class="btn btn-white border border-dashed d-flex align-items-center justify-content-center w-100"
                                                   onclick="$('#boardTopBar, #boardMainContainer').addClass('d-none'); $('#fullPageAddTaskForm').removeClass('d-none'); $('#fpProjectId').val('${proj.projectId}'); $('#fpStatus').val('${colStatus}'); $('#fpTeamMembers').select2({ width: '100%' });">
                                                    <i class="ti ti-plus me-2"></i>New Task
                                                </a>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
                        <!-- Full-Page Centered "Add New Task" Form (Working Select2 Team Members + Save) -->
    <div class="row justify-content-center d-none" id="fullPageAddTaskForm">
        <div class="col-lg-8">
            <div class="card">
                <div class="card-header d-flex align-items-center justify-content-between">
                    <h4 class="mb-0">Add New Task</h4>
                    <a href="javascript:void(0);" class="btn btn-light btn-sm"
                       onclick="$('#fullPageAddTaskForm').addClass('d-none'); $('#boardTopBar, #boardMainContainer').removeClass('d-none');">
                        <i class="ti ti-arrow-left me-1"></i>Back to Task Board
                    </a>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/admin/task" method="post" enctype="multipart/form-data">
                        <input type="hidden" name="action" value="add">
    <input type="hidden" name="redirectPage" value="board">

                        <!-- Title -->
                        <div class="mb-3">
                            <label class="form-label">Title</label>
                            <input type="text" name="title" class="form-control" required>
                        </div>

                        <!-- Due Date & Select Project -->
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Due Date</label>
                                <input type="date" name="deadline" class="form-control" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Select Project</label>
                                <select name="projectId" id="fpProjectId" class="form-select" required>
                                    <option value="" disabled selected>Select a Project</option>
                                    <c:forEach var="p" items="${projectList}">
                                        <option value="${p.projectId}">${p.projectName}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <!-- Team Members (Native SmartHR Select2 Multi-Select) & Status -->
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Team Members</label>
                                <select name="taskMembers" id="fpTeamMembers" class="select2" multiple="multiple" style="width: 100%;">
                                    <c:forEach var="u" items="${userList}">
                                        <option value="${u.userId}">${u.firstName} ${u.lastName}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Status</label>
                                <select name="status" id="fpStatus" class="form-select" required>
                                    <option value="Pending" selected>Pending</option>
                                    <option value="Inprogress">Inprogress</option>
                                    <option value="Onhold">Onhold</option>
                                    <option value="Completed">Completed</option>
                                </select>
                            </div>
                        </div>

                        <!-- Priority -->
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Priority</label>
                                <select name="priority" class="form-select" required>
                                    <option value="High">High</option>
                                    <option value="Medium" selected>Medium</option>
                                    <option value="Low">Low</option>
                                </select>
                            </div>
                        </div>

                        <!-- Description -->
                        <div class="mb-3">
                            <label class="form-label">Description</label>
                            <textarea name="description" class="form-control" rows="3"></textarea>
                        </div>

                        <!-- Upload Attachment -->
                        <div class="mb-4">
                            <label class="form-label">Upload Attachment</label>
                            <input type="file" name="attachment" class="form-control">
                        </div>

                        <!-- Submit & Cancel -->
                        <div class="d-flex justify-content-end gap-2">
                            <button type="button" class="btn btn-light"
                                    onclick="$('#fullPageAddTaskForm').addClass('d-none'); $('#boardTopBar, #boardMainContainer').removeClass('d-none');">
                                Cancel
                            </button>
                            <button type="submit" class="btn btn-primary">Add New Task</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</ui:layout>
                    