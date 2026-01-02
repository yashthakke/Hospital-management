<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Lab Test Result</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>
/* ========== GLOBAL ========== */
body {
    background: linear-gradient(135deg, #eef3ff, #f8f9fa);
    font-family: 'Poppins', sans-serif;
}

.page-wrapper {
    max-width: 960px;
    margin: 60px auto;
}

/* ========== CARD ========== */
.card {
    border-radius: 18px;
    border: none;
    box-shadow: 0 20px 45px rgba(0,0,0,0.08);
    overflow: hidden;
}

.card-header {
    background: linear-gradient(135deg, #0d6efd, #6610f2);
    color: #fff;
    padding: 22px 26px;
    font-size: 1.45rem;
    font-weight: 600;
}

/* ========== SECTION TITLES ========== */
.section-title {
    font-weight: 600;
    color: #0d6efd;
    border-bottom: 2px solid #e9ecef;
    padding-bottom: 8px;
    margin-bottom: 22px;
}

.section-title i {
    margin-right: 8px;
}

/* ========== FORM ========== */
.form-label {
    font-weight: 500;
    color: #495057;
}

.form-label i {
    color: #0d6efd;
    margin-right: 6px;
}

.required::after {
    content: " *";
    color: red;
}

.form-control,
.form-select {
    border-radius: 10px;
    padding: 11px 14px;
    border: 1px solid #ced4da;
}

.form-control:focus,
.form-select:focus {
    border-color: #0d6efd;
    box-shadow: 0 0 0 0.15rem rgba(13,110,253,.25);
}

textarea {
    resize: none;
}

/* ========== FILE UPLOAD ========== */
.file-upload {
    border: 2px dashed #0d6efd;
    border-radius: 12px;
    padding: 22px;
    text-align: center;
    background: #f8faff;
}

.file-upload i {
    font-size: 34px;
    color: #dc3545;
    margin-bottom: 8px;
}

/* ========== BUTTONS ========== */
.btn-success {
    background: linear-gradient(135deg, #198754, #157347);
    border: none;
    border-radius: 10px;
    padding: 11px 24px;
    font-weight: 500;
}

.btn-outline-primary {
    border-radius: 10px;
    padding: 11px 24px;
    font-weight: 500;
}

.footer-actions {
    display: flex;
    justify-content: space-between;
    margin-top: 30px;
}

/* ========== LOADING OVERLAY ========== */
#loadingOverlay {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(255, 255, 255, 0.85);
    backdrop-filter: blur(4px);
    display: none;
    align-items: center;
    justify-content: center;
    z-index: 9999;
    opacity: 0;
    transition: opacity 0.3s ease-in-out;
}

#loadingOverlay.show {
    display: flex;
    opacity: 1;
}

.loading-box {
    text-align: center;
}

.loading-box p {
    color: #0d6efd;
    font-size: 1.1rem;
    margin-top: 10px;
    font-weight: 600;
}
</style>
</head>

<body>

<!-- ========== LOADING OVERLAY ========== -->
<div id="loadingOverlay">
    <div class="loading-box">
        <div class="spinner-border text-primary" role="status" style="width: 3rem; height: 3rem;"></div>
        <p>Saving Lab Result...</p>
    </div>
</div>

<div class="page-wrapper">
    <div class="card">

        <div class="card-header">
            <i class="fas fa-vials me-2"></i> Add Lab Test Result
        </div>

        <div class="card-body p-4">

            <form action="saveLabResult"
                  method="post"
                  enctype="multipart/form-data"
                  onsubmit="showLoading()">

                <input type="hidden" name="labRequestId" value="${labRequest.labRequestId}" />

                <!-- TEST INFO -->
                <h6 class="section-title">
                    <i class="fas fa-flask"></i> Test Information
                </h6>

                <div class="row mb-4">
                    <div class="col-md-6">
                        <label class="form-label required">
                            <i class="fas fa-list-check"></i> Select Test
                        </label>
                        <select class="form-select" name="test.testId" required>
                            <option value="" disabled selected>Select Test</option>
                            <c:forEach var="t" items="${tests}">
                                <c:if test="${fn:contains(stest, t.testId)}">
                                    <option value="${t.testId}">${t.name}</option>
                                </c:if>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label required">
                            <i class="fas fa-square-poll-vertical"></i> Result Value
                        </label>
                        <input type="text" class="form-control"
                               name="resultValue"
                               placeholder="Enter result value" required>
                    </div>
                </div>

                <!-- MEASUREMENT -->
                <h6 class="section-title">
                    <i class="fas fa-ruler-combined"></i> Measurement Details
                </h6>

                <div class="row mb-4">
                    <div class="col-md-4">
                        <label class="form-label">
                            <i class="fas fa-balance-scale"></i> Unit
                        </label>
                        <input type="text" class="form-control" name="unit" placeholder="mg/dL">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">
                            <i class="fas fa-arrows-left-right"></i> Normal Range
                        </label>
                        <input type="text" class="form-control" name="normalRange" placeholder="70 – 100">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">
                            <i class="fas fa-triangle-exclamation"></i> Abnormal Flag
                        </label>
                        <input type="text" class="form-control" name="abnormalFlag" placeholder="H / L">
                    </div>
                </div>

                <!-- REMARKS -->
                <h6 class="section-title">
                    <i class="fas fa-comment-medical"></i> Remarks
                </h6>

                <div class="mb-3">
                    <label class="form-label">
                        <i class="fas fa-user-nurse"></i> Technician Remarks
                    </label>
                    <textarea class="form-control" name="technicianRemarks" rows="3"></textarea>
                </div>

                <div class="mb-4">
                    <label class="form-label">
                        <i class="fas fa-note-sticky"></i> Internal Notes
                    </label>
                    <textarea class="form-control" name="internalNotes" rows="2"></textarea>
                </div>

                <!-- UPLOAD -->
                <h6 class="section-title">
                    <i class="fas fa-file-pdf"></i> Upload Report
                </h6>

                <div class="file-upload mb-4">
                    <i class="fas fa-file-pdf"></i>
                    <p class="mb-2 fw-semibold">Upload PDF Report</p>
                    <input type="file" class="form-control" name="reportFile" accept="application/pdf">
                </div>

                <!-- VERIFY -->
                <div class="form-check mb-4">
                    <input class="form-check-input" type="checkbox" name="verified" id="verified">
                    <label class="form-check-label fw-semibold" for="verified">
                        <i class="fas fa-circle-check text-success me-1"></i> Mark as Verified
                    </label>
                </div>

                <!-- ACTIONS -->
                <div class="footer-actions">
                    <button type="submit" id="submitBtn" class="btn btn-success">
                        <i class="fas fa-save me-1"></i> Save Result
                    </button>

                    <a href="/staff/dashboard" class="btn btn-outline-primary">
                        <i class="fas fa-arrow-left me-1"></i> Back to Dashboard
                    </a>
                </div>

            </form>

        </div>
    </div>
</div>

<!-- JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
function showLoading() {
    const overlay = document.getElementById("loadingOverlay");
    overlay.classList.add("show");
    document.getElementById("submitBtn").disabled = true;
}
</script>

</body>
</html>
