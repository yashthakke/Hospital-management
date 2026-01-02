<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctor View - Patient Lab Results</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>
/* ===== PAGE BACKGROUND ===== */
body {
    background: linear-gradient(135deg, #eef3ff, #f8f9fa);
    font-family: 'Poppins', sans-serif;
}

/* ===== LOADING OVERLAY ===== */
#loading-overlay {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(255,255,255,0.9);
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 9999;
}
.loader {
    border: 8px solid #f3f3f3;
    border-top: 8px solid #e83e8c; /* old pink */
    border-radius: 50%;
    width: 70px;
    height: 70px;
    animation: spin 1s linear infinite;
}
@keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }

/* ===== CARD STYLING ===== */
.card, .table {
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.12);
}

/* ===== BLINKING RESULTS ===== */
.blink {
    animation: blink 1s infinite;
    font-weight: bold;
    color: #dc3545; /* red */
}
@keyframes blink { 50% { visibility: hidden; } }

/* ===== STICKY DOCTOR CARD ===== */
.sticky-card {
    position: sticky;
    top: 20px;
    z-index: 10;
}

/* ===== SCROLLABLE TABLE ===== */
.table-wrapper {
    max-height: 500px;
    overflow-y: auto;
}

/* ===== STATUS BADGES ===== */
.status-normal { color: white; background-color: #e83e8c; font-weight: 500; border-radius: 5px; padding: 4px 8px; }
.status-abnormal { color: black; background-color: #ffc107; font-weight: 500; border-radius: 5px; padding: 4px 8px; }
.status-critical { color: white; background-color: #dc3545; font-weight: 500; border-radius: 5px; padding: 4px 8px; }

/* ===== TABLE HEADER ICONS ===== */
th i {
    margin-right: 6px;
    background: linear-gradient(90deg, #0d6efd, #6610f2, #0dcaf0, #0d6efd);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    animation: gradientPulse 3s ease infinite;
}
@keyframes gradientPulse {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
}

/* ===== TABLE FORMATTING ===== */
table.table {
    border-collapse: separate;
    border-spacing: 0 10px;
    width: 100%;
    background: linear-gradient(135deg, #ffffff, #f3f4ff);
}
table.table tbody tr {
    background-color: #ffffff;
    border-radius: 10px;
    transition: transform 0.2s, box-shadow 0.2s;
}
table.table tbody tr:hover {
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}
table.table tbody tr td {
    vertical-align: middle;
    text-align: center;
}

/* ===== PDF BUTTON ===== */
a.btn-pdf {
    background-color: #f8c6d1;
    color: #721c24;
    border: none;
    font-weight: 500;
}
a.btn-pdf:hover {
    background-color: #f5aebf;
    color: white;
}
</style>
</head>
<body>

<!-- Loading Overlay -->
<div id="loading-overlay">
    <div class="loader"></div>
</div>

<div class="container mt-4">

    <div class="row">
        <!-- Doctor Info Card -->
        <div class="col-md-3 mb-3">
            <div class="card sticky-card p-3">
                <h5><i class="fas fa-user-doctor"></i> Doctor Info</h5>
                <hr>
                <c:if test="${not empty schedules}">
                    <p><i class="fas fa-user"></i> ${schedules[0].labRequest.doctor.loginUser.username}</p>
                    <p><i class="fas fa-stethoscope"></i> ${schedules[0].labRequest.doctor.specialization}</p>
                    <p><i class="fas fa-envelope"></i> ${schedules[0].labRequest.doctor.loginUser.email}</p>
                </c:if>
            </div>
        </div>

        <!-- Table of Patient Lab Results -->
        <div class="col-md-9">
            <div class="card p-3">
                <h4 class="mb-3"><i class="fas fa-vials"></i> Patient Lab Results</h4>
                <div class="table-wrapper">
                    <table class="table table-hover align-middle">
                        <thead class="table-dark">
                            <tr>
                                <th><i class="fas fa-hashtag"></i> #</th>
                                <th><i class="fas fa-user"></i> Patient</th>
                                <th><i class="fas fa-vial"></i> Test</th>
                                <th><i class="fas fa-square-poll-vertical"></i> Result</th>
                                <th><i class="fas fa-balance-scale"></i> Unit</th>
                                <th><i class="fas fa-info-circle"></i> Normal Range</th>
                                <th><i class="fas fa-circle-exclamation"></i> Status</th>
                                <th><i class="fas fa-file-pdf"></i> Report</th>
                                <th><i class="fas fa-sticky-note"></i> Notes</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="r" items="${schedules}" varStatus="s">
                                <tr>
                                    <td>${s.index + 1}</td>
                                    <td><i class="fas fa-user"></i> ${r.labRequest.patient.loginUser.username}</td>
                                    <td>${r.test.name}</td>

                                    <!-- Result Value: Blink if abnormal/critical, normal is static pink -->
                                    <td>
                                        <c:choose>
                                            <c:when test="${r.abnormalFlag == 'CRITICAL' || r.abnormalFlag == 'ABNORMAL'}">
                                                <span class="blink">${r.resultValue}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span style="color:#e83e8c; font-weight:bold;">${r.resultValue}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td>${r.unit}</td>

                                    <td>
                                        <span data-bs-toggle="tooltip" title="${r.normalRange}">
                                            ${r.normalRange}
                                        </span>
                                    </td>

                                    <td>
                                        <c:choose>
                                            <c:when test="${r.abnormalFlag == 'CRITICAL'}">
                                                <span class="status-critical">CRITICAL</span>
                                            </c:when>
                                            <c:when test="${r.abnormalFlag == 'ABNORMAL'}">
                                                <span class="status-abnormal">ABNORMAL</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="status-normal">NORMAL</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td>
                                        <c:if test="${r.resultPdfPath != null && r.resultPdfPath != ''}">
                                            <a href="${r.resultPdfPath}" target="_blank" class="btn btn-sm btn-pdf">
                                                <i class="fas fa-file-pdf"></i> View
                                            </a>
                                        </c:if>
                                    </td>

                                    <td>${r.internalNotes}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
// Enable tooltips
var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
tooltipTriggerList.map(function (tooltipTriggerEl) {
  return new bootstrap.Tooltip(tooltipTriggerEl);
});

// Hide loader when page is fully loaded
window.addEventListener('load', function() {
    document.getElementById('loading-overlay').style.display = 'none';
});
</script>
</body>
</html>
