
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="maangerLayout" tagdir="/WEB-INF/tags" %>

<maangerLayout:managerLayout>

    <!-- Page Header -->
    <div class="page-header">
        <div class="row align-items-center">
            <div class="col">
                <h3 class="page-title">Assign Tickets</h3>
                <ul class="breadcrumb">
                    <li class="breadcrumb-item">
                        <a href="${pageContext.request.contextPath}/manager/dashboard">
                            Dashboard
                        </a>
                    </li>
                    <li class="breadcrumb-item active">
                        Assign Tickets
                    </li>
                </ul>
            </div>
        </div>
    </div>

    <!-- Success Message -->
    <c:if test="${not empty sessionScope.successMessage}">
        <div class="alert alert-success alert-dismissible fade show"
             role="alert">

            <i class="ti ti-check-circle me-2"></i>
            <c:out value="${sessionScope.successMessage}"/>

            <button type="button" class="btn-close"
                    data-bs-dismiss="alert"></button>
        </div>

        <c:remove var="successMessage" scope="session"/>
    </c:if>

    <!-- Error Message -->
    <c:if test="${not empty sessionScope.errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show"
             role="alert">

            <i class="ti ti-alert-circle me-2"></i>
            <c:out value="${sessionScope.errorMessage}"/>

            <button type="button" class="btn-close"
                    data-bs-dismiss="alert"></button>
        </div>

        <c:remove var="errorMessage" scope="session"/>
    </c:if>

    <c:if test="${not empty sessionScope.ticketSuccess}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="ti ti-check-circle me-2"></i>
            <c:out value="${sessionScope.ticketSuccess}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <c:remove var="ticketSuccess" scope="session"/>
    </c:if>

    <c:if test="${not empty sessionScope.ticketError}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="ti ti-alert-circle me-2"></i>
            <c:out value="${sessionScope.ticketError}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <c:remove var="ticketError" scope="session"/>
    </c:if>


    <!-- Pending Tickets Card -->
    <div class="card">

        <div class="card-header">
            <div class="d-flex align-items-center justify-content-between">
                <div>
                    <h5 class="mb-1">Pending Tickets</h5>
                    <p class="text-muted mb-0">
                        Assign open tickets to active employees.
                    </p>
                </div>

                <span class="badge badge-soft-warning">
                    Pending: ${tickets.size()}
                </span>
            </div>
        </div>


        <div class="card-body">

            <div class="table-responsive">

                <table class="table table-hover"
                       id="pendingTicketsTable">

                    <thead>
                        <tr>
                            <th>Ticket No</th>
                            <th>Subject</th>
                            <th>Raised By</th>
                            <th>Priority</th>
                            <th>Status</th>
                            <th>Created Date</th>
                            <th>Action</th>
                        </tr>
                    </thead>


                    <tbody>

                        <c:forEach var="t" items="${tickets}">

                            <tr>

                                <!-- Ticket Number -->
                                <td>
                                    <a href="${pageContext.request.contextPath}/manager-tickets/details?id=${t.ticketId}"
                                       class="fw-medium text-primary">
                                        <c:out value="${t.ticketNo}"/>
                                    </a>
                                </td>


                                <!-- Subject -->
                                <td>
                                    <h6 class="fw-medium mb-0">
                                        <c:out value="${t.subject}"/>
                                    </h6>
                                </td>


                                <!-- Raised By -->
                                <td>
                                    <c:out value="${t.raisedByName}"/>
                                </td>


                                <!-- Priority -->
                                <td>
                                    <c:choose>

                                        <c:when test="${t.priority eq 'High'}">
                                            <span class="badge badge-soft-danger">
                                                High
                                            </span>
                                        </c:when>

                                        <c:when test="${t.priority eq 'Medium'}">
                                            <span class="badge badge-soft-warning">
                                                Medium
                                            </span>
                                        </c:when>

                                        <c:otherwise>
                                            <span class="badge badge-soft-success">
                                                Low
                                            </span>
                                        </c:otherwise>

                                    </c:choose>
                                </td>


                                <!-- Status -->
                                <td>
                                    <c:choose>

                                        <c:when test="${t.status eq 'Reopened'}">
                                            <span class="badge badge-soft-danger">
                                                Reopened
                                            </span>
                                        </c:when>

                                        <c:otherwise>
                                            <span class="badge badge-soft-warning">
                                                Open
                                            </span>
                                        </c:otherwise>

                                    </c:choose>
                                </td>


                                <!-- Created Date -->
                                <td>
                                    <c:out value="${t.createdDate}"/>
                                </td>


                                <!-- Action -->
                                <td>
                                    <button type="button"
                                            class="btn btn-primary btn-sm"
                                            data-bs-toggle="modal"
                                            data-bs-target="#assignTicketModal"
                                            data-ticket-id="${t.ticketId}"
                                            data-ticket-no="${t.ticketNo}"
                                            data-ticket-subject="${t.subject}">

                                        <i class="ti ti-user-plus me-1"></i>
                                        Assign

                                    </button>
                                </td>

                            </tr>

                        </c:forEach>

                    </tbody>

                </table>

            </div>

        </div>

    </div>


    <!-- Assign Ticket Modal -->
    <div class="modal fade"
         id="assignTicketModal"
         tabindex="-1"
         aria-labelledby="assignTicketModalLabel"
         aria-hidden="true">

        <div class="modal-dialog modal-dialog-centered">

            <div class="modal-content">

                <form action="${pageContext.request.contextPath}/manager-tickets/pending"
                      method="post">

                    <input type="hidden" name="action" value="assign">

                    <!-- Modal Header -->
                    <div class="modal-header">

                        <h5 class="modal-title"
                            id="assignTicketModalLabel">

                            <i class="ti ti-user-plus me-2"></i>
                            Assign Ticket

                        </h5>

                        <button type="button"
                                class="btn-close"
                                data-bs-dismiss="modal">
                        </button>

                    </div>


                    <!-- Modal Body -->
                    <div class="modal-body">

                        <!-- Ticket ID -->
                        <input type="hidden"
                               name="ticketId"
                               id="assignTicketId">


                        <!-- Ticket Number -->
                        <div class="mb-3">

                            <label class="form-label">
                                Ticket Number
                            </label>

                            <input type="text"
                                   class="form-control"
                                   id="assignTicketNo"
                                   readonly>

                        </div>


                        <!-- Subject -->
                        <div class="mb-3">

                            <label class="form-label">
                                Subject
                            </label>

                            <input type="text"
                                   class="form-control"
                                   id="assignTicketSubject"
                                   readonly>

                        </div>


                        <!-- Employee Dropdown -->
                        <div class="mb-3">

                            <label class="form-label">
                                Assign Employee
                                <span class="text-danger">*</span>
                            </label>

                            <select name="assignedTo"
                                    class="form-select"
                                    required>

                                <option value="">
                                    Select Employee
                                </option>

                                <c:forEach var="employee"
                                           items="${employees}">

                                    <option value="${employee.userId}">

                                        <c:out value="${employee.name}"/>

                                        <c:if test="${not empty employee.designation}">
                                            - <c:out value="${employee.designation}"/>
                                        </c:if>

                                    </option>

                                </c:forEach>

                            </select>

                            <c:if test="${empty employees}">
                                <small class="text-danger">
                                    No active employees available.
                                </small>
                            </c:if>

                        </div>


                        <!-- Assignment Comment -->
                        <div class="mb-3">

                            <label class="form-label">
                                Assignment Comment
                            </label>

                            <textarea name="assignmentComment"
                                      class="form-control"
                                      rows="3"
                                      maxlength="2000"
                                      placeholder="Add instructions for the employee..."></textarea>

                        </div>

                    </div>


                    <!-- Modal Footer -->
                    <div class="modal-footer">

                        <button type="button"
                                class="btn btn-light"
                                data-bs-dismiss="modal">

                            Cancel

                        </button>

                        <button type="submit"
                                class="btn btn-primary"
                                <c:if test="${empty employees}">
                                    disabled
                                </c:if>>

                            <i class="ti ti-check me-1"></i>
                            Confirm Assignment

                        </button>

                    </div>

                </form>

            </div>

        </div>

    </div>


    <!-- Modal Data Population -->
    <script>
        document.addEventListener('DOMContentLoaded', function () {

            const assignModal =
                document.getElementById('assignTicketModal');

            if (!assignModal) {
                return;
            }

            assignModal.addEventListener('show.bs.modal', function (event) {

                const button = event.relatedTarget;

                document.getElementById('assignTicketId').value =
                    button.getAttribute('data-ticket-id');

                document.getElementById('assignTicketNo').value =
                    button.getAttribute('data-ticket-no');

                document.getElementById('assignTicketSubject').value =
                    button.getAttribute('data-ticket-subject');

            });

        });
    </script>

</maangerLayout:managerLayout>
