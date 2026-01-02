<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Follow-ups</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>
/* ===== BODY ===== */
body {
    background: linear-gradient(145deg, #d7f0fa, #f0eafc);
    font-family: 'Poppins', sans-serif;
    min-height: 100vh;
    position: relative;
    overflow-x: hidden;
}

/* ===== LOADER ===== */
#loader {
    position: fixed;
    width: 100%;
    height: 100%;
    background: linear-gradient(145deg, #ffffff, #e8f0fe);
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 9999;
    transition: opacity 0.5s ease;
}
#loader.hidden {
    opacity: 0;
    pointer-events: none;
}
.loader-spinner {
    width: 4rem;
    height: 4rem;
    border: 6px solid #e0e0e0;
    border-top-color: #6f42c1;
    border-radius: 50%;
    animation: spin 1s linear infinite;
}
@keyframes spin {
    to { transform: rotate(360deg); }
}

/* ===== HEADER ===== */
.header {
    text-align: center;
    margin-top: 30px;
    margin-bottom: 40px;
}
.header h2 {
    font-weight: 700;
    background: linear-gradient(90deg, #ff6a00, #ee0979, #ff6a00);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    animation: gradientPulse 4s ease infinite;
}
@keyframes gradientPulse {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
}

/* ===== PATIENT CARD ===== */
.patient-card {
    background: linear-gradient(135deg, #ffffff, #f3f0ff);
    border-radius: 20px;
    padding: 25px;
    margin-bottom: 30px;
    text-align: center;
    box-shadow: 0 12px 25px rgba(0,0,0,0.1);
    transition: transform 0.3s, box-shadow 0.3s;
}
.patient-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 18px 35px rgba(0,0,0,0.15);
}
.patient-card h4 {
    font-weight: 600;
    color: #6f42c1;
}
.patient-card p {
    color: #333;
    margin: 3px 0;
}

/* ===== TABLE ===== */
.table-wrapper {
    max-width: 100%;
    overflow-x: auto;
}
table.table {
    border-collapse: separate;
    border-spacing: 0 12px;
    width: 100%;
}
table.table th, table.table td {
    text-align: center;
    vertical-align: middle;
    padding: 14px;
}
table.table th {
    background: linear-gradient(135deg, #ff6a00, #ee0979);
    color: white;
    border-radius: 12px;
}
table.table tbody tr {
    border-radius: 12px;
    transition: transform 0.3s, box-shadow 0.3s;
    background: linear-gradient(135deg, #ffffff, #f9f6ff);
    cursor: pointer;
}
table.table tbody tr:hover {
    transform: translateY(-2px);
    box-shadow: 0 12px 25px rgba(0,0,0,0.1);
}
table.table tbody tr:nth-child(even) {
    background: linear-gradient(135deg, #f3f0ff, #e6e0ff);
}

/* ===== STATUS BADGES ===== */
.status-scheduled { color: white; background-color: #0d6efd; font-weight: 500; border-radius: 8px; padding: 6px 14px; }
.status-cancelled { color: white; background-color: #dc3545; font-weight: 500; border-radius: 8px; padding: 6px 14px; }

/* ===== EXPANDABLE ROW ===== */
.expandable-row {
    display: none;
    background: #fef9ff;
    border-radius: 12px;
    box-shadow: inset 0 0 10px rgba(0,0,0,0.05);
}
.expandable-row td {
    text-align: left;
    padding: 15px;
    animation: slideDown 0.4s ease;
}

/* ===== ICONS ===== */
td i {
    margin-right: 6px;
    color: #ff6a00;
}

/* ===== RESPONSIVE ===== */
@media (max-width: 768px) {
    table.table th, table.table td {
        font-size: 13px;
        padding: 8px;
    }
    .patient-card {
        padding: 20px;
    }
}

/* ===== SLIDE ANIMATION ===== */
@keyframes slideDown {
    0% { opacity: 0; transform: translateY(-10px); }
    100% { opacity: 1; transform: translateY(0); }
}
</style>
</head>
<body>

<!-- LOADER -->
<div id="loader">
    <div class="loader-spinner"></div>
</div>

<div class="container mt-4" id="content" style="display:none;">

    <!-- Header -->
    <div class="header">
        <h2><i class="fas fa-calendar-check"></i> My Follow-ups</h2>
    </div>

    <!-- Patient Card -->
    <c:if test="${not empty follows}">
        <div class="patient-card">
            <h4><i class="fas fa-user"></i> ${follows[0].patient.loginUser.username}</h4>
            <p>${follows[0].patient.loginUser.email}</p>
        </div>
    </c:if>
    <c:if test="${empty follows}">
        <div class="alert alert-info text-center">No pending follow-ups found.</div>
    </c:if>

    <!-- Follow-up Table -->
    <c:if test="${not empty follows}">
        <div class="table-wrapper">
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Doctor</th>
                        <th>Date</th>
                        <th>Time</th>
                        <th>Reason</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="f" items="${follows}" varStatus="s">
                        <!-- Main row -->
                        <tr class="main-row" data-target="#details${s.index}">
                            <td>${s.index + 1}</td>
                            <td><strong>${f.doctor.loginUser.username}</strong></td>
                            <td>${f.followupDate}</td>
                            <td>${f.followupTime}</td>
                            <td>${f.reason}</td>
                          <td>
    <c:choose>
        <c:when test="${f.status eq 'COMPLETED'}">
            <span class="badge bg-success">${f.status}</span>
            <a href="viewfollowpatientAppointment?id=${f.id}" 
               class="btn btn-sm btn-primary ms-2">
                View
            </a>
        </c:when>

        <c:otherwise>
            <span class="badge bg-warning text-dark">${f.status}</span>
            <a href="reschedule?id=${f.id}" 
               class="btn btn-sm btn-outline-warning ms-2">
                Reschedule
            </a>
        </c:otherwise>
    </c:choose>
</td>
                          
                        </tr>
                        <!-- Expandable details row -->
                        <tr class="expandable-row" id="details${s.index}">
                            <td colspan="6">
                                <strong>Doctor Details:</strong><br>
                                <i class="fas fa-user-md"></i> Name: ${f.doctor.loginUser.username}<br>
                                <i class="fas fa-briefcase-medical"></i> Specialization: ${f.doctor.specialization}<br>
                                <i class="fas fa-envelope"></i> Email: ${f.doctor.loginUser.email}<br><br>
                                <strong>Notes:</strong> ${f.notes != null ? f.notes : "No notes"}
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Hide loader and show content
    window.addEventListener('load', function(){
        document.getElementById('loader').classList.add('hidden');
        setTimeout(() => {
            document.getElementById('content').style.display = 'block';
        }, 500);
    });

    // Expand/collapse rows with slide effect
    document.querySelectorAll('.main-row').forEach(row => {
        row.addEventListener('click', () => {
            const target = document.querySelector(row.getAttribute('data-target'));
            if(target.style.display === 'table-row') {
                target.style.display = 'none';
            } else {
                target.style.display = 'table-row';
                target.style.animation = 'slideDown 0.4s ease';
            }
        });
    });
</script>

</body>
</html>
