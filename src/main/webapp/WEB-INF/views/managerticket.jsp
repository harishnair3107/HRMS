
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="maangerLayout" tagdir="/WEB-INF/tags" %>

<maangerLayout:managerLayout>

<div class="page-wrapper">
    <div class="content">

        <div class="page-header">
            <div class="row align-items-center">
                <div class="col">
                    <h3 class="page-title">Ticket Management</h3>
                    <ul class="breadcrumb">
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/manager/dashboard">Dashboard</a></li>
                        <li class="breadcrumb-item active">Tickets</li>
                    </ul>
                </div>
                <div class="col-auto">
                    <a href="${pageContext.request.contextPath}/manager-tickets/pending"
                       class="btn btn-primary">
                        <i class="ti ti-clipboard-list"></i> Pending Tickets
                    </a>
                </div>
            </div>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show">
                <c:out value="${error}"/>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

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

        <div class="card">
            <div class="card-header">
                <h4 class="card-title">All Employee Tickets</h4>
            </div>

            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover datatable">
                        <thead>
                            <tr>
                                <th>Ticket No.</th>
                                <th>Subject</th>
                                <th>Raised By</th>
                                <th>Assigned To</th>
                                <th>Priority</th>
                                <th>Status</th>
                                <th>Created Date</th>
                                <th>Action</th>
                            </tr>
                        </thead>

                        <tbody>
                            <c:choose>
                                <c:when test="${not empty tickets}">
                                    <c:forEach var="t" items="${tickets}">
                                        <tr>
                                            <td><strong><c:out value="${t.ticketNo}"/></strong></td>
                                            <td><c:out value="${t.subject}"/></td>
                                            <td><c:out value="${t.raisedByName}"/></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${t.assignedTo > 0}">
                                                        <c:out value="${t.assignedToName}"/>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="text-muted">Not Assigned</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${t.priority == 'High'}">
                                                        <span class="badge badge-danger">High</span>
                                                    </c:when>
                                                    <c:when test="${t.priority == 'Medium'}">
                                                        <span class="badge badge-warning">Medium</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge badge-success">Low</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${t.status == 'Open'}">
                                                        <span class="badge badge-info">Open</span>
                                                    </c:when>
                                                    <c:when test="${t.status == 'Assigned'}">
                                                        <span class="badge badge-warning">Assigned</span>
                                                    </c:when>
                                                    <c:when test="${t.status == 'In Progress'}">
                                                        <span class="badge badge-primary">In Progress</span>
                                                    </c:when>
                                                    <c:when test="${t.status == 'Resolved'}">
                                                        <span class="badge badge-success">Resolved</span>
                                                    </c:when>
                                                    <c:when test="${t.status == 'Reopened'}">
                                                        <span class="badge badge-danger">Reopened</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge badge-secondary">Closed</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td><c:out value="${t.createdDate}"/></td>
                                            <td>
                                                <a href="${pageContext.request.contextPath}/manager-tickets/details?id=${t.ticketId}"
                                                   class="btn btn-sm btn-info">
                                                    <i class="ti ti-eye"></i> View
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="8" class="text-center text-muted">
                                            No tickets found.
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

    </div>
</div>

</maangerLayout:managerLayout>
