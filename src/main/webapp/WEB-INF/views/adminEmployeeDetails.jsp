<!-- Page Wrapper -->

<%@ page language="java" contentType="text/html; charset=UTF-8"

    pageEncoding="UTF-8"%>

<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>



<layout:layout>





				<!-- Breadcrumb -->

				<div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">

					<div class="my-auto mb-2">

						<h6 class="fw-medium d-inline-flex align-items-center mb-3 mb-sm-0">

							<a href="${pageContext.request.contextPath}/admin/employees">

								<i class="ti ti-arrow-left me-2"></i>Employee Details

							</a>

						</h6>

					</div>

					<div class="d-flex my-xl-auto right-content align-items-center flex-wrap">

						<div class="head-icons ms-2">

							<a href="javascript:void(0);" data-bs-toggle="tooltip"

							   data-bs-placement="top" data-bs-original-title="Collapse"

							   id="collapse-header">

								<i class="ti ti-chevrons-up"></i>

							</a>

						</div>

					</div>

				</div>

				<!-- /Breadcrumb -->



				<c:if test="${not empty sessionScope.successMessage}">

					<div class="alert alert-success alert-dismissible fade show" role="alert">

						<c:out value="${sessionScope.successMessage}"/>

						<button type="button" class="btn-close" data-bs-dismiss="alert"></button>

					</div>

					<c:remove var="successMessage" scope="session"/>

				</c:if>

				<c:if test="${not empty sessionScope.errorMessage}">

					<div class="alert alert-danger alert-dismissible fade show" role="alert">

						<c:out value="${sessionScope.errorMessage}"/>

						<button type="button" class="btn-close" data-bs-dismiss="alert"></button>

					</div>

					<c:remove var="errorMessage" scope="session"/>

				</c:if>



				<div class="row">

					<div class="col-xl-4 theiaStickySidebar">

						<div class="card card-bg-1">

							<div class="card-body p-0">

								<span class="avatar avatar-xl avatar-rounded border border-2 border-white m-auto d-flex mb-2">

									<i class="ti ti-user fs-1"></i>

								</span>

								<div class="text-center px-3 pb-3 border-bottom">

									<div class="mb-3">

										<h5 class="d-flex align-items-center justify-content-center mb-1">

											<c:out value="${adminDetails.firstName}"/>

											<c:out value="${adminDetails.lastName}"/>

										</h5>

										<span class="badge badge-soft-dark fw-medium me-2">

											<c:out value="${adminDetails.designationName}"/>

										</span>

									</div>

									<div class="row gx-2 mt-3"><div class="col-12"><a href="#" class="btn btn-dark w-100" data-bs-toggle="modal" data-bs-target="#edit_employee"><i class="ti ti-edit me-1"></i>Edit Info</a></div></div>

									<div>

										<div class="d-flex align-items-center justify-content-between mb-2">

											<span>Department</span>

											<p class="text-dark"><c:out value="${adminDetails.departmentName}"/></p>

										</div>

										<div class="d-flex align-items-center justify-content-between mb-2">

											<span class="d-inline-flex align-items-center">

												<i class="ti ti-calendar-check me-2"></i>Date Of Join

											</span>

											<c:out value="${adminDetails.dateOfJoining}"/>

										</div>

										<div class="d-flex align-items-center justify-content-between mb-2">

											<span class="d-inline-flex align-items-center">

												<i class="ti ti-phone me-2"></i>Contact

											</span>

											<c:out value="${adminDetails.phoneNumber}"/>

										</div>

									</div>

								</div>



								<div class="p-3 border-bottom">

									<div class="d-flex align-items-center justify-content-between mb-2">

										<h6>Basic information</h6>

								<a href="#" class="btn btn-icon btn-sm" data-bs-toggle="modal" data-bs-target="#edit_employee"><i class="ti ti-edit"></i></a>

									</div>

									<div class="d-flex align-items-center justify-content-between mb-2">

										<span class="d-inline-flex align-items-center">

											<i class="ti ti-phone me-2"></i>Phone

										</span>

										<c:out value="${adminDetails.phoneNumber}"/>

									</div>

									<div class="d-flex align-items-center justify-content-between mb-2">

										<span class="d-inline-flex align-items-center">

											<i class="ti ti-mail-check me-2"></i>Email

										</span>

										<span class="text-info"><c:out value="${adminDetails.email}"/></span>

									</div>

									<div class="d-flex align-items-center justify-content-between mb-2">

										<span class="d-inline-flex align-items-center">

											<i class="ti ti-gender-male me-2"></i>Gender

										</span>

										<p class="text-dark text-end"><c:out value="${adminDetails.gender}"/></p>

									</div>

									<div class="d-flex align-items-center justify-content-between mb-2">

										<span class="d-inline-flex align-items-center">

											<i class="ti ti-cake me-2"></i>Date of birth

										</span>

										<p class="text-dark text-end"><c:out value="${adminDetails.dateOfBirth}"/></p>

									</div>

									<div class="d-flex align-items-center justify-content-between">

										<span class="d-inline-flex align-items-center">

											<i class="ti ti-map-pin-check me-2"></i>Address

										</span>

										<p class="text-dark text-end"><c:out value="${adminDetails.address}"/></p>

									</div>

								</div>



								<div class="p-3">

									<div class="d-flex align-items-center justify-content-between mb-2">

										<h6>About Employee</h6>

								<a href="#" class="btn btn-icon btn-sm" data-bs-toggle="modal" data-bs-target="#edit_personal"><i class="ti ti-edit"></i></a>

									</div>

									<p class="text-dark mb-0"><c:out value="${adminDetails.aboutEmployee}"/></p>

								</div>

							</div>

						</div>



						<div class="d-flex align-items-center justify-content-between mb-2">

							<h6>Family Information</h6>

						</div>

						<div class="card">

							<div class="card-body p-0">

								<c:choose>

									<c:when test="${not empty familyList}">

										<c:forEach var="family" items="${familyList}">

											<div class="p-3 border-bottom">

												<div class="d-flex align-items-center justify-content-between">

													<div>

														<h6 class="d-flex align-items-center fw-medium mt-1">

															<c:out value="${family.name}"/>

															<span class="d-inline-flex mx-1">

																<i class="ti ti-point-filled text-danger"></i>

															</span>

															<c:out value="${family.relation}"/>

														</h6>

														<span class="text-muted"><c:out value="${family.dateOfBirth}"/></span>

													</div>

													<p class="text-dark"><c:out value="${family.phone}"/></p>
													<a href="#" class="btn btn-sm btn-icon" data-bs-toggle="modal" data-bs-target="#edit_family_${family.familyDetailId}" title="Edit this family member"><i class="ti ti-edit"></i></a>

												</div>

											</div>

										</c:forEach>

									</c:when>

									<c:otherwise>

										<div class="p-3 text-muted">No family information available.</div>

									</c:otherwise>

								</c:choose>

							</div>

						</div>

					</div>



					<div class="col-xl-8">

						<div class="tab-content custom-accordion-items">

							<div class="tab-pane active show" id="bottom-justified-tab1" role="tabpanel">

								<div class="accordion accordions-items-seperate" id="accordionExample">



									<div class="accordion-item">

										<div class="accordion-header" id="headingOne">

											<div class="accordion-button">

												<div class="d-flex align-items-center flex-fill">

													<h5>About Employee</h5>

									<a href="#" class="btn btn-sm btn-icon ms-auto" data-bs-toggle="modal" data-bs-target="#edit_personal"><i class="ti ti-edit"></i></a>

													<a href="#" class="d-flex align-items-center collapsed collapse-arrow"

													   data-bs-toggle="collapse" data-bs-target="#primaryBorderOne"

													   aria-expanded="true" aria-controls="primaryBorderOne">

														<i class="ti ti-chevron-down fs-18"></i>

													</a>

												</div>

											</div>

										</div>

										<div id="primaryBorderOne" class="accordion-collapse collapse show border-top"

											 aria-labelledby="headingOne" data-bs-parent="#accordionExample">

											<div class="accordion-body mt-2">

												<c:choose>

													<c:when test="${not empty adminDetails.aboutEmployee}">

														<c:out value="${adminDetails.aboutEmployee}"/>

													</c:when>

													<c:otherwise>No description available.</c:otherwise>

												</c:choose>

											</div>

										</div>

									</div>



									<div class="accordion-item">

										<div class="accordion-header" id="headingTwo">

											<div class="accordion-button">

												<div class="d-flex align-items-center justify-content-between flex-fill">

													<h5>Bank Information</h5>

									<a href="#" class="btn btn-sm btn-icon ms-auto me-2" data-bs-toggle="modal" data-bs-target="#add_bank" title="Add bank details"><i class="ti ti-plus"></i></a>

													<a href="#" class="d-flex align-items-center collapsed collapse-arrow"

													   data-bs-toggle="collapse" data-bs-target="#primaryBorderTwo"

													   aria-expanded="false" aria-controls="primaryBorderTwo">

														<i class="ti ti-chevron-down fs-18"></i>

													</a>

												</div>

											</div>

										</div>

										<div id="primaryBorderTwo" class="accordion-collapse collapse border-top"

											 aria-labelledby="headingTwo" data-bs-parent="#accordionExample">

											<div class="accordion-body">

												<c:choose>

													<c:when test="${not empty bankDetails}">

														<c:forEach var="bank" items="${bankDetails}">

															<div class="row mb-3 align-items-center">

																<div class="col-md-3">

																	<span class="d-inline-flex align-items-center">Bank Name</span>

																	<h6 class="d-flex align-items-center fw-medium mt-1"><c:out value="${bank.bankName}"/></h6>

																</div>

																<div class="col-md-3">

																	<span class="d-inline-flex align-items-center">Bank account no</span>

																	<h6 class="d-flex align-items-center fw-medium mt-1"><c:out value="${bank.accountNumber}"/></h6>

																</div>

																<div class="col-md-3">

																	<span class="d-inline-flex align-items-center">IFSC Code</span>

																	<h6 class="d-flex align-items-center fw-medium mt-1"><c:out value="${bank.ifscCode}"/></h6>

																</div>

																<div class="col-md-3">

																	<span class="d-inline-flex align-items-center">Branch</span>

																	<h6 class="d-flex align-items-center fw-medium mt-1"><c:out value="${bank.branchName}"/></h6>
																<div class="col-md-12 text-end">
																	<a href="#" class="btn btn-sm btn-icon" data-bs-toggle="modal" data-bs-target="#edit_bank_${bank.bankDetailId}" title="Edit this bank record"><i class="ti ti-edit"></i></a>
																</div>

																</div>

															</div>

														</c:forEach>

													</c:when>

													<c:otherwise>No bank information available.</c:otherwise>

												</c:choose>

											</div>

										</div>

									</div>



									<div class="accordion-item">

										<div class="accordion-header" id="headingThree">

											<div class="accordion-button">

												<div class="d-flex align-items-center justify-content-between flex-fill">

													<h5>Family Information</h5>

									<a href="#" class="btn btn-sm btn-icon ms-auto me-2" data-bs-toggle="modal" data-bs-target="#add_family" title="Add family member"><i class="ti ti-plus"></i></a>

													<a href="#" class="d-flex align-items-center collapsed collapse-arrow"

													   data-bs-toggle="collapse" data-bs-target="#primaryBorderThree"

													   aria-expanded="false" aria-controls="primaryBorderThree">

														<i class="ti ti-chevron-down fs-18"></i>

													</a>

												</div>

											</div>

										</div>

										<div id="primaryBorderThree" class="accordion-collapse collapse border-top"

											 aria-labelledby="headingThree" data-bs-parent="#accordionExample">

											<div class="accordion-body">

												<c:choose>

													<c:when test="${not empty familyList}">

														<c:forEach var="family" items="${familyList}">

															<div class="row mb-3">

																<div class="col-md-3">

																	<span>Name</span>

																	<h6 class="d-flex align-items-center fw-medium mt-1"><c:out value="${family.name}"/></h6>

																</div>

																<div class="col-md-3">

																	<span>Relationship</span>

																	<h6 class="d-flex align-items-center fw-medium mt-1"><c:out value="${family.relation}"/></h6>

																</div>

																<div class="col-md-3">

																	<span>Date of birth</span>

																	<h6 class="d-flex align-items-center fw-medium mt-1"><c:out value="${family.dateOfBirth}"/></h6>

																</div>

																<div class="col-md-3">

																	<span>Phone</span>

																	<h6 class="d-flex align-items-center fw-medium mt-1"><c:out value="${family.phone}"/></h6>
																<div class="col-md-12 text-end">
																	<a href="#" class="btn btn-sm btn-icon" data-bs-toggle="modal" data-bs-target="#edit_family_${family.familyDetailId}" title="Edit this family member"><i class="ti ti-edit"></i></a>
																</div>

																</div>

															</div>

														</c:forEach>

													</c:when>

													<c:otherwise>No family information available.</c:otherwise>

												</c:choose>

											</div>

										</div>

									</div>



									<div class="row">

										<div class="col-md-6">

											<div class="accordion-item">

												<div class="accordion-header" id="headingFour">

													<div class="accordion-button">

														<div class="d-flex align-items-center justify-content-between flex-fill">

															<h5>Education Details</h5>

									<a href="#" class="btn btn-sm btn-icon ms-auto" data-bs-toggle="modal" data-bs-target="#add_education"><i class="ti ti-circle-plus"></i></a>

															<a href="#" class="d-flex align-items-center collapsed collapse-arrow"

															   data-bs-toggle="collapse" data-bs-target="#primaryBorderFour"

															   aria-expanded="false" aria-controls="primaryBorderFour">

																<i class="ti ti-chevron-down fs-18"></i>

															</a>

														</div>

													</div>

												</div>

												<div id="primaryBorderFour" class="accordion-collapse collapse border-top"

													 aria-labelledby="headingFour" data-bs-parent="#accordionExample">

													<div class="accordion-body">

														<c:choose>

															<c:when test="${not empty educationList}">

																<c:forEach var="education" items="${educationList}">

																	<div class="mb-3">

																		<div class="d-flex align-items-center justify-content-between">

																			<div>

																				<span class="d-inline-flex align-items-center fw-normal">

																					<c:out value="${education.universityName}"/>

																				</span>

																				<h6 class="d-flex align-items-center mt-1"><c:out value="${education.educationType}"/></h6>

																			</div>

																			<p class="text-dark">

																				<c:out value="${education.startDate}"/> - <c:out value="${education.endDate}"/>

																			</p>

																		</div>

																	</div>

																</c:forEach>

															</c:when>

															<c:otherwise>No education details available.</c:otherwise>

														</c:choose>

													</div>

												</div>

											</div>

										</div>



										<div class="col-md-6">

											<div class="accordion-item">

												<div class="accordion-header" id="headingFive">

													<div class="accordion-button collapsed">

														<div class="d-flex align-items-center justify-content-between flex-fill">

															<h5>Experience</h5>

									<a href="#" class="btn btn-sm btn-icon ms-auto me-2" data-bs-toggle="modal" data-bs-target="#add_experience" title="Add experience"><i class="ti ti-plus"></i></a>

															<a href="#" class="d-flex align-items-center collapsed collapse-arrow"

															   data-bs-toggle="collapse" data-bs-target="#primaryBorderFive"

															   aria-expanded="false" aria-controls="primaryBorderFive">

																<i class="ti ti-chevron-down fs-18"></i>

															</a>

														</div>

													</div>

												</div>

												<div id="primaryBorderFive" class="accordion-collapse collapse border-top"

													 aria-labelledby="headingFive" data-bs-parent="#accordionExample">

													<div class="accordion-body">

														<c:choose>

															<c:when test="${not empty experienceList}">

																<c:forEach var="experience" items="${experienceList}">

																	<div class="mb-3">

																		<div class="d-flex align-items-center justify-content-between">

																			<div>

																				<h6 class="d-inline-flex align-items-center fw-medium">

																					<c:out value="${experience.companyName}"/>

																				</h6>

																				<span class="d-flex align-items-center badge bg-secondary-transparent mt-1">

																					<i class="ti ti-point-filled me-1"></i>

																					<c:out value="${experience.designationName}"/>

																				</span>

																			</div>

																			<p class="text-dark">

																				<c:out value="${experience.fromDate}"/> - <c:out value="${experience.toDate}"/>
																		<a href="#" class="btn btn-sm btn-icon" data-bs-toggle="modal" data-bs-target="#edit_experience_${experience.experienceId}" title="Edit this experience"><i class="ti ti-edit"></i></a>

																			</p>

																		</div>

																	</div>

																</c:forEach>

															</c:when>

															<c:otherwise>No experience details available.</c:otherwise>

														</c:choose>

													</div>

												</div>

											</div>

										</div>

									</div>



									<div class="card">

										<div class="card-body">

											<div class="contact-grids-tab p-0 mb-3">

												<ul class="nav nav-underline" id="myTab" role="tablist">

													<li class="nav-item" role="presentation">

														<button class="nav-link active" id="info-tab2" data-bs-toggle="tab"

															data-bs-target="#basic-info2" type="button" role="tab"

															aria-selected="true">Projects</button>

													</li>

													<li class="nav-item" role="presentation">

														<button class="nav-link" id="address-tab2" data-bs-toggle="tab"

															data-bs-target="#address2" type="button" role="tab"

															aria-selected="false">Assets</button>

													</li>

												</ul>

											</div>

											<div class="tab-content" id="myTabContent3">

												<div class="tab-pane fade show active" id="basic-info2" role="tabpanel"

													 aria-labelledby="info-tab2" tabindex="0">

													<div class="row">

														<c:choose>

															<c:when test="${not empty projectList}">

																<c:forEach var="project" items="${projectList}">

																	<div class="col-md-6 d-flex">

																		<div class="card flex-fill mb-4">

																			<div class="card-body">

																				<div class="d-flex align-items-center pb-3 mb-3 border-bottom">

																					<div class="flex-shrink-0 me-2">

																						<i class="ti ti-briefcase fs-2"></i>

																					</div>

																					<div>

																						<h6 class="mb-1"><c:out value="${project.projectName}"/></h6>

																						<p class="mb-0 fs-13"><c:out value="${project.clientName}"/></p>

																					</div>

																				</div>

																				<p class="mb-3"><c:out value="${project.description}"/></p>

																				<div class="row">

																					<div class="col-md-6">

																						<span class="mb-1 d-block">Deadline</span>

																						<p class="text-dark"><c:out value="${project.endDate}"/></p>

																					</div>

																					<div class="col-md-6">

																						<span class="mb-1 d-block">Project Lead</span>

																						<p class="text-dark"><c:out value="${project.managerName}"/></p>

																					</div>

																				</div>

																			</div>

																		</div>

																	</div>

																</c:forEach>

															</c:when>

															<c:otherwise>

																<div class="col-12"><p class="text-muted mb-0">No projects assigned.</p></div>

															</c:otherwise>

														</c:choose>

													</div>

												</div>

												<div class="tab-pane fade" id="address2" role="tabpanel"

													 aria-labelledby="address-tab2" tabindex="0">

													<div class="row">

														<div class="col-md-12 d-flex">

															<div class="card flex-fill mb-0">

																<div class="card-body">

																	<p class="text-muted mb-0">Asset information is not available.</p>

																</div>

															</div>

														</div>

													</div>

												</div>

											</div>

										</div>

									</div>



								</div>

							</div>

						</div>

					</div>

				</div>

				<!-- /Page Wrapper -->







