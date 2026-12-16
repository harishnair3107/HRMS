<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<layout:layout>
<div class="d-flex align-items-center justify-content-between mb-3"><h2 class="mb-1">Event Types</h2></div>
<c:if test="${not empty sessionScope.eventError}">
  <div class="alert alert-danger"><c:out value="${sessionScope.eventError}"/></div>
  <c:remove var="eventError" scope="session"/>
</c:if>
<div class="row">
  <c:if test="${isAdmin}"><div class="col-md-5"><div class="card">
    <div class="card-header"><h5 class="card-title mb-0">Add Event Type</h5></div>
    <div class="card-body"><form method="post">
      <input type="hidden" name="op" value="addType">
      <div class="mb-3"><label class="form-label">Event Type Name</label><input type="text" name="name" class="form-control" maxlength="50" required></div>
      <div class="mb-3"><label class="form-label">Color</label><input type="color" name="color" class="form-control form-control-color" value="#563d7c" required></div>
      <button type="submit" class="btn btn-primary">Add Event Type</button>
    </form></div>
  </div></div></c:if>
  <div class="col-md-7"><div class="card">
    <div class="card-header"><h5 class="card-title mb-0">Existing Event Types</h5></div>
    <div class="card-body"><div class="table-responsive"><table class="table table-hover">
      <thead><tr><th>Name</th><th>Color</th><th>Sample</th><th>Action</th></tr></thead>
      <tbody><c:forEach var="t" items="${types}"><tr>
        <td><c:out value="${t.name}"/></td><td><c:out value="${t.color}"/></td>
        <td><div style="width:30px;height:30px;border-radius:4px;background-color:<c:out value='${t.color}'/>"></div></td>
        <td><c:if test="${isAdmin}"><form method="post" onsubmit="return confirm('Delete this event type?');">
          <input type="hidden" name="op" value="deleteType"><input type="hidden" name="id" value="${t.id}">
          <button type="submit" class="btn btn-sm" aria-label="Delete"><i class="ti ti-trash"></i></button>
        </form></c:if></td>
      </tr></c:forEach></tbody>
    </table></div></div>
  </div></div>
</div>
</layout:layout>
