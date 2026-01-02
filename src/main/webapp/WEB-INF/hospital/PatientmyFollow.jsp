<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Follow-up Timeline</title>

    <!-- Bootstrap & FontAwesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: #0A2463;
            font-family: "Poppins", sans-serif;
            min-height: 100vh;
            padding: 40px 0;
        }

        /* Professional Loader */
        #loader {
            position: fixed;
            inset: 0;
            background: #0A2463;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }

        .loader-container {
            text-align: center;
        }

        .pulse-loader {
            display: flex;
            gap: 12px;
            margin-bottom: 20px;
        }

        .pulse-dot {
            width: 16px;
            height: 16px;
            border-radius: 50%;
            background: #3E92CC;
            animation: pulse 1.4s infinite ease-in-out both;
        }

        .pulse-dot:nth-child(1) { animation-delay: -0.32s; }
        .pulse-dot:nth-child(2) { animation-delay: -0.16s; }

        @keyframes pulse {
            0%, 80%, 100% { transform: scale(0); opacity: 0.5; }
            40% { transform: scale(1); opacity: 1; }
        }

        .loader-text {
            color: #FFFAFF;
            font-size: 1rem;
            font-weight: 500;
            letter-spacing: 1px;
        }

        /* Patient Header */
        .patient-header {
            text-align: center;
            margin-bottom: 50px;
            display: none;
        }
        
        .patient-header h2 { 
            font-weight: 700; 
            color: #FFFAFF;
            font-size: 2.5rem;
            margin-bottom: 15px;
        }
        
        .patient-header p { 
            color: #FFFAFF;
            font-size: 1.1rem;
            background: rgba(255,255,255,0.1);
            padding: 12px 30px;
            border-radius: 50px;
            display: inline-block;
            backdrop-filter: blur(10px);
        }

        /* Timeline */
        .timeline { 
            position: relative; 
            margin-left: 20px; 
            display: none; 
        }
        
        .timeline::before {
            content: '';
            position: absolute;
            left: 15px;
            top: 0;
            bottom: 0;
            width: 4px;
            background: #3E92CC;
            border-radius: 10px;
        }
        
        .timeline-item { 
            position: relative; 
            margin-bottom: 50px; 
            padding-left: 70px;
        }
        
        .timeline-dot { 
            position: absolute; 
            left: 4px; 
            top: 30px; 
            width: 28px; 
            height: 28px; 
            background: #3E92CC;
            border-radius: 50%; 
            border: 4px solid #FFFAFF; 
            box-shadow: 0 0 0 4px rgba(62,146,204,0.2);
            z-index: 10;
            transition: all 0.3s ease;
        }

        .timeline-dot:hover {
            transform: scale(1.15);
        }
        
        .completed .timeline-dot { 
            background: #1E7B3C;
            box-shadow: 0 0 0 4px rgba(30,123,60,0.2);
        }

        /* Cards */
        .info-card { 
            border-radius: 16px; 
            border: none; 
            box-shadow: 0 8px 24px rgba(0,0,0,0.15);
            margin-bottom: 20px;
            background: #FFFAFF;
            overflow: hidden;
            transition: all 0.3s ease;
        }

        .info-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 32px rgba(0,0,0,0.2);
        }
        
        .card-header { 
            background: #3E92CC;
            color: #FFFAFF; 
            border-radius: 16px 16px 0 0; 
            font-weight: 600; 
            display: flex; 
            justify-content: space-between; 
            align-items: center;
            padding: 18px 24px;
            font-size: 1.05rem;
        }

        .card-header i {
            margin-right: 10px;
        }
        
        .close-btn { 
            background: rgba(255,255,255,0.15); 
            border: none; 
            color: #FFFAFF; 
            font-size: 1rem; 
            cursor: pointer;
            padding: 8px 12px;
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .close-btn:hover {
            background: rgba(255,255,255,0.25);
        }

        .card-body {
            padding: 24px;
        }
        
        .card-body p {
            margin-bottom: 18px;
            font-size: 0.95rem;
            line-height: 1.6;
            color: #2D3142;
        }

        .card-body p i {
            width: 24px;
            font-size: 1.1rem;
        }

        .card-body p strong {
            color: #0A2463;
            font-weight: 600;
        }
        
        .info-label { 
            font-size: 0.75rem; 
            color: #5A6C7D;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-weight: 500;
        }
        
        .status-badge { 
            font-size: 0.8rem; 
            padding: 8px 16px; 
            border-radius: 50px;
            font-weight: 600;
            letter-spacing: 0.3px;
        }

        /* Prescription Cards */
        .prescription-card { 
            background: #D4F1F4;
            border-radius: 12px; 
            padding: 18px; 
            margin-bottom: 15px;
            border-left: 4px solid #3E92CC;
            transition: all 0.3s ease;
        }

        .prescription-card:hover {
            transform: translateX(5px);
            box-shadow: 0 4px 12px rgba(62,146,204,0.2);
        }
        
        .prescription-card p { 
            margin: 8px 0;
            color: #0A2463;
        }

        .prescription-card .badge {
            margin-right: 6px;
            margin-top: 4px;
            font-weight: 500;
        }

        .prescription-card strong {
            font-size: 1.05rem;
            color: #0A2463;
        }

        /* Custom Badges */
        .bg-success {
            background: #1E7B3C !important;
            color: #FFFAFF !important;
        }

        .bg-warning {
            background: #FB8B24 !important;
            color: #FFFAFF !important;
        }

        .bg-danger {
            background: #D62828 !important;
            color: #FFFAFF !important;
        }

        .bg-secondary {
            background: #5A6C7D !important;
            color: #FFFAFF !important;
        }

        .text-primary { color: #3E92CC !important; }
        .text-success { color: #1E7B3C !important; }
        .text-info { color: #0A9396 !important; }
        .text-warning { color: #FB8B24 !important; }
        .text-danger { color: #D62828 !important; }

        /* Responsive */
        @media (max-width: 768px) {
            body {
                padding: 20px 0;
            }

            .patient-header h2 {
                font-size: 1.8rem;
            }

            .timeline {
                margin-left: 10px;
            }

            .timeline-item {
                padding-left: 50px;
            }

            .timeline::before {
                left: 10px;
            }

            .timeline-dot {
                left: 0px;
                width: 24px;
                height: 24px;
            }
        }
    </style>
</head>
<body>

<!-- Loader -->
<div id="loader">
    <div class="loader-container">
        <div class="pulse-loader">
            <div class="pulse-dot"></div>
            <div class="pulse-dot"></div>
            <div class="pulse-dot"></div>
        </div>
        <div class="loader-text">Loading Timeline...</div>
    </div>
</div>

<div class="container">

    <!-- Patient Info -->
    <c:if test="${not empty appointment}">
        <div class="patient-header" id="patientHeader">
            <h2><i class="fa-solid fa-user-circle"></i> ${appointment[0].patient.fullName}</h2>
            <p><i class="fa-solid fa-envelope"></i> ${appointment[0].patient.email}</p>
        </div>
    </c:if>

    <!-- Timeline -->
    <div class="timeline" id="timeline">
        <c:forEach var="f" items="${appointment}">
            <div class="timeline-item ${f.status eq 'COMPLETED' ? 'completed' : ''}">
                <div class="timeline-dot"></div>

                <div class="row">
                    <!-- Doctor Card -->
                    <div class="col-md-6 mb-3">
                        <div class="card info-card">
                            <div class="card-header">
                                <span><i class="fa-solid fa-user-doctor"></i> Doctor Details</span>
                                <button class="close-btn" onclick="toggleCard(this)">
                                    <i class="fa-solid fa-chevron-up"></i>
                                </button>
                            </div>
                            <div class="card-body">
                                <p><i class="fa-solid fa-id-badge text-primary"></i> <span class="info-label">Name</span><br><strong>${f.doctor.fullName}</strong></p>
                                <p><i class="fa-solid fa-stethoscope text-success"></i> <span class="info-label">Specialization</span><br><strong>${f.doctor.specialization}</strong></p>
                                <p><i class="fa-solid fa-building text-info"></i> <span class="info-label">Department</span><br><strong>${f.doctor.department}</strong></p>
                                <p><i class="fa-solid fa-briefcase-medical text-warning"></i> <span class="info-label">Experience</span><br><strong>${f.doctor.experience} years</strong></p>
                            </div>
                        </div>
                    </div>

                    <!-- Follow-up Card -->
                    <div class="col-md-6 mb-3">
                        <div class="card info-card">
                            <div class="card-header">
                                <span><i class="fa-solid fa-calendar-check"></i> Follow-up Details</span>
                                <button class="close-btn" onclick="toggleCard(this)">
                                    <i class="fa-solid fa-chevron-up"></i>
                                </button>
                            </div>
                            <div class="card-body">
                                <p><i class="fa-solid fa-calendar-day text-primary"></i> <span class="info-label">Visit Date</span><br><strong>${f.visitDate}</strong></p>
                                <p><i class="fa-solid fa-clock text-success"></i> <span class="info-label">Visit Time</span><br><strong>${f.visitTime}</strong></p>
                                <p><i class="fa-solid fa-circle-info text-info"></i> <span class="info-label">Status</span><br>
                                    <c:choose>
                                        <c:when test="${f.status eq 'COMPLETED'}">
                                            <span class="badge bg-success status-badge"><i class="fa-solid fa-check-circle"></i> ${f.status}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-warning status-badge"><i class="fa-solid fa-hourglass-half"></i> ${f.status}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </p>
                                <p><i class="fa-solid fa-triangle-exclamation text-danger"></i> <span class="info-label">Emergency</span><br>
                                    <c:choose>
                                        <c:when test="${f.emergency}"><span class="badge bg-danger status-badge"><i class="fa-solid fa-exclamation-circle"></i> Yes</span></c:when>
                                        <c:otherwise><span class="badge bg-secondary status-badge"><i class="fa-solid fa-check"></i> No</span></c:otherwise>
                                    </c:choose>
                                </p>
                            </div>
                        </div>

                        <!-- Prescriptions -->
                        <c:if test="${not empty prescriptionMap[f.followupAppointmentId]}">
                            <div class="card info-card">
                                <div class="card-header">
                                    <span><i class="fa-solid fa-pills"></i> Prescriptions</span>
                                    <button class="close-btn" onclick="toggleCard(this)">
                                        <i class="fa-solid fa-chevron-up"></i>
                                    </button>
                                </div>
                                <div class="card-body">
                                    <c:forEach var="p" items="${prescriptionMap[f.followupAppointmentId]}">
                                        <div class="prescription-card">
                                            <p><i class="fa-solid fa-capsules text-primary"></i> <strong>${p.medicine.name}</strong></p>
                                            <p><i class="fa-solid fa-calendar-days text-success"></i> Duration: <strong>${p.days} days</strong></p>
                                            <p><i class="fa-solid fa-clock text-info"></i> Dosage:
                                                <c:forEach var="d" items="${p.dosage}">
                                                    <span class="badge bg-secondary">${d}</span>
                                                </c:forEach>
                                            </p>
                                            <p><i class="fa-solid fa-indian-rupee-sign text-warning"></i> Unit Price: <strong>₹${p.unitPrice}</strong></p>
                                            <p><i class="fa-solid fa-truck-medical text-danger"></i> Dispensed:
                                                <c:choose>
                                                    <c:when test="${p.dispensed}"><span class="badge bg-success"><i class="fa-solid fa-check"></i> Yes</span></c:when>
                                                    <c:otherwise><span class="badge bg-danger"><i class="fa-solid fa-times"></i> No</span></c:otherwise>
                                                </c:choose>
                                            </p>
                                            <c:if test="${not empty p.instructions}">
                                                <p><i class="fa-solid fa-notes-medical text-info"></i> <em>${p.instructions}</em></p>
                                            </c:if>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                        </c:if>

                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<script>
    // Loader
    window.onload = function () {
        setTimeout(() => {
            document.getElementById("loader").style.display = "none";
            document.getElementById("timeline").style.display = "block";
            document.getElementById("patientHeader").style.display = "block";
        }, 1200);
    };

    // Collapse card
    function toggleCard(btn) {
        const body = btn.closest('.card').querySelector('.card-body');
        const icon = btn.querySelector('i');
        body.classList.toggle('d-none');
        icon.classList.toggle('fa-chevron-up');
        icon.classList.toggle('fa-chevron-down');
    }
</script>

</body>
</html>