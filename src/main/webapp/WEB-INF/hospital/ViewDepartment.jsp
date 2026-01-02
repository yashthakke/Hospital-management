<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
<head>
    <title>Department Staff Weekly Scheduler</title>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            padding: 30px 20px;
            color: #2c3e50;
            min-height: 100vh;
        }

        .page-container {
            max-width: 1400px;
            margin: 0 auto;
        }

        .page-header {
            text-align: center;
            margin-bottom: 40px;
            animation: slideDown 0.8s ease;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .page-title {
            font-size: 3rem;
            font-weight: 800;
            color: #1a1a1a;
            text-shadow: 0 2px 10px rgba(0,0,0,0.08);
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .page-title i {
            font-size: 2.8rem;
            color: #2c3e50;
        }

        .page-subtitle {
            color: #666;
            font-size: 1.1rem;
            font-weight: 300;
        }

        /* Loading Animation */
        .loader {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(255, 255, 255, 0.95);
            justify-content: center;
            align-items: center;
            z-index: 2000;
            backdrop-filter: blur(5px);
        }

        .loader.show {
            display: flex;
        }

        .loader-content {
            text-align: center;
        }

        .spinner {
            width: 60px;
            height: 60px;
            border: 5px solid #e0e0e0;
            border-top: 5px solid #2c3e50;
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin: 0 auto 20px;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .dots {
            display: flex;
            justify-content: center;
            gap: 8px;
            margin-top: 20px;
        }

        .dot {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background: #2c3e50;
            animation: bounce 1.4s infinite;
        }

        .dot:nth-child(2) {
            animation-delay: 0.2s;
        }

        .dot:nth-child(3) {
            animation-delay: 0.4s;
        }

        @keyframes bounce {
            0%, 80%, 100% {
                transform: scale(0.8);
                opacity: 0.5;
            }
            40% {
                transform: scale(1);
                opacity: 1;
            }
        }

        .loader-text {
            color: #2c3e50;
            font-weight: 600;
            font-size: 1.1rem;
            margin-top: 15px;
        }

        /* Pulse Loading Bar */
        .pulse-bar {
            width: 100%;
            height: 3px;
            background: linear-gradient(90deg, #fff, #2c3e50, #fff);
            background-size: 200% 100%;
            animation: loadingBar 2s infinite;
            margin-bottom: 20px;
        }

        @keyframes loadingBar {
            0% { background-position: -200% 0; }
            100% { background-position: 200% 0; }
        }

        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 35px;
        }

        .stat-card {
            background: #fff;
            border-radius: 18px;
            padding: 25px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            border: 2px solid #f0f0f0;
            transition: all 0.3s ease;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: #2c3e50;
        }

        .stat-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.12);
        }

        .stat-icon {
            font-size: 2.5rem;
            margin-bottom: 10px;
            color: #2c3e50;
        }

        .stat-number {
            font-size: 2rem;
            font-weight: 800;
            color: #1a1a1a;
            margin-bottom: 5px;
        }

        .stat-label {
            color: #666;
            font-weight: 600;
        }

        .table-wrapper {
            background: #fff;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            border: 2px solid #f0f0f0;
            animation: fadeIn 0.6s ease;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 0;
        }

        th {
            background: linear-gradient(90deg, #2c3e50 0%, #34495e 100%);
            color: #fff;
            padding: 18px;
            font-size: 15px;
            font-weight: 700;
            text-align: center;
            letter-spacing: 0.5px;
            border: none;
        }

        th i {
            margin-right: 8px;
            font-size: 1.1rem;
        }

        td {
            padding: 16px 18px;
            font-size: 14px;
            border: none;
        }

        /* Department Row Styling */
        tr.department-row {
            background: linear-gradient(90deg, #ecf0f1, #e8eef2);
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            border-bottom: 2px solid #ddd;
            position: relative;
        }

        tr.department-row::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            bottom: 0;
            width: 4px;
            background: #2c3e50;
            transform: scaleY(0);
            transition: transform 0.3s ease;
        }

        tr.department-row:hover {
            background: linear-gradient(90deg, #dfe6e9, #d5dce0);
            transform: translateX(5px);
            box-shadow: inset 8px 0 15px rgba(44, 62, 80, 0.1);
        }

        tr.department-row:hover::before {
            transform: scaleY(1);
        }

        tr.department-row td {
            padding: 16px 18px;
            color: #1a1a1a;
        }

        tr.department-row .dept-name {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 1.05rem;
        }

        tr.department-row .dept-name i {
            font-size: 1.3rem;
            color: #2c3e50;
        }

        tr.department-row .expand-icon {
            transition: transform 0.3s ease;
            color: #2c3e50;
        }

        tr.department-row.expanded .expand-icon {
            transform: rotate(180deg);
        }

        /* Staff Row Styling */
        tr.staff-row {
            display: none;
            background: #f8f9fa;
            border-bottom: 1px solid #e8e8e8;
        }

        tr.staff-row.show {
            display: table-row;
            animation: slideIn 0.3s ease;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(-10px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        tr.staff-row td {
            padding: 14px 18px;
        }

        .staff-name {
            cursor: pointer;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
            color: #2c3e50;
            transition: all 0.3s ease;
            padding: 8px 12px;
            border-radius: 8px;
        }

        .staff-name:hover {
            background: rgba(44, 62, 80, 0.08);
            transform: translateX(5px);
        }

        .staff-name i:first-child {
            font-size: 1.2rem;
        }

        .staff-name i:last-child {
            margin-left: auto;
            transition: transform 0.3s ease;
        }

        tr.staff-row.schedule-expanded .staff-name i:last-child {
            transform: rotate(180deg);
        }

        /* Weekly Schedule */
        .weekly-schedule {
            background: #fff;
            margin: 15px 0;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }

        .weekly-schedule th {
            background: #ecf0f1;
            color: #2c3e50;
            padding: 14px 10px;
            font-size: 13px;
            font-weight: 700;
            border-right: 1px solid #ddd;
        }

        .weekly-schedule th:last-child {
            border-right: none;
        }

        .weekly-schedule th i {
            margin-right: 4px;
        }

        .weekly-schedule td {
            padding: 12px 10px;
            text-align: center;
            border-right: 1px solid #f0f0f0;
        }

        .weekly-schedule td:last-child {
            border-right: none;
        }

        .shift-card {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            padding: 8px 6px;
            border-radius: 8px;
            background: linear-gradient(135deg, #2c3e50 0%, #34495e 100%);
            color: #fff;
            font-weight: 600;
            font-size: 13px;
            min-height: 40px;
            box-shadow: 0 4px 12px rgba(44, 62, 80, 0.25);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .shift-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            animation: shimmer 2s infinite;
        }

        @keyframes shimmer {
            0% { left: -100%; }
            100% { left: 100%; }
        }

        .shift-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 16px rgba(44, 62, 80, 0.35);
        }

        .shift-card i {
            font-size: 1.1rem;
        }

        .no-shift {
            background: #ecf0f1;
            color: #999;
            font-style: italic;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }

        .no-shift i {
            opacity: 0.5;
        }

        /* Action Buttons */
        .action-cell {
            display: flex;
            gap: 8px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            padding: 10px 16px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 700;
            color: #fff;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            cursor: pointer;
            border: none;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            position: relative;
            overflow: hidden;
        }

        .btn::after {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            background: rgba(255,255,255,0.3);
            border-radius: 50%;
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }

        .btn:hover::after {
            width: 300px;
            height: 300px;
        }

        .btn i {
            font-size: 1rem;
            z-index: 1;
        }

        .btn-time {
            background: linear-gradient(135deg, #2c3e50, #34495e);
        }

        .btn-time:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 16px rgba(44, 62, 80, 0.4);
        }

        .btn-edit {
            background: linear-gradient(135deg, #3498db, #2980b9);
        }

        .btn-edit:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 16px rgba(52, 152, 219, 0.4);
        }

        .btn-delete {
            background: linear-gradient(135deg, #e74c3c, #c0392b);
        }

        .btn-delete:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 16px rgba(231, 76, 60, 0.4);
        }

        /* Modal Styling */
        .modal {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.5);
            justify-content: center;
            align-items: center;
            z-index: 1000;
            backdrop-filter: blur(4px);
        }

        .modal.show {
            display: flex;
            animation: fadeIn 0.3s ease;
        }

        .modal-content {
            width: 90%;
            max-width: 450px;
            background: #fff;
            border-radius: 20px;
            padding: 32px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            animation: slideUp 0.4s ease;
            border: 2px solid #f0f0f0;
            position: relative;
        }

        .modal-content::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: #2c3e50;
            border-radius: 20px 20px 0 0;
        }

        @keyframes slideUp {
            from {
                transform: translateY(40px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        .modal-header {
            font-size: 1.6rem;
            font-weight: 800;
            margin-bottom: 24px;
            color: #1a1a1a;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .modal-header i {
            font-size: 1.8rem;
            color: #2c3e50;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            font-weight: 700;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 8px;
            color: #1a1a1a;
            font-size: 0.95rem;
        }

        .form-group label i {
            color: #2c3e50;
            font-size: 1.1rem;
        }

        .input-wrapper {
            position: relative;
        }

        .input-wrapper i {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #2c3e50;
            font-size: 1.1rem;
            pointer-events: none;
        }

        .modal input, .modal select {
            width: 100%;
            padding: 12px 14px 12px 42px;
            border-radius: 12px;
            border: 2px solid #ddd;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
            background: #f9f9f9;
        }

        .modal input:focus, .modal select:focus {
            outline: none;
            border-color: #2c3e50;
            background: #fff;
            box-shadow: 0 0 0 4px rgba(44, 62, 80, 0.1);
        }

        .modal-actions {
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            margin-top: 28px;
            padding-top: 20px;
            border-top: 2px solid #f0f0f0;
        }

        .btn-save {
            background: linear-gradient(135deg, #27ae60, #229954);
            z-index: 1;
        }

        .btn-save:hover {
            box-shadow: 0 6px 16px rgba(39, 174, 96, 0.4);
        }

        .btn-close {
            background: linear-gradient(135deg, #95a5a6, #7f8c8d);
            z-index: 1;
        }

        .btn-close:hover {
            box-shadow: 0 6px 16px rgba(149, 165, 166, 0.4);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .page-title {
                font-size: 2rem;
            }

            .stats-container {
                grid-template-columns: 1fr;
            }

            th, td {
                padding: 12px 8px;
                font-size: 13px;
            }

            .weekly-schedule td {
                padding: 8px 4px;
            }

            .shift-card {
                font-size: 11px;
                padding: 6px 4px;
            }

            .modal-content {
                max-width: 95%;
            }
        }
    </style>

    <script>
        // Show loading on page load
        window.addEventListener('load', function() {
            document.querySelector('.loader').classList.remove('show');
        });

        // Show loading on form submit
        function showLoader() {
            document.querySelector('.loader').classList.add('show');
        }

        function toggleDepartment(deptId, element) {
            const rows = document.querySelectorAll('.staff-of-' + deptId);
            rows.forEach(r => r.classList.toggle('show'));
            element.classList.toggle('expanded');
        }

        function toggleStaffRow(staffId, element) {
            const rows = document.querySelectorAll('.schedule-of-' + staffId);
            rows.forEach(r => r.classList.toggle('show'));
            const staffRow = element.closest('tr');
            staffRow.classList.toggle('schedule-expanded');
        }

        function openTimeSlotModal(staffId, deptId) {
            document.getElementById("staffId").value = staffId;
            document.getElementById("departmentId").value = deptId;
            document.getElementById("timeSlotModal").classList.add("show");
        }

        function closeModal() {
            document.getElementById("timeSlotModal").classList.remove("show");
        }

        function validateTime() {
            let start = document.getElementById("startTime").value;
            let end = document.getElementById("endTime").value;
            if (start && end && start >= end) {
                alert("End time must be after start time");
                return false;
            }
            showLoader();
            return true;
        }

        // Close modal when clicking outside
        window.addEventListener('click', function(event) {
            const modal = document.getElementById('timeSlotModal');
            if (event.target === modal) {
                closeModal();
            }
        });

        // Show initial loading
        document.addEventListener('DOMContentLoaded', function() {
            setTimeout(function() {
                document.querySelector('.loader').classList.remove('show');
            }, 1500);
        });
    </script>
</head>

<body>

<!-- Loading Animation -->
<div class="loader show">
    <div class="loader-content">
        <div class="pulse-bar"></div>
        <div class="spinner"></div>
        <div class="loader-text">Loading Scheduler...</div>
        <div class="dots">
            <div class="dot"></div>
            <div class="dot"></div>
            <div class="dot"></div>
        </div>
    </div>
</div>

<div class="page-container">
    <div class="page-header">
        <div class="page-title">
            <i class="fas fa-user-clock"></i> Department Staff Scheduler
        </div>
        <div class="page-subtitle">Manage weekly shifts with ease</div>
    </div>

    <div class="table-wrapper">
        <table>
            <thead>
            <tr>
                <th style="width: 5%;"><i class="fas fa-hashtag"></i> #</th>
                <th style="width: 35%;"><i class="fas fa-sitemap"></i> Department / Staff</th>
                <th style="width: 30%;"><i class="fas fa-info-circle"></i> Details</th>
                <th style="width: 30%;"><i class="fas fa-cogs"></i> Actions</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach var="dept" items="${departments}" varStatus="s">
                <tr class="department-row" onclick="toggleDepartment(${dept.departmentId}, this)">
                    <td>${s.index + 1}</td>
                    <td>
                        <div class="dept-name">
                            <i class="fas fa-folder-open"></i>
                            ${dept.departmentName}
                            <i class="fas fa-chevron-down expand-icon" style="margin-left: auto;"></i>
                        </div>
                    </td>
                    <td>
                        <span style="color: #2c3e50; font-weight: 700;">
                            ${fn:length(dept.staffList)} Staff Members
                        </span>
                    </td>
                    <td></td>
                </tr>

                <c:forEach var="staff" items="${dept.staffList}">
                    <tr class="staff-row staff-of-${dept.departmentId}">
                        <td></td>
                        <td>
                            <div class="staff-name" onclick="toggleStaffRow(${staff.staffId}, this)">
                                <i class="fas fa-user-nurse"></i>
                                <span>${staff.loginUser.username}</span>
                                <i class="fas fa-chevron-down"></i>
                            </div>
                        </td>
                        <td><i class="fas fa-envelope" style="color: #2c3e50;"></i> ${staff.loginUser.email}</td>
                        <td>
                            <div class="action-cell">
                                <a class="btn btn-time" href="javascript:void(0)" onclick="openTimeSlotModal('${staff.staffId}','${dept.departmentId}')">
                                    <i class="fas fa-clock"></i> Assign Shift
                                </a>
                            </div>
                        </td>
                    </tr>

                    <tr class="staff-row schedule-of-${staff.staffId}">
                        <td colspan="4" style="padding:0; background: #f8f9fa;">
                            <table class="weekly-schedule">
                                <tr>
                                    <c:set var="weekStart" value="${schedules[0].weekStartDate}" />
                                    <c:forEach var="i" begin="0" end="6">
                                        <th>
                                            <i class="fas fa-calendar-day"></i>
                                            <br>
                                            <c:out value="${weekStart.plusDays(i)}" />
                                        </th>
                                    </c:forEach>
                                </tr>
                                <tr>
                                    <c:forEach var="i" begin="0" end="6">
                                        <td>
                                            <c:set var="currentDate" value="${weekStart.plusDays(i)}" />
                                            <c:set var="hasShift" value="false" />
                                            <c:forEach var="sch" items="${schedules}">
                                                <c:if test="${sch.staff.staffId == staff.staffId && sch.weekStartDate.equals(currentDate)}">
                                                    <div class="shift-card">
                                                        <i class="fas fa-clock"></i>
                                                        ${sch.shiftStartTime} - ${sch.shiftEndTime}
                                                    </div>
                                                    <c:set var="hasShift" value="true"/>
                                                </c:if>
                                            </c:forEach>
                                            <c:if test="${!hasShift}">
                                                <div class="shift-card no-shift">
                                                    <i class="fas fa-minus"></i> No Shift
                                                </div>
                                            </c:if>
                                        </td>
                                    </c:forEach>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </c:forEach>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<!-- Modal -->
<div class="modal" id="timeSlotModal">
    <div class="modal-content">
        <div class="modal-header">
            <i class="fas fa-clock"></i> Assign Weekly Shift
        </div>

        <form action="/saveWeeklyShift" method="post" onsubmit="return validateTime()">
            <input type="hidden" id="staffId" name="staffId">
            <input type="hidden" id="departmentId" name="departmentId">

            <div class="form-group">
                <label><i class="fas fa-calendar"></i> Start Date</label>
                <div class="input-wrapper">
                    <i class="fas fa-calendar-alt"></i>
                    <input type="date" name="weekStartDate" required>
                </div>
            </div>

            <div class="form-group">
                <label><i class="fas fa-hourglass-start"></i> Start Time</label>
                <div class="input-wrapper">
                    <i class="fas fa-play-circle"></i>
                    <input type="time" id="startTime" name="shiftStartTime" step="900" required>
                </div>
            </div>

            <div class="form-group">
                <label><i class="fas fa-hourglass-end"></i> End Time</label>
                <div class="input-wrapper">
                    <i class="fas fa-stop-circle"></i>
                    <input type="time" id="endTime" name="shiftEndTime" step="900" required>
                </div>
            </div>

            <div class="modal-actions">
                <button type="button" class="btn btn-close" onclick="closeModal()">
                    <i class="fas fa-times"></i> Cancel
                </button>
                <button type="submit" class="btn btn-save">
                    <i class="fas fa-save"></i> Save Schedule
                </button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>