<!-- ===================== EDIT MODALS ===================== -->

<!-- Edit Basic Information -->

<div class="modal fade" id="edit_employee" tabindex="-1" aria-hidden="true">

 <div class="modal-dialog modal-dialog-centered modal-lg"><div class="modal-content">

  <div class="modal-header"><h4 class="modal-title">Edit Basic Information</h4><button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close"></button></div>

  <form action="${pageContext.request.contextPath}/admin/employee-details" method="post">

   <input type="hidden" name="action" value="updateBasic">

   <div class="modal-body pb-0"><div class="row">

    <div class="col-md-6"><div class="mb-3"><label class="form-label">First Name</label><input name="firstName" type="text" class="form-control" value="${adminDetails.firstName}" required></div></div>

    <div class="col-md-6"><div class="mb-3"><label class="form-label">Last Name</label><input name="lastName" type="text" class="form-control" value="${adminDetails.lastName}" required></div></div>

    <div class="col-md-6"><div class="mb-3"><label class="form-label">Email</label><input name="email" type="email" class="form-control" value="${adminDetails.email}" required></div></div>

    <div class="col-md-6"><div class="mb-3"><label class="form-label">Phone Number</label><input name="phoneNumber" type="text" class="form-control" value="${adminDetails.phoneNumber}"></div></div>

   </div></div><div class="modal-footer"><button type="button" class="btn btn-white border me-2" data-bs-dismiss="modal">Cancel</button><button type="submit" class="btn btn-primary">Save Changes</button></div>

  </form>

 </div></div>

