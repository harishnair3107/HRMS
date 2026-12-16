<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="url" value="${pageContext.request.contextPath}/admin/training"/>
<layout:layout>
<c:if test="${not empty sessionScope.msg}"><div class="alert alert-success"><c:out value="${sessionScope.msg}"/></div><c:remove var="msg" scope="session"/></c:if>
<c:if test="${not empty sessionScope.error}"><div class="alert alert-danger"><c:out value="${sessionScope.error}"/></div><c:remove var="error" scope="session"/></c:if>
<div class="card p-4">
  <h3 class="mb-3">${empty trainer ? 'Add' : 'Edit'} Trainer</h3>
  <form method="post" action="${url}" enctype="multipart/form-data">
    <input type="hidden" name="op" value="saveTrainer"><input type="hidden" name="id" value="${empty trainer ? 0 : trainer.id}">
    <div class="row">
<div class="col-md-6 mb-3"><label class="form-label">First Name</label><input type="text" name="firstName" class="form-control" value="<c:out value='${trainer.firstName}'/>" required></div>
<div class="col-md-6 mb-3"><label class="form-label">Last Name</label><input type="text" name="lastName" class="form-control" value="<c:out value='${trainer.lastName}'/>" required></div>
<div class="col-md-6 mb-3"><label class="form-label">Phone</label><input type="tel" name="phone" class="form-control" value="<c:out value='${trainer.phone}'/>" pattern="[0-9]{7,15}" required></div>
<div class="col-md-6 mb-3"><label class="form-label">Email</label><input type="email" name="email" class="form-control" value="<c:out value='${trainer.email}'/>" required></div>
<div class="col-md-6 mb-3"><label class="form-label">Role</label><select name="role" class="form-select" required><option value="">Select Role</option>
<c:forEach var="r" items="${roles}"><option value="<c:out value='${r}'/>" ${r eq trainer.role ? 'selected' : ''}><c:out value="${r}"/></option></c:forEach></select></div>
<div class="col-md-6 mb-3"><label class="form-label">Status</label><select name="status" class="form-select"><option value="Active">Active</option><option value="Inactive" ${trainer.status eq 'Inactive' ? 'selected' : ''}>Inactive</option></select></div>
<div class="col-md-6 mb-3"><label class="form-label">Upload Image (optional)</label><input type="file" name="image" class="form-control" accept="image/*">
<c:if test="${not empty trainer.picture}"><img src="${pageContext.request.contextPath}/Content/uploads/<c:out value='${trainer.picture}'/>" width="100" class="img-thumbnail mt-2" alt="Trainer"></c:if></div>
<div class="col-12 mb-3"><label class="form-label">Description</label><textarea name="description" class="form-control" rows="3" maxlength="500" required><c:out value="${trainer.description}"/></textarea></div>
    </div>
    <div class="d-flex justify-content-end"><a href="${url}?action=list" class="btn btn-light me-2">Cancel</a><button type="submit" class="btn btn-primary">Save</button></div>
  </form>
</div>
</layout:layout>
