<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    java.time.LocalDate today = java.time.LocalDate.now();
    request.setAttribute("today", today);
%>

<html>
<head>

    <!-- Google Fonts & FontAwesome -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">

    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background: #f3f6f9;
            color: #2c3e50;
            margin: 0;
            padding: 40px 20px;
            overflow-x: hidden;
        }

        /* Loading overlay */
        #loadingOverlay {
            position: fixed;
            width: 100%;
            height: 100%;
            background: rgba(255,255,255,0.95);
            top: 0; left: 0;
            z-index: 9999;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
        }
        #loadingOverlay i {
            font-size: 50px;
            color: #1976d2;
            animation: spin 1.5s linear infinite;
        }
        #loadingOverlay p {
            margin-top: 15px;
            font-size: 18px;
            color: #1976d2;
            font-weight: 500;
        }
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        h2 {
            text-align: center;
            color: #0d47a1;
            font-size: 32px;
            margin-bottom: 30px;
            font-weight: 700;
            letter-spacing: 1px;
        }

        .back-btn {
            display: inline-block;
            margin-bottom: 20px;
            padding: 10px 20px;
            background: #546e7a;
            color: #fff;
            text-decoration: none;
            font-weight: 500;
            border-radius: 8px;
            transition: 0.3s;
        }
        .back-btn:hover { 
            background: #37474f; 
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
        }

        table.dataTable {
            border-radius: 16px;
            overflow: hidden;
            width: 100%;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            background: #ffffff;
        }

        table.dataTable thead {
            background: #1976d2;
            color: #fff;
            font-weight: 600;
            font-size: 0.95rem;
        }

        table.dataTable th, table.dataTable td {
            padding: 14px 16px;
            font-size: 0.92rem;
            text-align: center;
        }

        table.dataTable tbody tr {
            transition: all 0.3s ease;
            cursor: pointer;
        }

        table.dataTable tbody tr:hover {
            transform: translateY(-5px) scale(1.01);
            box-shadow: 0 12px 25px rgba(0,0,0,0.12);
        }

        /* Status badges */
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.85rem;
            color: #fff;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }
        .status-pending { background-color: #fbc02d; }
        .status-completed { background-color: #2e7d32; }
        .status-cancelled { background-color: #c62828; }

        /* Buttons */
        .edit-btn, .followup-btn {
            padding: 6px 12px;
            border-radius: 8px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-weight: 500;
            transition: 0.3s;
        }

        .edit-btn {
            background: #1976d2;
            color: #fff;
        }
        .edit-btn:hover {
            background: #1565c0;
            transform: translateY(-2px) scale(1.05);
            box-shadow: 0 6px 15px rgba(0,0,0,0.15);
        }

        .followup-btn {
            background: #ff9800;
            color: #fff;
        }
        .followup-btn:hover {
            background: #fb8c00;
            transform: translateY(-2px) scale(1.05);
            box-shadow: 0 6px 15px rgba(0,0,0,0.15);
        }

        /* Tooltip for Emergency */
        .tooltip { position: relative; display: inline-block; cursor: pointer; }
        .tooltip .tooltiptext {
            visibility: hidden;
            width: 70px;
            color: #fff;
            text-align: center;
            padding: 6px 8px;
            border-radius: 6px;
            position: absolute;
            z-index: 1;
            bottom: 125%;
            opacity: 0;
            transition: opacity 0.3s;
            font-size: 12px;
        }
        .tooltip:hover .tooltiptext { visibility: visible; opacity: 1; }
        .tooltip-emergency .tooltiptext { background: #e53935; }
        .tooltip-normal .tooltiptext { background: #607d8b; }

        td i { margin-right: 4px; color: #1976d2; }
    </style>
</head>

<body>

<!-- Loading Animation -->
<div id="loadingOverlay">
    <i class="fa-solid fa-spinner"></i>
    <p>Loading Appointments...</p>
</div>

<a href="doctorDashboard" class="back-btn">← Back</a>
<h2>Patient Appointments  details</h2>

<table id="appointmentsTable" class="display">
    <thead>
        <tr>
            <th>Patient Name</th>
            <th>Phone</th>
            <th>Date</th>
            <th>Time</th>
            <th>Reason</th>
            <th>Visit Type</th>
            <th>Emergency</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
    </thead>
    <tbody>
    <c:forEach var="a" items="${appointment}">
        <tr>
            <td><i class="fa-solid fa-user"></i> ${a.patient.fullName}</td>
            <td><i class="fa-solid fa-phone"></i> ${a.patient.phone}</td>
            <td><i class="fa-solid fa-calendar"></i> ${a.requestDate}</td>
            <td><i class="fa-solid fa-clock"></i> ${a.requestTime}</td>
            <td><i class="fa-solid fa-notes-medical"></i> ${a.reasonForVisit}</td>
            <td><i class="fa-solid fa-stethoscope"></i> ${a.visitType}</td>
            <td>
                <div class="tooltip ${a.emergency ? 'tooltip-emergency' : 'tooltip-normal'}">
                    <i class="fa-solid fa-triangle-exclamation"></i>
                    <span class="tooltiptext">
                        <c:choose>
                            <c:when test="${a.emergency}">Yes</c:when>
                            <c:otherwise>No</c:otherwise>
                        </c:choose>
                    </span>
                </div>
            </td>
            <td>
                <c:choose>
                    <c:when test="${a.status == 'Pending'}">
                        <span class="status-badge status-pending"><i class="fa-solid fa-hourglass-half"></i> Pending</span>
                    </c:when>
                    <c:when test="${a.status == 'Completed'}">
                        <span class="status-badge status-completed"><i class="fa-solid fa-check"></i> Completed</span>
                    </c:when>
                    <c:when test="${a.status == 'Cancelled'}">
                        <span class="status-badge status-cancelled"><i class="fa-solid fa-xmark"></i> Cancelled</span>
                    </c:when>
                </c:choose>
            </td>
            <td>
                <c:choose>
                    <c:when test="${a.status == 'Completed'}">
                        <a href="followUpAppointment?appointmentId=${a.appointmentId}" class="followup-btn">
                            <i class="fa-solid fa-plus"></i> Follow Up
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="editAppointment?appointmentId=${a.appointmentId}" class="edit-btn">
                            <i class="fa-solid fa-pen-to-square"></i> Edit
                        </a>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

<script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>

<script>
$(document).ready(function() {
    $('#appointmentsTable').DataTable({
        "pageLength": 10,
        "order": [[2, "asc"]],
        "columnDefs": [
            { "orderable": false, "targets": [6, 7, 8] }
        ],
        "language": {
            "search": "🔍 Search Appointments:"
        }
    });

    // Hide loading overlay once the table is ready
    $('#loadingOverlay').fadeOut(500);
});
</script>

</body>
</html>
