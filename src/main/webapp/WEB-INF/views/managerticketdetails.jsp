
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="maangerLayout" tagdir="/WEB-INF/tags" %>

<maangerLayout:managerLayout>

<div class="page-wrapper">
    <div class="content">

        <div class="page-header">
            <div class="row align-items-center">
                <div class="col">
                    <h3 class="page-title">Ticket Details</h3>
                    <ul class="breadcrumb">
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/manager/dashboard">Dashboard</a></li>
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/manager-tickets/list">Tickets</a>
                        </li>
                        <li class="breadcrumb-item active">Ticket Details</li>
                    </ul>
                </div>
                <div class="col-auto">
                    <a href="${pageContext.request.contextPath}/manager-tickets/pending"
                       class="btn btn-light">
                        <i class="ti ti-arrow-left"></i> Back to Pending
                    </a>
                </div>
            </div>
        </div>

        <c:if test="${not empty sessionScope.ticketError}">
            <div class="alert alert-danger alert-dismissible fade show">
                <c:out value="${sessionScope.ticketError}"/>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <c:remove var="ticketError" scope="session"/>
        </c:if>

        <c:if test="${not empty sessionScope.ticketSuccess}">
            <div class="alert alert-success alert-dismissible fade show">
                <c:out value="${sessionScope.ticketSuccess}"/>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <c:remove var="ticketSuccess" scope="session"/>
        </c:if>

        <c:if test="${not empty ticket}">

            <!-- Ticket information -->
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <div>
                        <h4 class="card-title mb-1">
                            <c:out value="${ticket.subject}"/>
                        </h4>
                        <span class="text-muted">
                            Ticket No: <c:out value="${ticket.ticketNo}"/>
                        </span>
                    </div>

                    <span class="badge badge-info">
                        <c:out value="${ticket.status}"/>
                    </span>
                </div>

                <div class="card-body">

                    <div class="row mb-4">
                        <div class="col-md-3 mb-3">
                            <label class="text-muted">Raised By</label>
                            <h6><c:out value="${ticket.raisedByName}"/></h6>
                        </div>

                        <div class="col-md-3 mb-3">
                            <label class="text-muted">Assigned To</label>
                            <h6>
                                <c:choose>
                                    <c:when test="${ticket.assignedTo > 0}">
                                        <c:out value="${ticket.assignedToName}"/>
                                    </c:when>
                                    <c:otherwise>Not Assigned</c:otherwise>
                                </c:choose>
                            </h6>
                        </div>

                        <div class="col-md-3 mb-3">
                            <label class="text-muted">Assigned By</label>
                            <h6><c:out value="${ticket.assignedByName}"/></h6>
                        </div>

                        <div class="col-md-3 mb-3">
                            <label class="text-muted">Priority</label>
                            <h6><c:out value="${ticket.priority}"/></h6>
                        </div>
                    </div>

                    <div class="row mb-4">
                        <div class="col-md-3 mb-3">
                            <label class="text-muted">Created Date</label>
                            <h6><c:out value="${ticket.createdDate}"/></h6>
                        </div>

                        <div class="col-md-3 mb-3">
                            <label class="text-muted">Assigned Date</label>
                            <h6><c:out value="${ticket.assignedDate}"/></h6>
                        </div>

                        <div class="col-md-3 mb-3">
                            <label class="text-muted">Started Date</label>
                            <h6><c:out value="${ticket.startedDate}"/></h6>
                        </div>

                        <div class="col-md-3 mb-3">
                            <label class="text-muted">Resolved Date</label>
                            <h6><c:out value="${ticket.resolvedDate}"/></h6>
                        </div>
                    </div>

                    <hr>

                    <h5>Description</h5>
                    <p class="text-muted" style="white-space: pre-wrap;">
                        <c:out value="${ticket.description}"/>
                    </p>

                </div>
            </div>

            <!-- Assign / Reassign ticket -->
            <c:if test="${ticket.status == 'Open' || ticket.status == 'Reopened'}">

                <div class="card">
                    <div class="card-header">
                        <h4 class="card-title">Assign Ticket</h4>
                    </div>

                    <div class="card-body">

                        <form action="${pageContext.request.contextPath}/manager-tickets"
                              method="post">

                            <input type="hidden" name="action" value="assign">
                            <input type="hidden" name="ticketId" value="${ticket.ticketId}">

                            <div class="row">

                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">
                                            Assign To <span class="text-danger">*</span>
                                        </label>

                                        <select name="assignedTo" class="form-select" required>
                                            <option value="">Select Employee</option>

                                            <c:forEach var="emp" items="${employees}">
                                                <option value="${emp.userId}">
                                                    <c:out value="${emp.name}"/>
                                                    <c:if test="${not empty emp.designation}">
                                                        - <c:out value="${emp.designation}"/>
                                                    </c:if>
                                                </option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Assignment Comment</label>
                                        <input type="text" name="assignmentComment" class="form-control"
                                               maxlength="2000"
                                               placeholder="Optional instructions for the employee">
                                    </div>
                                </div>

                            </div>

                            <button type="submit" class="btn btn-primary">
                                <i class="ti ti-user-check"></i> Assign Ticket
                            </button>

                        </form>

                    </div>
                </div>

            </c:if>

            <!-- Comments -->
            <div class="card">
                <div class="card-header">
                    <h4 class="card-title">Ticket Comments</h4>
                </div>

                <div class="card-body">

                    <c:choose>
                        <c:when test="${not empty comments}">
                            <c:forEach var="comment" items="${comments}">

                                <div class="border rounded p-3 mb-3">

                                    <div class="d-flex justify-content-between flex-wrap mb-2">
                                        <strong>
                                            <c:out value="${comment.commenterName}"/>
                                        </strong>

                                        <small class="text-muted">
                                            <c:out value="${comment.commentDate}"/>
                                        </small>
                                    </div>

                                    <p class="mb-0" style="white-space: pre-wrap;">
                                        <c:out value="${comment.commentText}"/>
                                    </p>

                                </div>

                            </c:forEach>
                        </c:when>

                        <c:otherwise>
                            <p class="text-muted">No comments available.</p>
                        </c:otherwise>
                    </c:choose>

                </div>
            </div>

            <!-- Resolution history -->
            <div class="card">
                <div class="card-header">
                    <h4 class="card-title">Resolution History</h4>
                </div>

                <div class="card-body">

                    <c:choose>
                        <c:when test="${not empty resolutions}">
                            <c:forEach var="resolution" items="${resolutions}">

                                <div class="border rounded p-3 mb-3">

                                    <div class="d-flex justify-content-between flex-wrap mb-2">
                                        <strong>
                                            <c:out value="${resolution.resolvedByName}"/>
                                        </strong>

                                        <small class="text-muted">
                                            <c:out value="${resolution.resolvedDate}"/>
                                        </small>
                                    </div>

                                    <p><strong>Solution</strong></p>
                                    <p style="white-space: pre-wrap;">
                                        <c:out value="${resolution.solution}"/>
                                    </p>

                                    <p><strong>Resolution Notes</strong></p>
                                    <p style="white-space: pre-wrap;">
                                        <c:out value="${resolution.resolutionNotes}"/>
                                    </p>

                                </div>

                            </c:forEach>
                        </c:when>

                        <c:otherwise>
                            <p class="text-muted">No resolution submitted yet.</p>
                        </c:otherwise>
                    </c:choose>

                </div>
            </div>

        </c:if>

        <c:if test="${empty ticket}">
            <div class="alert alert-danger">
                Ticket not found.
            </div>
        </c:if>

    </div>
</div>

</maangerLayout:managerLayout>
