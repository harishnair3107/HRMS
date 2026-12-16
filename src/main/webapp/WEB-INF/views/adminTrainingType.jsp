<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="url" value="${pageContext.request.contextPath}/admin/training"/>
<layout:layout>
<c:if test="${not empty sessionScope.msg}"><div class="alert alert-success"><c:out value="${sessionScope.msg}"/></div><c:remove var="msg" scope="session"/></c:if>
<c:if test="${not empty sessionScope.error}"><div class="alert alert-danger"><c:out value="${sessionScope.error}"/></div><c:remove var="error" scope="session"/></c:if>
<div class="card p-4">
  <h3 class="mb-3">${empty type ? 'Add' : 'Edit'} Training Type</h3>
  <form method="post" action="${url}">
    <input type="hidden" name="op" value="saveType"><input type="hidden" name="id" value="${empty type ? 0 : type.id}">
    <div class="row">
<div class="col-md-6 mb-3"><label class="form-label">Training Type</label><input type="text" name="name" class="form-control" value="<c:out value='${type.name}'/>" maxlength="100" required></div>
<div class="col-md-6 mb-3"><label class="form-label">Status</label><select name="status" class="form-select"><option value="Active">Active</option><option value="Inactive" ${type.status eq 'Inactive' ? 'selected' : ''}>Inactive</option></select></div>
<div class="col-12 mb-3"><label class="form-label">Description</label><input type="text" name="description" class="form-control" value="<c:out value='${type.description}'/>" maxlength="500" required></div>
    </div>
    <div class="d-flex justify-content-end"><a href="${url}?action=list" class="btn btn-light me-2">Cancel</a><button type="submit" class="btn btn-primary">Save</button></div>
  </form>
</div>
</layout:layout>
