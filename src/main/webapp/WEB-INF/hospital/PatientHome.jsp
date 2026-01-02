<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patient Dashboard</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <style>
        :root {
            --primary: #0066ff;
            --primary-dark: #0052cc;
            --secondary: #00d4ff;
            --accent: #ff6b35;
            --success: #00b894;
            --warning: #ffa502;
            --danger: #ff6b6b;
            --bg: #f8fafc;
            --text-dark: #1a202c;
            --text-light: #64748b;
            --white: #ffffff;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', sans-serif;
            background: linear-gradient(135deg, var(--bg) 0%, #f0f4f8 100%);
            color: var(--text-dark);
            overflow-x: hidden;
        }

        /* PAGE LOADER */
        #pageLoader {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, var(--white) 0%, #f8fafc 100%);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 9999;
            animation: fadeOut 0.6s ease 2.4s forwards;
        }

        @keyframes fadeOut {
            to {
                opacity: 0;
                visibility: hidden;
            }
        }

        .loader-content {
            text-align: center;
        }

        .loader-icon {
            width: 100px;
            height: 100px;
            margin: 0 auto 30px;
            position: relative;
        }

        .loader-icon i {
            position: absolute;
            width: 100%;
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 50px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            animation: pulse 2s ease-in-out infinite;
        }

        .loader-ring {
            position: absolute;
            width: 100%;
            height: 100%;
            border: 4px solid rgba(0, 102, 255, 0.1);
            border-top: 4px solid var(--primary);
            border-right: 4px solid var(--secondary);
            border-radius: 50%;
            animation: spin 2s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.1); }
        }

        .loader-text {
            font-size: 20px;
            font-weight: 700;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-top: 20px;
            animation: fadeInOut 2s ease-in-out infinite;
        }

        @keyframes fadeInOut {
            0%, 100% { opacity: 0.6; }
            50% { opacity: 1; }
        }

        /* HEADER */
        .header-section {
            position: relative;
            padding: 80px 40px 50px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 50%, var(--secondary) 100%);
            color: var(--white);
            text-align: center;
            overflow: hidden;
            animation: slideDown 0.8s ease;
        }

        .header-section::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -10%;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            border-radius: 50%;
            animation: float 6s ease-in-out infinite;
        }

        .header-section::after {
            content: '';
            position: absolute;
            bottom: -30%;
            left: -5%;
            width: 400px;
            height: 400px;
            background: radial-gradient(circle, rgba(255,255,255,0.08) 0%, transparent 70%);
            border-radius: 50%;
            animation: float 8s ease-in-out infinite reverse;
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

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
        }

        .header-content {
            position: relative;
            z-index: 2;
        }

        .header-section h1 {
            font-size: 48px;
            font-weight: 900;
            margin-bottom: 10px;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .header-section p {
            font-size: 18px;
            opacity: 0.95;
            font-weight: 500;
        }

        .patient-id {
            display: inline-block;
            background: rgba(255, 255, 255, 0.2);
            padding: 8px 20px;
            border-radius: 50px;
            margin-top: 15px;
            font-weight: 600;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        /* INFO CARDS CONTAINER */
        .info-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 25px;
            margin: -40px 30px 50px;
            padding: 0;
            position: relative;
            z-index: 10;
            animation: slideUp 0.8s ease 0.2s both;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* INFO CARD */
        .info-card {
            background: var(--white);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            transition: all 0.3s cubic-bezier(0.68, -0.55, 0.265, 1.55);
            position: relative;
            overflow: hidden;
            border: 2px solid transparent;
        }

        .info-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            transform: scaleX(0);
            transform-origin: left;
            transition: transform 0.3s ease;
        }

        .info-card:hover::before {
            transform: scaleX(1);
        }

        .info-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 50px rgba(0, 102, 255, 0.15);
            border-color: rgba(0, 102, 255, 0.1);
        }

        .card-icon-wrapper {
            width: 70px;
            height: 70px;
            background: linear-gradient(135deg, rgba(0, 102, 255, 0.1), rgba(0, 212, 255, 0.05));
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 20px;
        }

        .card-icon-wrapper i {
            font-size: 32px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .info-card h4 {
            font-size: 22px;
            font-weight: 800;
            color: var(--text-dark);
            margin-bottom: 15px;
        }

        .info-card p {
            color: var(--text-light);
            margin: 8px 0;
            font-size: 15px;
            line-height: 1.6;
        }

        .info-card strong {
            color: var(--text-dark);
            font-weight: 700;
        }

        /* ACTION BUTTONS */
        .action-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            padding: 0 30px 50px;
            max-width: 1400px;
            margin: 0 auto;
            animation: slideUp 0.8s ease 0.4s both;
        }

        .action-btn {
            padding: 18px 25px;
            border-radius: 15px;
            font-size: 16px;
            font-weight: 700;
            color: var(--white);
            text-align: center;
            text-decoration: none;
            transition: all 0.3s cubic-bezier(0.68, -0.55, 0.265, 1.55);
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            border: none;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
        }

        .action-btn:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            color: var(--white);
            text-decoration: none;
        }

        .action-btn i {
            font-size: 20px;
        }

        .btn-primary-action {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        }

        .btn-secondary-action {
            background: linear-gradient(135deg, var(--secondary), #0099cc);
        }

        .btn-warning-action {
            background: linear-gradient(135deg, var(--warning), #ff8f00);
        }

        .btn-info-action {
            background: linear-gradient(135deg, #0ea5e9, #06b6d4);
        }

        /* TABLE SECTION */
        .table-section {
            background: var(--white);
            border-radius: 20px;
            padding: 40px;
            margin: 0 30px 50px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            max-width: 1400px;
            margin-left: auto;
            margin-right: auto;
            animation: slideUp 0.8s ease 0.6s both;
        }

        .table-section h3 {
            font-size: 28px;
            font-weight: 800;
            color: var(--text-dark);
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .table-section h3 i {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .table-wrapper {
            overflow-x: auto;
            border-radius: 15px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        table thead {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: var(--white);
        }

        table thead th {
            padding: 16px 18px;
            font-weight: 700;
            text-align: left;
            font-size: 14px;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }

        table tbody tr {
            border-bottom: 1px solid rgba(0, 0, 0, 0.06);
            transition: all 0.2s ease;
        }

        table tbody tr:hover {
            background: rgba(0, 102, 255, 0.04);
        }

        table tbody td {
            padding: 16px 18px;
            color: var(--text-light);
            font-size: 15px;
        }

        table tbody td strong {
            color: var(--text-dark);
            font-weight: 600;
        }

        /* STATUS BADGES */
        .status-badge {
            padding: 8px 16px;
            border-radius: 30px;
            font-weight: 700;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .status-scheduled {
            background: linear-gradient(135deg, rgba(0, 184, 148, 0.15), rgba(0, 212, 255, 0.1));
            color: #00b894;
        }

        .status-completed {
            background: linear-gradient(135deg, rgba(255, 165, 2, 0.15), rgba(255, 193, 7, 0.1));
            color: #ffa502;
        }

        .status-cancelled {
            background: linear-gradient(135deg, rgba(255, 107, 107, 0.15), rgba(255, 152, 0, 0.1));
            color: #ff6b6b;
        }

        .status-badge::before {
            content: '';
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: currentColor;
        }

        /* EMPTY STATE */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
        }

        .empty-state i {
            font-size: 60px;
            color: rgba(0, 102, 255, 0.2);
            margin-bottom: 20px;
        }

        .empty-state p {
            color: var(--text-light);
            font-size: 16px;
            font-weight: 500;
        }

        /* RESPONSIVE */
        @media (max-width: 1024px) {
            .info-container {
                grid-template-columns: repeat(2, 1fr);
                margin-left: 20px;
                margin-right: 20px;
            }

            .action-container {
                padding-left: 20px;
                padding-right: 20px;
            }

            .table-section {
                margin-left: 20px;
                margin-right: 20px;
            }
        }

        @media (max-width: 768px) {
            .header-section {
                padding: 60px 20px 40px;
            }

            .header-section h1 {
                font-size: 36px;
            }

            .header-section p {
                font-size: 16px;
            }

            .info-container {
                grid-template-columns: 1fr;
                margin-left: 15px;
                margin-right: 15px;
                margin-bottom: 30px;
            }

            .action-container {
                grid-template-columns: 1fr;
                padding-left: 15px;
                padding-right: 15px;
            }

            .table-section {
                padding: 20px;
                margin: 0 15px 30px;
            }

            table {
                font-size: 14px;
            }

            table thead th,
            table tbody td {
                padding: 12px 10px;
            }
        }
    </style>
</head>
<body>

<!-- PAGE LOADER -->
<div id="pageLoader">
    <div class="loader-content">
        <div class="loader-icon">
            <i class="fas fa-heartbeat"></i>
            <div class="loader-ring"></div>
        </div>
        <div class="loader-text">Loading Dashboard</div>
    </div>
</div>

<!-- HEADER -->
<div class="header-section">
    <div class="header-content">
        <h1><i class="fas fa-user-circle"></i> ${patient.fullName}</h1>
        <p>Welcome back to your healthcare dashboard</p>
        <div class="patient-id">
            <i class="fas fa-id-badge"></i> Patient ID: ${patient.patientId}
        </div>
    </div>
</div>

<!-- INFO CARDS -->
<div class="info-container">
    <!-- Patient Info -->
    <div class="info-card">
        <div class="card-icon-wrapper">
            <i class="fas fa-user"></i>
        </div>
        <h4>Patient Information</h4>
        <p><strong>Email:</strong> ${patient.email}</p>
        <p><strong>Phone:</strong> ${patient.phone}</p>
        <p><strong>Blood Group:</strong> ${patient.bloodGroup}</p>
    </div>

    <!-- Doctor Info -->
    <div class="info-card">
        <div class="card-icon-wrapper">
            <i class="fas fa-stethoscope"></i>
        </div>
        <h4>Primary Doctor</h4>
        <p><strong>Name:</strong> ${doctor.fullName}</p>
        <p><strong>Specialization:</strong> ${doctor.specialization}</p>
        <p><strong>Email:</strong> ${doctor.email}</p>
    </div>

    <!-- Medical Alerts -->
    <div class="info-card">
        <div class="card-icon-wrapper">
            <i class="fas fa-bell"></i>
        </div>
        <h4>Medical Alerts</h4>
        <p><strong>Allergies:</strong> ${patient.allergies != null ? patient.allergies : 'None recorded'}</p>
        <p><strong>Notes:</strong> ${patient.medicalHistory != null ? patient.medicalHistory : 'No active notes'}</p>
    </div>
</div>

<!-- QUICK ACTION BUTTONS -->
<div class="action-container">
    <a href="bookappointment" class="action-btn btn-primary-action">
        <i class="fas fa-calendar-plus"></i> Book Appointment
    </a>
    <a href="myappointment" class="action-btn btn-secondary-action">
        <i class="fas fa-calendar-check"></i> My Appointments
    </a>
    <a href="myfollowup" class="action-btn btn-warning-action">
        <i class="fas fa-user-pen"></i> Follow-ups
    </a>
    <a href="medicalHistory" class="action-btn btn-info-action">
        <i class="fas fa-file-medical"></i> Medical History
    </a>
</div>

<!-- FOLLOW-UPS TABLE -->
<div class="table-section">
    <h3>
        <i class="fas fa-list-check"></i> Upcoming Follow-ups
    </h3>
    <c:choose>
        <c:when test="${not empty follows}">
            <div class="table-wrapper">
                <table>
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
                            <tr>
                                <td><strong>#${s.index + 1}</strong></td>
                                <td><strong>${f.doctor.fullName}</strong></td>
                                <td>${f.followupDate}</td>
                                <td>${f.followupTime}</td>
                                <td>${f.reason}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${f.status == 'Scheduled'}">
                                            <span class="status-badge status-scheduled">
                                                <i class="fas fa-check-circle"></i> ${f.status}
                                            </span>
                                        </c:when>
                                        <c:when test="${f.status == 'Completed'}">
                                            <span class="status-badge status-completed">
                                                <i class="fas fa-clipboard-check"></i> ${f.status}
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-badge status-cancelled">
                                                <i class="fas fa-times-circle"></i> ${f.status}
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:when>
        <c:otherwise>
            <div class="empty-state">
                <i class="fas fa-calendar"></i>
                <p>No follow-ups scheduled yet. Book an appointment to get started!</p>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Enhanced page loader with animation
    window.addEventListener('load', function() {
        // Keep loader visible for 2.4 seconds then fade out
        setTimeout(function() {
            document.getElementById('pageLoader').style.pointerEvents = 'none';
        }, 2400);
    });
</script>

</body>
</html>