</div>

<!-- Edit Personal Information -->

<div class="modal fade" id="edit_personal" tabindex="-1" aria-hidden="true">

 <div class="modal-dialog modal-dialog-centered modal-lg"><div class="modal-content">

  <div class="modal-header"><h4 class="modal-title">Edit Personal Information</h4><button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close"></button></div>

  <form action="${pageContext.request.contextPath}/admin/employee-details" method="post">

   <input type="hidden" name="action" value="updatePersonal">

   <div class="modal-body pb-0"><div class="row">

    <div class="col-md-6"><div class="mb-3"><label class="form-label">Date of Birth</label><input name="dateOfBirth" type="date" class="form-control" value="${adminDetails.dateOfBirth}"></div></div>

    <div class="col-md-6"><div class="mb-3"><label class="form-label">Gender</label><select name="gender" class="form-select"><option value="">Select</option><option value="Male" ${adminDetails.gender == 'Male' ? 'selected' : ''}>Male</option><option value="Female" ${adminDetails.gender == 'Female' ? 'selected' : ''}>Female</option><option value="Other" ${adminDetails.gender == 'Other' ? 'selected' : ''}>Other</option></select></div></div>

    <div class="col-md-12"><div class="mb-3"><label class="form-label">Address</label><textarea name="address" class="form-control" rows="2"><c:out value="${adminDetails.address}"/></textarea></div></div>

    <div class="col-md-12"><div class="mb-3"><label class="form-label">About Employee</label><textarea name="aboutEmployee" class="form-control" rows="4"><c:out value="${adminDetails.aboutEmployee}"/></textarea></div></div>

   </div></div><div class="modal-footer"><button type="button" class="btn btn-white border me-2" data-bs-dismiss="modal">Cancel</button><button type="submit" class="btn btn-primary">Save Changes</button></div>

  </form>

 </div></div>

