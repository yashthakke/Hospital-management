<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Lab Test Results</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>
/* ================= BODY & CARD ================= */
body {
    background: linear-gradient(135deg, #f5f7fa, #c3cfe2);
    font-family: 'Poppins', sans-serif;
}

.card {
    border-radius: 20px;
    box-shadow: 0 15px 50px rgba(0,0,0,0.15);
    overflow: hidden;
    animation: fadeIn 1s ease;
}

.card-header {
    background: linear-gradient(135deg, #4e54c8, #8f94fb);
    color: white;
    font-weight: 600;
    font-size: 1.3rem;
}

/* ================= TABLE ================= */
.table thead th {
    background: linear-gradient(135deg, #6a11cb, #2575fc);
    color: white;
}

.table tbody tr.table-danger {
    background-color: #fde2e1 !important;
}

.table tbody tr:hover {
    background-color: rgba(255, 255, 255, 0.2);
}

/* ================= BLINKING ================= */
.blink {
    animation: blink 1s infinite;
    color: #d32f2f;
    font-weight: bold;
}

@keyframes blink {
    50% { visibility: hidden; }
}

/* ================= BADGES ================= */
.badge-normal {
    background-color: #2e7d32;
    color: white;
}
.badge-abnormal {
    background-color: #f9a825;
    color: white;
}
.badge-critical {
    background-color: #c62828;
    color: white;
}

/* ================= ICON COLORS ================= */
.icon-normal { color: #2e7d32; }
.icon-abnormal { color: #f9a825; }
.icon-critical { color: #c62828; }

/* ================= LOADING ANIMATION ================= */
#loading {
    position: fixed;
    width: 100%;
    height: 100%;
    background: rgba(245, 247, 250, 0.9);
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 9999;
}

.spinner {
    border: 8px solid #f3f3f3;
    border-top: 8px solid #4e54c8;
    border-radius: 50%;
    width: 80px;
    height: 80px;
    animation: spin 1.5s linear infinite;
}

@keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
}

/* ================= FADE IN ================= */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px);}
    to { opacity: 1; transform: translateY(0);}
}
</style>
</head>

<body>

<!-- LOADING ANIMATION -->
<div id="loading">
    <div class="spinner"></div>
</div>

<div class="container mt-5" style="display:none;" id="mainContent">
    <div class="card">
        <div class="card-header">
            <i class="fas fa-vials me-2"></i> Lab Test Results
        </div>
        <div class="card-body">
            <table class="table table-striped table-hover align-middle">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Patient</th>
                        <th>Doctor</th>
                        <th>Test Name</th>
                        <th>Result</th>
                        <th>Unit</th>
                        <th>Normal Range</th>
                        <th>Status</th>
                        <th>Notes</th>
                        <th>Date</th>
                        <th>Report</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="r" items="${testlist}" varStatus="s">
                        <tr class="${r.abnormalFlag == 'CRITICAL' ? 'table-danger' : ''}">
                            <td>${s.index + 1}</td>

                            <!-- Patient Username -->
                            <td>
                                <c:if test="${r.labRequest != null && r.labRequest.patient != null}">
                                    <i class="fas fa-user icon-normal"></i> ${r.labRequest.patient.loginUser.username}
                                </c:if>
                            </td>

                            <!-- Doctor Username -->
                            <td>
                                <c:if test="${r.labRequest != null && r.labRequest.doctor != null}">
                                    <i class="fas fa-user-doctor icon-normal"></i> ${r.labRequest.doctor.loginUser.username}
                                </c:if>
                            </td>

                            <!-- Test Name -->
                            <td>${r.test.name}</td>

                            <!-- Result -->
                            <td>
                                <c:choose>
                                    <c:when test="${r.abnormalFlag != null}">
                                        <span class="blink">${r.resultValue}</span>
                                    </c:when>
                                    <c:otherwise>
                                        ${r.resultValue}
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>${r.unit}</td>

                            <!-- Normal Range Tooltip -->
                            <td>
                                <span data-bs-toggle="tooltip" title="${r.normalRange}">
                                    <i class="fas fa-circle-info icon-normal"></i> ${r.normalRange}
                                </span>
                            </td>

                            <!-- Status Badge & Icon -->
                            <td>
                                <c:choose>
                                    <c:when test="${r.abnormalFlag == 'CRITICAL'}">
                                        <i class="fas fa-exclamation-circle icon-critical"></i>
                                        <span class="badge badge-critical">CRITICAL</span>
                                    </c:when>
                                    <c:when test="${r.abnormalFlag != null}">
                                        <i class="fas fa-exclamation-triangle icon-abnormal"></i>
                                        <span class="badge badge-abnormal">ABNORMAL</span>
                                    </c:when>
                                    <c:otherwise>
                                        <i class="fas fa-check-circle icon-normal"></i>
                                        <span class="badge badge-normal">NORMAL</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <!-- Internal Notes -->
                            <td>${r.internalNotes}</td>

                            <!-- Result Date -->
                            <td>${r.resultDate}</td>

                            <!-- PDF Report -->
                            <td>
                                <c:if test="${r.resultPdfPath != null && r.resultPdfPath != ''}">
                                    <a href="${r.resultPdfPath}" target="_blank" class="btn btn-sm btn-primary">
                                        <i class="fas fa-file-pdf"></i> View
                                    </a>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <a href="/staff/dashboard" class="btn btn-outline-secondary mt-3">
                <i class="fas fa-arrow-left"></i> Back to Dashboard
            </a>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Initialize tooltips
    var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
    tooltipTriggerList.map(function (tooltipTriggerEl) {
        return new bootstrap.Tooltip(tooltipTriggerEl);
    });

    // Smooth loading animation
    window.addEventListener('load', function() {
        document.getElementById('loading').style.display = 'none';
        document.getElementById('mainContent').style.display = 'block';
    });
</script>

</body>
</html>
