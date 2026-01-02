<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>My Patients</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #1a365d 0%, #2d5a8c 50%, #1e40af 100%);
            min-height: 100vh;
            padding: 40px 20px;
            position: relative;
            overflow-x: hidden;
        }

        /* Animated background */
        body::before {
            content: '';
            position: fixed;
            top: -50%;
            right: -50%;
            width: 600px;
            height: 600px;
            background: radial-gradient(circle, rgba(59, 130, 246, 0.2) 0%, transparent 70%);
            border-radius: 50%;
            animation: float 15s ease-in-out infinite;
            z-index: 0;
        }

        body::after {
            content: '';
            position: fixed;
            bottom: -30%;
            left: -30%;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(96, 165, 250, 0.15) 0%, transparent 70%);
            border-radius: 50%;
            animation: float-reverse 20s ease-in-out infinite;
            z-index: 0;
        }

        @keyframes float {
            0%, 100% { transform: translate(0, 0); }
            50% { transform: translate(40px, -40px); }
        }

        @keyframes float-reverse {
            0%, 100% { transform: translate(0, 0); }
            50% { transform: translate(-40px, 40px); }
        }

        .page-wrapper {
            position: relative;
            z-index: 10;
            max-width: 1400px;
            margin: 0 auto;
        }

        .header-section {
            text-align: center;
            margin-bottom: 50px;
            animation: slideDown 0.7s cubic-bezier(0.34, 1.56, 0.64, 1);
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

        h2 {
            color: white;
            font-size: 42px;
            font-weight: 800;
            margin-bottom: 12px;
            letter-spacing: -0.5px;
            text-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
        }

        .header-subtitle {
            color: rgba(255, 255, 255, 0.85);
            font-size: 16px;
            font-weight: 500;
            letter-spacing: 0.5px;
        }

        .table-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 35px;
            box-shadow: 0 30px 80px rgba(0, 0, 0, 0.25), 0 0 1px rgba(255, 255, 255, 0.5) inset;
            border: 1px solid rgba(255, 255, 255, 0.3);
            overflow: hidden;
            animation: tableSlideUp 0.8s cubic-bezier(0.34, 1.56, 0.64, 1);
        }

        @keyframes tableSlideUp {
            from {
                opacity: 0;
                transform: translateY(50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .table-wrapper {
            overflow-x: auto;
            scrollbar-width: thin;
            scrollbar-color: #3b82f6 #e5e7eb;
        }

        .table-wrapper::-webkit-scrollbar {
            height: 8px;
        }

        .table-wrapper::-webkit-scrollbar-track {
            background: #e5e7eb;
            border-radius: 10px;
        }

        .table-wrapper::-webkit-scrollbar-thumb {
            background: #3b82f6;
            border-radius: 10px;
        }

        .table-wrapper::-webkit-scrollbar-thumb:hover {
            background: #1e40af;
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            min-width: 900px;
        }

        thead {
            background: linear-gradient(90deg, #1e3a8a 0%, #1e40af 100%);
        }

        th {
            padding: 18px 16px;
            color: white;
            font-weight: 700;
            text-align: left;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            position: sticky;
            top: 0;
            z-index: 5;
        }

        th i {
            margin-right: 8px;
            opacity: 0.9;
        }

        td {
            padding: 16px;
            border-bottom: 1px solid #e5e7eb;
            font-size: 14px;
            color: #1f2937;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        tbody tr {
            animation: rowFadeIn 0.5s ease backwards;
        }

        tbody tr:nth-child(1) { animation-delay: 0.1s; }
        tbody tr:nth-child(2) { animation-delay: 0.15s; }
        tbody tr:nth-child(3) { animation-delay: 0.2s; }
        tbody tr:nth-child(4) { animation-delay: 0.25s; }
        tbody tr:nth-child(5) { animation-delay: 0.3s; }
        tbody tr:nth-child(n+6) { animation-delay: 0.35s; }

        @keyframes rowFadeIn {
            from {
                opacity: 0;
                transform: translateX(-20px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        tbody tr {
            transition: all 0.3s ease;
            border-radius: 12px;
        }

        tbody tr:hover {
            background: linear-gradient(90deg, #f0f4f8 0%, #dbeafe 100%);
            transform: translateX(4px);
            box-shadow: 0 4px 12px rgba(59, 130, 246, 0.1);
        }

        td i {
            margin-right: 8px;
            color: #3b82f6;
            font-size: 15px;
        }

        /* Status badges */
        .status-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 14px;
            border-radius: 20px;
            font-weight: 700;
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            color: white;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            transition: all 0.3s ease;
        }

        .status-badge:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.2);
        }

        .status-Pending {
            background: linear-gradient(135deg, #fbbf24, #f59e0b);
        }

        .status-Completed {
            background: linear-gradient(135deg, #10b981, #059669);
        }

        .status-Cancelled {
            background: linear-gradient(135deg, #ef4444, #dc2626);
        }

        .status-Accepted {
            background: linear-gradient(135deg, #3b82f6, #1e40af);
        }

        /* View button */
        .btn-view {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 10px 18px;
            background: linear-gradient(135deg, #3b82f6, #1e40af);
            color: white;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 700;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            cursor: pointer;
            border: none;
            box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);
            position: relative;
            overflow: hidden;
        }

        .btn-view::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
            transition: left 0.5s;
        }

        .btn-view:hover::before {
            left: 100%;
        }

        .btn-view:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(59, 130, 246, 0.4);
            background: linear-gradient(135deg, #1e40af, #1e3a8a);
        }

        .btn-view:active {
            transform: translateY(-1px);
        }

        .btn-view i {
            margin-right: 4px;
        }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #6b7280;
        }

        .empty-state i {
            font-size: 48px;
            color: #d1d5db;
            margin-bottom: 15px;
            display: block;
        }

        .empty-state p {
            font-size: 16px;
            margin-top: 10px;
        }

        /* Loading skeleton */
        .loading-skeleton {
            background: linear-gradient(90deg, #f0f0f0 25%, #e0e0e0 50%, #f0f0f0 75%);
            background-size: 200% 100%;
            animation: loading 1.5s infinite;
            border-radius: 8px;
        }

        @keyframes loading {
            0% { background-position: 200% 0; }
            100% { background-position: -200% 0; }
        }

        /* Responsive */
        @media screen and (max-width: 1024px) {
            h2 { font-size: 36px; }
            .table-container { padding: 25px; }
            th, td { padding: 14px 12px; font-size: 13px; }
        }

        @media screen and (max-width: 768px) {
            body { padding: 25px 15px; }
            h2 { font-size: 28px; }
            .table-container { padding: 20px; }
            th, td { padding: 12px 8px; font-size: 12px; }
            th { font-size: 10px; }
            .btn-view { padding: 8px 12px; font-size: 10px; }
            td i { margin-right: 4px; }
            .status-badge { padding: 6px 10px; font-size: 10px; }
        }

        @media screen and (max-width: 480px) {
            body { padding: 20px 10px; }
            h2 { font-size: 24px; margin-bottom: 8px; }
            .header-subtitle { font-size: 13px; }
            .table-container { padding: 15px; }
            th, td { padding: 10px 6px; font-size: 11px; }
            .btn-view { padding: 6px 10px; font-size: 9px; gap: 3px; }
        }

        /* Print styles */
        @media print {
            body { background: white; }
            .table-container { box-shadow: none; border: 1px solid #ddd; }
            .btn-view { display: none; }
        }
    </style>
</head>
<body>
    <div class="page-wrapper">
        <div class="header-section">
            <h2><i class="fas fa-stethoscope"></i> My Patients</h2>
            <p class="header-subtitle">Manage and review your patient appointments</p>
        </div>

        <div class="table-container">
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th><i class="fas fa-user-circle"></i> Patient Name</th>
                            <th><i class="fas fa-phone-alt"></i> Phone</th>
                            <th><i class="fas fa-envelope"></i> Email</th>
                            <th><i class="fas fa-birthday-cake"></i> Age</th>
                            <th><i class="fas fa-venus-mars"></i> Gender</th>
                            <th><i class="fas fa-calendar-alt"></i> Visit Date</th>
                            <th><i class="fas fa-clock"></i> Visit Time</th>
                            <th><i class="fas fa-badge-check"></i> Status</th>
                            <th><i class="fas fa-file-medical-alt"></i> Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="appt" items="${appointments}">
                            <tr>
                                <td><strong>${appt.patient.fullName}</strong></td>
                                <td>${appt.patient.phone}</td>
                                <td>${appt.patient.email}</td>
                                <td>${appt.patient.age}</td>
                                <td>${appt.patient.gender}</td>
                                <td>${appt.requestDate}</td>
                                <td><strong style="color: #3b82f6;">${appt.requestTime}</strong></td>
                                <td>
                                    <span class="status-badge status-${appt.status}">
                                        <c:choose>
                                            <c:when test="${appt.status=='Pending'}"><i class="fas fa-hourglass-half"></i></c:when>
                                            <c:when test="${appt.status=='Completed'}"><i class="fas fa-check-circle"></i></c:when>
                                            <c:when test="${appt.status=='Cancelled'}"><i class="fas fa-times-circle"></i></c:when>
                                            <c:otherwise><i class="fas fa-info-circle"></i></c:otherwise>
                                        </c:choose>
                                        ${appt.status}
                                    </span>
                                </td>
                                <td>
                                    <a class="btn-view" href="viewAppointmentdetails?appointmentId=${appt.appointmentId}">
                                        <i class="fas fa-eye"></i> View
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

                <c:if test="${empty appointments}">
                    <div class="empty-state">
                        <i class="fas fa-inbox"></i>
                        <p>No patients found</p>
                    </div>
                </c:if>
            </div>
        </div>
    </div>

    <script>
        // Page load animation
        document.addEventListener('DOMContentLoaded', function() {
            const table = document.querySelector('table');
            if (table && table.rows.length > 1) {
                // Table loaded successfully
                console.log('Patient data loaded');
            }
        });

        // Row hover effect enhancement
        const rows = document.querySelectorAll('tbody tr');
        rows.forEach(row => {
            row.addEventListener('mouseenter', function() {
                this.style.zIndex = '1';
            });
            row.addEventListener('mouseleave', function() {
                this.style.zIndex = '0';
            });
        });

        // Smooth scroll for table
        const tableWrapper = document.querySelector('.table-wrapper');
        if (tableWrapper) {
            tableWrapper.addEventListener('wheel', function(e) {
                if (e.deltaY !== 0) {
                    e.preventDefault();
                    this.scrollLeft += e.deltaY;
                }
            }, { passive: false });
        }
    </script>
</body>
</html>