</div>


<!-- ================= BANK ADD / EDIT MODALS ================= -->

<!-- Add Bank Details -->
<div class="modal fade" id="add_bank" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Add Bank Information</h4>
                <button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form action="${pageContext.request.contextPath}/admin/employee-details" method="post">
                <input type="hidden" name="action" value="addBank">
                <div class="modal-body pb-0">
                    <div class="row">
                        <div class="col-md-6"><div class="mb-3">
                            <label class="form-label">Bank Name</label>
                            <input name="bankName" type="text" class="form-control" required>
                        </div></div>
                        <div class="col-md-6"><div class="mb-3">
                            <label class="form-label">Account Number</label>
                            <input name="accountNumber" type="text" class="form-control" required>
                        </div></div>
                        <div class="col-md-6"><div class="mb-3">
                            <label class="form-label">IFSC Code</label>
                            <input name="ifscCode" type="text" class="form-control" required>
                        </div></div>
                        <div class="col-md-6"><div class="mb-3">
                            <label class="form-label">Branch</label>
                            <input name="branchName" type="text" class="form-control">
                        </div></div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-white border me-2" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">Add Bank Details</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- One edit modal for each bank record -->
<c:forEach var="bank" items="${bankDetails}">
    <div class="modal fade" id="edit_bank_${bank.bankDetailId}" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Edit Bank Information</h4>
                    <button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="${pageContext.request.contextPath}/admin/employee-details" method="post">
                    <input type="hidden" name="action" value="updateBank">
                    <input type="hidden" name="bankDetailId" value="${bank.bankDetailId}">
                    <div class="modal-body pb-0">
                        <div class="row">
                            <div class="col-md-6"><div class="mb-3">
                                <label class="form-label">Bank Name</label>
                                <input name="bankName" class="form-control" value="${bank.bankName}" required>
                            </div></div>
                            <div class="col-md-6"><div class="mb-3">
                                <label class="form-label">Account Number</label>
                                <input name="accountNumber" class="form-control" value="${bank.accountNumber}" required>
                            </div></div>
                            <div class="col-md-6"><div class="mb-3">
                                <label class="form-label">IFSC Code</label>
                                <input name="ifscCode" class="form-control" value="${bank.ifscCode}" required>
                            </div></div>
                            <div class="col-md-6"><div class="mb-3">
                                <label class="form-label">Branch</label>
                                <input name="branchName" class="form-control" value="${bank.branchName}">
                            </div></div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-white border me-2" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary">Save Changes</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</c:forEach>

