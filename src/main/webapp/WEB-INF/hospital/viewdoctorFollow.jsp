<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Follow-Up Appointments</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        /* Loading Animation */
        .loading-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            z-index: 9999;
            animation: fadeOut 0.5s ease 1.5s forwards;
        }

        .loader {
            width: 60px;
            height: 60px;
            border: 5px solid rgba(255, 255, 255, 0.3);
            border-top: 5px solid white;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        .loading-text {
            color: white;
            margin-top: 20px;
            font-size: 1.2rem;
            font-weight: 600;
            animation: pulse 1.5s ease-in-out infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.5; }
        }

        @keyframes fadeOut {
            to {
                opacity: 0;
                visibility: hidden;
            }
        }

        .main-content {
            opacity: 0;
            animation: fadeIn 0.8s ease 1.5s forwards;
        }

        @keyframes fadeIn {
            to { opacity: 1; }
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Header Section */
        .header {
            margin-bottom: 40px;
            animation: slideDown 0.6s ease 1.6s both;
        }

        .header-content {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px 40px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header-left h1 {
            font-size: 2.5rem;
            color: white;
            font-weight: 700;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .header-left p {
            font-size: 1.1rem;
            color: rgba(255, 255, 255, 0.9);
        }

        .header-stats {
            display: flex;
            gap: 30px;
        }

        .stat-item {
            text-align: center;
        }

        .stat-number {
            font-size: 2rem;
            font-weight: 700;
            color: white;
            display: block;
        }

        .stat-label {
            font-size: 0.85rem;
            color: rgba(255, 255, 255, 0.8);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* Filter Section */
        .filter-section {
            background: white;
            border-radius: 15px;
            padding: 20px 30px;
            margin-bottom: 30px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            display: flex;
            gap: 20px;
            align-items: center;
            animation: slideUp 0.6s ease 1.7s both;
        }

        .filter-item {
            display: flex;
            align-items: center;
            gap: 10px;
            flex: 1;
        }

        .filter-item i {
            color: #667eea;
            font-size: 1.2rem;
        }

        .filter-item select,
        .filter-item input {
            padding: 10px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 0.95rem;
            outline: none;
            transition: all 0.3s ease;
            flex: 1;
        }

        .filter-item select:focus,
        .filter-item input:focus {
            border-color: #667eea;
        }

        /* Appointments Grid */
        .appointments-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 25px;
            animation: slideUp 0.6s ease 1.8s both;
        }

        .appointment-card {
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            cursor: pointer;
        }

        /* Card background colors based on status */
        .appointment-card.completed {
            background: linear-gradient(135deg, #e8f5e9 0%, #f1f8e9 100%);
            border: 2px solid #81c784;
        }

        .appointment-card.scheduled {
            background: linear-gradient(135deg, #e3f2fd 0%, #e1f5fe 100%);
            border: 2px solid #64b5f6;
        }

        .appointment-card.cancelled {
            background: linear-gradient(135deg, #ffebee 0%, #fce4ec 100%);
            border: 2px solid #e57373;
        }

        .appointment-card.pending {
            background: linear-gradient(135deg, #fff3e0 0%, #ffe0b2 100%);
            border: 2px solid #ffb74d;
        }

        .appointment-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
        }

        .appointment-card.completed::before {
            background: linear-gradient(90deg, #4caf50 0%, #66bb6a 100%);
        }

        .appointment-card.scheduled::before {
            background: linear-gradient(90deg, #2196f3 0%, #42a5f5 100%);
        }

        .appointment-card.cancelled::before {
            background: linear-gradient(90deg, #f44336 0%, #ef5350 100%);
        }

        .appointment-card.pending::before {
            background: linear-gradient(90deg, #ff9800 0%, #ffa726 100%);
        }

        .appointment-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 60px rgba(102, 126, 234, 0.2);
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 25px;
        }

        .patient-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .patient-avatar {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.5rem;
            font-weight: 700;
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }

        .patient-details h3 {
            font-size: 1.3rem;
            color: #2c3e50;
            margin-bottom: 5px;
        }

        .patient-id {
            font-size: 0.85rem;
            color: #95a5a6;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .status-badge {
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .status-badge.scheduled {
            background: #1976d2;
            color: white;
        }

        .status-badge.completed {
            background: #388e3c;
            color: white;
        }

        .status-badge.cancelled {
            background: #d32f2f;
            color: white;
        }

        .status-badge.pending {
            background: #f57c00;
            color: white;
        }

        .card-details {
            display: grid;
            gap: 18px;
            margin-bottom: 25px;
        }

        .detail-row {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .detail-icon {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.1rem;
        }

        .icon-blue {
            background: rgba(33, 150, 243, 0.2);
            color: #1976d2;
        }

        .icon-purple {
            background: rgba(123, 31, 162, 0.2);
            color: #7b1fa2;
        }

        .icon-orange {
            background: rgba(245, 124, 0, 0.2);
            color: #f57c00;
        }

        .detail-content {
            flex: 1;
        }

        .detail-label {
            font-size: 0.75rem;
            color: #95a5a6;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 3px;
        }

        .detail-value {
            font-size: 1rem;
            color: #2c3e50;
            font-weight: 600;
        }

        .card-actions {
            display: flex;
            gap: 10px;
        }

        .btn {
            flex: 1;
            padding: 12px 20px;
            border: none;
            border-radius: 10px;
            font-size: 0.95rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            text-decoration: none;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }

        .btn-secondary {
            background: #f8f9fa;
            color: #667eea;
            border: 2px solid #e0e0e0;
        }

        .btn-secondary:hover {
            background: #667eea;
            color: white;
            border-color: #667eea;
        }

        .btn-success {
            background: linear-gradient(135deg, #4caf50 0%, #66bb6a 100%);
            color: white;
        }

        .btn-success:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 20px rgba(76, 175, 80, 0.4);
        }

        /* Empty State */
        .empty-state {
            background: white;
            border-radius: 20px;
            padding: 80px 40px;
            text-align: center;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
        }

        .empty-icon {
            width: 120px;
            height: 120px;
            margin: 0 auto 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3.5rem;
            color: white;
            opacity: 0.9;
        }

        .empty-title {
            font-size: 2rem;
            color: #2c3e50;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .empty-message {
            color: #95a5a6;
            font-size: 1.1rem;
            margin-bottom: 35px;
            line-height: 1.6;
        }

        .schedule-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 15px 40px;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }

        .schedule-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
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

        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                gap: 20px;
                text-align: center;
            }

            .header-left h1 {
                font-size: 1.8rem;
                justify-content: center;
            }

            .filter-section {
                flex-direction: column;
                align-items: stretch;
            }

            .appointments-grid {
                grid-template-columns: 1fr;
            }

            .card-actions {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <!-- Loading Animation -->
    <div class="loading-overlay">
        <div class="loader"></div>
        <div class="loading-text">Loading your follow ups  appointments...</div>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="container">
            <!-- Header -->
            <div class="header">
                <div class="header-content">
                    <div class="header-left">
                        <h1>
                            <i class="fas fa-calendar-check"></i>
                            My Follow up Appointments
                        </h1>
                        <p>Manage and track your follow-up appointments</p>
                    </div>
                    <div class="header-stats">
                        <div class="stat-item">
                            <span class="stat-number">${fn:length(appointments)}</span>
                            <span class="stat-label">Total</span>
                        </div>
                        <div class="stat-item">
                            <span class="stat-number">
                                <c:set var="scheduledCount" value="0" />
                                <c:forEach var="app" items="${appointments}">
                                    <c:if test="${app.status == 'SCHEDULED'}">
                                        <c:set var="scheduledCount" value="${scheduledCount + 1}" />
                                    </c:if>
                                </c:forEach>
                                ${scheduledCount}
                            </span>
                            <span class="stat-label">Upcoming</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Filter Section -->
            <div class="filter-section">
                <div class="filter-item">
                    <i class="fas fa-filter"></i>
                    <select id="statusFilter" onchange="filterAppointments()">
                        <option value="all">All Status</option>
                        <option value="scheduled">Scheduled</option>
                        <option value="completed">Completed</option>
                        <option value="cancelled">Cancelled</option>
                        <option value="pending">Pending</option>
                    </select>
                </div>
                <div class="filter-item">
                    <i class="fas fa-calendar"></i>
                    <input type="date" id="dateFilter" onchange="filterAppointments()">
                </div>
                <div class="filter-item">
                    <i class="fas fa-search"></i>
                    <input type="text" id="searchInput" placeholder="Search patient..." onkeyup="searchAppointments()">
                </div>
            </div>

            <!-- Appointments Grid -->
            <c:if test="${not empty appointments}">
                <div class="appointments-grid" id="appointmentsGrid">
                    <c:forEach var="app" items="${appointments}" varStatus="status">
                        <div class="appointment-card ${fn:toLowerCase(app.status)}" 
                             data-status="${fn:toLowerCase(app.status)}"
                             data-patient="${fn:toLowerCase(app.patient.fullName)}"
                             data-date="${app.visitDate}">
                            <div class="card-header">
                                <div class="patient-info">
                                    <div class="patient-avatar">
                                        ${fn:substring(app.patient.fullName, 0, 1)}
                                    </div>
                                    <div class="patient-details">
                                        <h3>${app.patient.fullName}</h3>
                                        <span class="patient-id">
                                            <i class="fas fa-id-card"></i>
                                            ID: ${app.followupAppointmentId}
                                        </span>
                                    </div>
                                </div>
                                <span class="status-badge ${fn:toLowerCase(app.status)}">
                                    <c:choose>
                                        <c:when test="${app.status == 'SCHEDULED'}">
                                            <i class="fas fa-clock"></i>
                                        </c:when>
                                        <c:when test="${app.status == 'COMPLETED'}">
                                            <i class="fas fa-check-circle"></i>
                                        </c:when>
                                        <c:when test="${app.status == 'CANCELLED'}">
                                            <i class="fas fa-times-circle"></i>
                                        </c:when>
                                        <c:when test="${app.status == 'PENDING'}">
                                            <i class="fas fa-hourglass-half"></i>
                                        </c:when>
                                    </c:choose>
                                    ${app.status}
                                </span>
                            </div>

                            <div class="card-details">
                                <div class="detail-row">
                                    <div class="detail-icon icon-blue">
                                        <i class="fas fa-calendar-day"></i>
                                    </div>
                                    <div class="detail-content">
                                        <div class="detail-label">Visit Date</div>
                                        <div class="detail-value">${app.visitDate}</div>
                                    </div>
                                </div>

                                <div class="detail-row">
                                    <div class="detail-icon icon-purple">
                                        <i class="fas fa-clock"></i>
                                    </div>
                                    <div class="detail-content">
                                        <div class="detail-label">Visit Time</div>
                                        <div class="detail-value">${app.visitTime}</div>
                                    </div>
                                </div>

                                <div class="detail-row">
                                    <div class="detail-icon icon-orange">
                                        <i class="fas fa-user-md"></i>
                                    </div>
                                    <div class="detail-content">
                                        <div class="detail-label">Appointment Type</div>
                                        <div class="detail-value">Follow-up Visit</div>
                                    </div>
                                </div>
                            </div>

                            <div class="card-actions">
                                <a class="btn btn-primary" href="viewallmyfollowsDetails?followupAppointmentId=${app.followupAppointmentId}">
                                    <i class="fas fa-eye"></i>
                                    View Details
                                </a>
 <c:choose>
                      <c:when test="${app.status == 'COMPLETED' and not empty app.followup}">
    <a class="btn btn-success"
    href="followUpAppointment?appointmentId=${app.followup.appointment.appointmentId}"
    >
        <i class="fas fa-calendar-plus"></i> Next Follow-Up
    </a>
</c:when>
                      
                        <c:otherwise>
                            <a class="btn btn-secondary" href="rescheduleAppointment?followupAppointmentId=${app.followupAppointmentId}">
                                <i class="fas fa-edit"></i> Reschedule
                            </a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </c:forEach>
    </div>
</c:if>


            <!-- Empty State -->
            <c:if test="${empty appointments}">
                <div class="empty-state">
                    <div class="empty-icon">
                        <i class="fas fa-calendar-times"></i>
                    </div>
                    <h2 class="empty-title">No Appointments Found</h2>
                    <p class="empty-message">
                        You don't have any follow-up appointments scheduled at the moment.<br>
                        Schedule your next appointment to continue your care journey.
                    </p>
                    <button class="schedule-btn" onclick="window.location.href='scheduleAppointment'">
                        <i class="fas fa-plus-circle"></i>
                        Schedule New Appointment
                    </button>
                </div>
            </c:if>
        </div>
    </div>

    <script>
        // Search functionality
        function searchAppointments() {
            const searchTerm = document.getElementById('searchInput').value.toLowerCase();
            const cards = document.querySelectorAll('.appointment-card');
            
            cards.forEach(card => {
                const patientName = card.getAttribute('data-patient');
                
                if (patientName.includes(searchTerm)) {
                    card.style.display = '';
                } else {
                    card.style.display = 'none';
                }
            });
        }

        // Filter functionality
        function filterAppointments() {
            const statusFilter = document.getElementById('statusFilter').value.toLowerCase();
            const dateFilter = document.getElementById('dateFilter').value;
            const cards = document.querySelectorAll('.appointment-card');
            
            cards.forEach(card => {
                const cardStatus = card.getAttribute('data-status');
                const cardDate = card.getAttribute('data-date');
                
                let showCard = true;
                
                // Status filter
                if (statusFilter !== 'all' && cardStatus !== statusFilter) {
                    showCard = false;
                }
                
                // Date filter
                if (dateFilter && cardDate !== dateFilter) {
                    showCard = false;
                }
                
                card.style.display = showCard ? '' : 'none';
            });
        }
    </script>
</body>
</html>