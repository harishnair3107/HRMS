
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="employeeLayout" tagdir="/WEB-INF/tags" %>

<employeeLayout:employeeLayout>

<div class="page-wrapper">
    <div class="content">

        <div class="page-header">
            <div class="row align-items-center">
                <div class="col">
                    <h3 class="page-title"><c:choose><c:when test="${listType == 'assigned'}">Assigned Tickets</c:when><c:otherwise>My Tickets</c:otherwise></c:choose></h3>
                    <ul class="breadcrumb">
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/employee/dashboard">Dashboard</a></li>
                        <li class="breadcrumb-item active">Tickets</li>
                    </ul>
                </div>
                <div class="col-auto">
                    <button class="btn btn-primary" type="button"
                            data-bs-toggle="modal" data-bs-target="#raiseTicketModal">
                        <i class="ti ti-plus"></i> Raise Ticket
                    </button>
                </div>
            </div>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <c:out value="${error}"/>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${not empty sessionScope.ticketError}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <c:out value="${sessionScope.ticketError}"/>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <c:remove var="ticketError" scope="session"/>
        </c:if>

        <c:if test="${not empty sessionScope.ticketSuccess}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <c:out value="${sessionScope.ticketSuccess}"/>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <c:remove var="ticketSuccess" scope="session"/>
        </c:if>

        <!-- Tickets raised by the logged-in employee -->
        <c:if test="${listType != 'assigned'}">
        <div class="card">
            <div class="card-header">
                <h4 class="card-title">Tickets Raised by Me</h4>
            </div>

            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover datatable">
                        <thead>
                            <tr>
                                <th>Ticket No.</th>
                                <th>Subject</th>
                                <th>Priority</th>
                                <th>Assigned To</th>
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
                                            <td>
                                                <strong><c:out value="${t.ticketNo}"/></strong>
                                            </td>
                                            <td><c:out value="${t.subject}"/></td>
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
                                                <a href="${pageContext.request.contextPath}/employee-tickets/details?id=${t.ticketId}"
                                                   class="btn btn-sm btn-info">
                                                    <i class="ti ti-eye"></i> View
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="7" class="text-center text-muted">
                                            You have not raised any tickets yet.
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        </c:if>

        <!-- Tickets assigned to the logged-in employee -->
        <div class="card">
            <div class="card-header">
                <h4 class="card-title">Tickets Assigned to Me</h4>
            </div>

            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>Ticket No.</th>
                                <th>Subject</th>
                                <th>Raised By</th>
                                <th>Priority</th>
                                <th>Status</th>
                                <th>Created Date</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty assignedTickets}">
                                    <c:forEach var="t" items="${assignedTickets}">
                                        <tr>
                                            <td><strong><c:out value="${t.ticketNo}"/></strong></td>
                                            <td><c:out value="${t.subject}"/></td>
                                            <td><c:out value="${t.raisedByName}"/></td>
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
                                                <span class="badge badge-info">
                                                    <c:out value="${t.status}"/>
                                                </span>
                                            </td>
                                            <td><c:out value="${t.createdDate}"/></td>
                                            <td>
                                                <a href="${pageContext.request.contextPath}/employee-tickets/details?id=${t.ticketId}"
                                                   class="btn btn-sm btn-info">
                                                    <i class="ti ti-eye"></i> View
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="7" class="text-center text-muted">
                                            No tickets have been assigned to you.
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

<!-- Raise Ticket Modal -->
<div class="modal fade" id="raiseTicketModal" tabindex="-1"
     aria-labelledby="raiseTicketModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">

            <form action="${pageContext.request.contextPath}/employee-tickets"
                  method="post">

                <input type="hidden" name="action" value="raise">

                <div class="modal-header">
                    <h5 class="modal-title" id="raiseTicketModalLabel">
                        Raise New Ticket
                    </h5>
                    <button type="button" class="btn-close"
                            data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">

                    <div class="mb-3">
                        <label class="form-label">Subject <span class="text-danger">*</span></label>
                        <input type="text" name="subject" class="form-control"
                               maxlength="200" required
                               placeholder="Enter ticket subject">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Description <span class="text-danger">*</span></label>
                        <textarea name="description" class="form-control"
                                  rows="5" required
                                  placeholder="Describe your issue"></textarea>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Priority <span class="text-danger">*</span></label>
                        <select name="priority" class="form-select" required>
                            <option value="">Select Priority</option>
                            <option value="Low">Low</option>
                            <option value="Medium">Medium</option>
                            <option value="High">High</option>
                        </select>
                    </div>

                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-light"
                            data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">
                        Submit Ticket
                    </button>
                </div>

            </form>

        </div>
    </div>
</div>

</employeeLayout:employeeLayout>