<!-- ================= FAMILY ADD / EDIT MODALS ================= -->

<!-- Add Family Member -->
<div class="modal fade" id="add_family" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Add Family Member</h4>
                <button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form action="${pageContext.request.contextPath}/admin/employee-details" method="post">
                <input type="hidden" name="action" value="addFamily">
                <div class="modal-body pb-0">
                    <div class="row">
                        <div class="col-md-6"><div class="mb-3">
                            <label class="form-label">Name</label>
                            <input name="name" class="form-control" required>
                        </div></div>
                        <div class="col-md-6"><div class="mb-3">
                            <label class="form-label">Relationship</label>
                            <input name="relation" class="form-control" required>
                        </div></div>
                        <div class="col-md-6"><div class="mb-3">
                            <label class="form-label">Date of Birth</label>
                            <input name="dateOfBirth" type="date" class="form-control">
                        </div></div>
                        <div class="col-md-6"><div class="mb-3">
                            <label class="form-label">Phone</label>
                            <input name="phone" type="text" class="form-control">
                        </div></div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-white border me-2" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">Add Family Member</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- One edit modal for each family member -->
<c:forEach var="family" items="${familyList}">
    <div class="modal fade" id="edit_family_${family.familyDetailId}" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Edit Family Information</h4>
                    <button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="${pageContext.request.contextPath}/admin/employee-details" method="post">
                    <input type="hidden" name="action" value="updateFamily">
                    <input type="hidden" name="familyDetailId" value="${family.familyDetailId}">
                    <div class="modal-body pb-0">
                        <div class="row">
                            <div class="col-md-6"><div class="mb-3">
                                <label class="form-label">Name</label>
                                <input name="name" class="form-control" value="${family.name}" required>
                            </div></div>
                            <div class="col-md-6"><div class="mb-3">
                                <label class="form-label">Relationship</label>
                                <input name="relation" class="form-control" value="${family.relation}" required>
                            </div></div>
                            <div class="col-md-6"><div class="mb-3">
                                <label class="form-label">Date of Birth</label>
                                <input name="dateOfBirth" type="date" class="form-control" value="${family.dateOfBirth}">
                            </div></div>
                            <div class="col-md-6"><div class="mb-3">
                                <label class="form-label">Phone</label>
                                <input name="phone" class="form-control" value="${family.phone}">
                            </div></div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-white border me-2" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary">Save Changes</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</c:forEach>

