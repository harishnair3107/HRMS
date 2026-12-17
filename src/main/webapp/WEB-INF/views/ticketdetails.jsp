
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="employeeLayout" tagdir="/WEB-INF/tags" %>

<employeeLayout:employeeLayout>

<div class="page-wrapper">
    <div class="content">

        <div class="page-header">
            <div class="row align-items-center">
                <div class="col">
                    <h3 class="page-title">Ticket Details</h3>
                    <ul class="breadcrumb">
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/employee/dashboard">Dashboard</a></li>
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/employee-tickets/list">My Tickets</a>
                        </li>
                        <li class="breadcrumb-item active">Details</li>
                    </ul>
                </div>
                <div class="col-auto">
                    <a href="${pageContext.request.contextPath}/employee-tickets/list"
                       class="btn btn-light">
                        <i class="ti ti-arrow-left"></i> Back
                    </a>
                </div>
            </div>
        </div>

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

        <c:if test="${not empty ticket}">

            <!-- Ticket overview -->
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
                            <label class="text-muted">Priority</label>
                            <h6><c:out value="${ticket.priority}"/></h6>
                        </div>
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
                            <label class="text-muted">Created Date</label>
                            <h6><c:out value="${ticket.createdDate}"/></h6>
                        </div>
                    </div>

                    <div class="row mb-4">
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
                        <div class="col-md-3 mb-3">
                            <label class="text-muted">Closed Date</label>
                            <h6><c:out value="${ticket.closedDate}"/></h6>
                        </div>
                    </div>

                    <hr>

                    <h5>Description</h5>
                    <p class="text-muted" style="white-space: pre-wrap;">
                        <c:out value="${ticket.description}"/>
                    </p>

                </div>
            </div>

            <!-- Ticket actions -->
            <div class="card">
                <div class="card-header">
                    <h4 class="card-title">Ticket Actions</h4>
                </div>
                <div class="card-body">
                    <div class="d-flex flex-wrap gap-2">

                        <c:if test="${ticket.assignedTo == sessionScope.userId && ticket.status == 'Assigned'}">
                            <form action="${pageContext.request.contextPath}/employee-tickets"
                                  method="post">
                                <input type="hidden" name="action" value="start">
                                <input type="hidden" name="ticketId" value="${ticket.ticketId}">
                                <button type="submit" class="btn btn-primary">
                                    <i class="ti ti-player-play"></i> Start Work
                                </button>
                            </form>
                        </c:if>

                        <c:if test="${ticket.assignedTo == sessionScope.userId && ticket.status == 'Reopened'}">
                            <form action="${pageContext.request.contextPath}/employee-tickets"
                                  method="post">
                                <input type="hidden" name="action" value="start">
                                <input type="hidden" name="ticketId" value="${ticket.ticketId}">
                                <button type="submit" class="btn btn-primary">
                                    <i class="ti ti-player-play"></i> Continue Work
                                </button>
                            </form>
                        </c:if>

                        <c:if test="${ticket.assignedTo == sessionScope.userId && ticket.status == 'In Progress'}">
                            <button type="button" class="btn btn-success"
                                    data-bs-toggle="modal" data-bs-target="#resolveTicketModal">
                                <i class="ti ti-check"></i> Resolve Ticket
                            </button>
                        </c:if>

                        <c:if test="${ticket.raisedBy == sessionScope.userId && ticket.status == 'Resolved'}">
                            <form action="${pageContext.request.contextPath}/employee-tickets"
                                  method="post">
                                <input type="hidden" name="action" value="confirm">
                                <input type="hidden" name="ticketId" value="${ticket.ticketId}">
                                <button type="submit" class="btn btn-success"
                                        onclick="return confirm('Accept the solution and close this ticket?');">
                                    <i class="ti ti-check"></i> Accept Solution
                                </button>
                            </form>

                            <button type="button" class="btn btn-danger"
                                    data-bs-toggle="modal" data-bs-target="#reopenTicketModal">
                                <i class="ti ti-refresh"></i> Reopen Ticket
                            </button>
                        </c:if>

                    </div>
                </div>
            </div>

            <!-- Comments -->
            <div class="card">
                <div class="card-header">
                    <h4 class="card-title">Comments</h4>
                </div>
                <div class="card-body">

                    <c:choose>
                        <c:when test="${not empty comments}">
                            <c:forEach var="comment" items="${comments}">
                                <div class="border rounded p-3 mb-3">
                                    <div class="d-flex justify-content-between flex-wrap mb-2">
                                        <strong><c:out value="${comment.commenterName}"/></strong>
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
                            <p class="text-muted">No comments yet.</p>
                        </c:otherwise>
                    </c:choose>

                    <c:if test="${ticket.status != 'Closed'}">
                        <div class="notes-editor mt-4">
                            <button type="button" class="btn btn-light add-comment">
                                <i class="ti ti-message-plus"></i> Add Comment
                            </button>

                            <div class="note-edit-wrap mt-3" style="display:none;">
                                <form action="${pageContext.request.contextPath}/employee-tickets"
                                      method="post">
                                    <input type="hidden" name="action" value="comment">
                                    <input type="hidden" name="ticketId" value="${ticket.ticketId}">

                                    <div class="mb-3">
                                        <textarea name="commentText" class="form-control"
                                                  rows="3" required
                                                  placeholder="Write your comment"></textarea>
                                    </div>

                                    <button type="submit" class="btn btn-primary">
                                        Submit Comment
                                    </button>
                                    <button type="button" class="btn btn-light add-cancel">
                                        Cancel
                                    </button>
                                </form>
                            </div>
                        </div>
                    </c:if>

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
                                    <p><strong>Solution:</strong></p>
                                    <p style="white-space: pre-wrap;">
                                        <c:out value="${resolution.solution}"/>
                                    </p>
                                    <p><strong>Notes:</strong></p>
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
            <div class="alert alert-danger">Ticket not found.</div>
        </c:if>

    </div>