<!-- ================= EXPERIENCE ADD / EDIT MODALS ================= -->

<!-- Add Experience -->
<div class="modal fade" id="add_experience" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Add Experience</h4>
                <button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form action="${pageContext.request.contextPath}/admin/employee-details" method="post">
                <input type="hidden" name="action" value="addExperience">
                <div class="modal-body pb-0">
                    <div class="row">
                        <div class="col-md-6"><div class="mb-3">
                            <label class="form-label">Company</label>
                            <input name="companyName" class="form-control" required>
                        </div></div>
                        <div class="col-md-6"><div class="mb-3">
                            <label class="form-label">Designation</label>
                            <input name="designationName" class="form-control" required>
                        </div></div>
                        <div class="col-md-6"><div class="mb-3">
                            <label class="form-label">From Date</label>
                            <input name="fromDate" type="date" class="form-control">
                        </div></div>
                        <div class="col-md-6"><div class="mb-3">
                            <label class="form-label">To Date</label>
                            <input name="toDate" type="date" class="form-control">
                        </div></div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-white border me-2" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">Add Experience</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- One edit modal for each experience record -->
<c:forEach var="experience" items="${experienceList}">
    <div class="modal fade" id="edit_experience_${experience.experienceId}" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Edit Experience</h4>
                    <button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="${pageContext.request.contextPath}/admin/employee-details" method="post">
                    <input type="hidden" name="action" value="updateExperience">
                    <input type="hidden" name="experienceId" value="${experience.experienceId}">
                    <div class="modal-body pb-0">
                        <div class="row">
                            <div class="col-md-6"><div class="mb-3">
                                <label class="form-label">Company</label>
                                <input name="companyName" class="form-control" value="${experience.companyName}" required>
                            </div></div>
                            <div class="col-md-6"><div class="mb-3">
                                <label class="form-label">Designation</label>
                                <input name="designationName" class="form-control" value="${experience.designationName}" required>
                            </div></div>
                            <div class="col-md-6"><div class="mb-3">
                                <label class="form-label">From Date</label>
                                <input name="fromDate" type="date" class="form-control" value="${experience.fromDate}">
                            </div></div>
                            <div class="col-md-6"><div class="mb-3">
                                <label class="form-label">To Date</label>
                                <input name="toDate" type="date" class="form-control" value="${experience.toDate}">
                            </div></div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-white border me-2" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary">Save Changes</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</c:forEach>