</div>

<!-- Resolve modal -->
<div class="modal fade" id="resolveTicketModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/employee-tickets"
                  method="post">

                <input type="hidden" name="action" value="resolve">
                <input type="hidden" name="ticketId" value="${ticket.ticketId}">

                <div class="modal-header">
                    <h5 class="modal-title">Submit Resolution</h5>
                    <button type="button" class="btn-close"
                            data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Solution <span class="text-danger">*</span></label>
                        <textarea name="solution" class="form-control"
                                  rows="4" required
                                  placeholder="Explain how the issue was resolved"></textarea>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Resolution Notes</label>
                        <textarea name="resolutionNotes" class="form-control"
                                  rows="3"
                                  placeholder="Additional notes (optional)"></textarea>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-light"
                            data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-success">
                        Submit Resolution
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Reopen modal -->
<div class="modal fade" id="reopenTicketModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/employee-tickets"
                  method="post">

                <input type="hidden" name="action" value="reopen">
                <input type="hidden" name="ticketId" value="${ticket.ticketId}">

                <div class="modal-header">
                    <h5 class="modal-title">Reopen Ticket</h5>
                    <button type="button" class="btn-close"
                            data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <label class="form-label">Reason for Reopening <span class="text-danger">*</span></label>
                    <textarea name="reason" class="form-control"
                              rows="4" required
                              placeholder="Explain why the issue is not resolved"></textarea>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-light"
                            data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-danger">
                        Reopen Ticket
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function () {
    document.querySelectorAll('.add-comment').forEach(function (btn) {
        btn.addEventListener('click', function () {
            var wrap = btn.closest('.notes-editor').querySelector('.note-edit-wrap');
            if (wrap) wrap.style.display = 'block';
        });
    });
    document.querySelectorAll('.add-cancel').forEach(function (btn) {
        btn.addEventListener('click', function () {
            var wrap = btn.closest('.note-edit-wrap');
            if (wrap) wrap.style.display = 'none';
        });
    });
});
</script>

</employeeLayout:employeeLayout>