<!-- Add Education -->

<div class="modal fade" id="add_education" tabindex="-1" aria-hidden="true">

 <div class="modal-dialog modal-dialog-centered modal-lg"><div class="modal-content">

  <div class="modal-header"><h4 class="modal-title">Add Education</h4><button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close"></button></div>

  <form action="${pageContext.request.contextPath}/admin/employee-details" method="post">

   <input type="hidden" name="action" value="addEducation">

   <div class="modal-body pb-0"><div class="row">

    <div class="col-md-6"><div class="mb-3"><label class="form-label">Education Type</label><input name="educationType" class="form-control" required></div></div>

    <div class="col-md-6"><div class="mb-3"><label class="form-label">University / Institution</label><input name="universityName" class="form-control" required></div></div>

    <div class="col-md-6"><div class="mb-3"><label class="form-label">Start Date</label><input name="startDate" type="date" class="form-control"></div></div>

    <div class="col-md-6"><div class="mb-3"><label class="form-label">End Date</label><input name="endDate" type="date" class="form-control"></div></div>

   </div></div><div class="modal-footer"><button type="button" class="btn btn-white border me-2" data-bs-dismiss="modal">Cancel</button><button type="submit" class="btn btn-primary">Add Education</button></div>

  </form>

 </div></div>

</div>

<!-- =================== /EDIT MODALS =================== -->

<script src="${pageContext.request.contextPath}/assets/js/todo.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/theme-colorpicker.js"></script>

<script>
    if (window.jQuery) {
        jQuery.each(['datetimepicker', 'theiaStickySidebar'], function (i, name) {
            if (!jQuery.fn[name]) {
                console.warn(name + ' plugin is not loaded');
                jQuery.fn[name] = function () { return this; };
            }
        });
    }
</script>

<script src="${pageContext.request.contextPath}/assets/js/script.js"></script>

</layout:layout>		







				<!-- /Delete Modal -->