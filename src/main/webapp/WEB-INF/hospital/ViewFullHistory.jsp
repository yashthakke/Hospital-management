<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
    <title>Patient Appointment Details</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 30px 15px;
            color: #1a202c;
        }

        /* Main heading */
        .header {
            text-align: center;
            margin-bottom: 40px;
            color: white;
        }

        .header h1 {
            font-size: 42px;
            font-weight: 800;
            margin-bottom: 10px;
            text-shadow: 0 2px 10px rgba(0,0,0,0.1);
            letter-spacing: -0.5px;
        }

        .header p {
            font-size: 16px;
            opacity: 0.95;
            font-weight: 300;
        }

        /* Container */
        .container {
            display: flex;
            gap: 30px;
            max-width: 1400px;
            margin: 0 auto;
            flex-wrap: wrap;
        }

        .main-content {
            flex: 1;
            min-width: 700px;
        }

        /* Section card */
        .section {
            background: white;
            border-radius: 16px;
            overflow: hidden;
            margin-bottom: 25px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.15);
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            border: 1px solid rgba(255,255,255,0.1);
        }

        .section:hover {
            transform: translateY(-8px);
            box-shadow: 0 30px 80px rgba(0,0,0,0.2);
        }

        /* Section header */
        .section-header {
            cursor: pointer;
            padding: 20px 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            font-size: 18px;
            font-weight: 700;
            color: white;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            transition: all 0.3s ease;
            user-select: none;
        }

        .section-header:hover {
            background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
        }

        .section-header i {
            margin-right: 12px;
            font-size: 20px;
            min-width: 24px;
        }

        .section-header .toggle-icon {
            transition: transform 0.3s ease;
            font-size: 16px;
        }

        .section.collapsed .toggle-icon {
            transform: rotate(180deg);
        }

        /* Section content */
        .section-content {
            padding: 24px;
            max-height: 2000px;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            overflow: hidden;
        }

        .section.collapsed .section-content {
            max-height: 0;
            padding: 0 24px;
        }

        /* Tables */
        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }

        thead {
            background: linear-gradient(135deg, #f5f7fa 0%, #e9ecef 100%);
        }

        th {
            padding: 16px;
            text-align: left;
            font-size: 13px;
            font-weight: 700;
            color: #2d3748;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        td {
            padding: 16px;
            font-size: 14px;
            border-top: 1px solid #e2e8f0;
        }

        tbody tr {
            transition: all 0.2s ease;
        }

        tbody tr:hover {
            background: #f8f9fa;
        }

        tbody tr:nth-child(even) {
            background: #fafbfc;
        }

        /* Badges */
        .status-badge {
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 700;
            font-size: 12px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: white;
        }

        .status-Pending {
            background: linear-gradient(135deg, #ffa500, #ff8c00);
        }

        .status-Completed {
            background: linear-gradient(135deg, #4caf50, #45a049);
        }

        .status-Cancelled {
            background: linear-gradient(135deg, #f44336, #da190b);
        }

        .emergency-badge {
            background: linear-gradient(135deg, #ff6b6b, #d63031);
            color: white;
            padding: 8px 14px;
            border-radius: 20px;
            font-weight: 700;
            font-size: 11px;
            margin-left: 10px;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            text-transform: uppercase;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.8; }
        }

        /* Cost color grading */
        .cost-low {
            background: linear-gradient(90deg, #d4edda 0%, #c3e6cb 100%) !important;
            border-left: 4px solid #28a745;
        }

        .cost-medium {
            background: linear-gradient(90deg, #fff3cd 0%, #ffeaa7 100%) !important;
            border-left: 4px solid #ffc107;
        }

        .cost-high {
            background: linear-gradient(90deg, #f8d7da 0%, #f5c6cb 100%) !important;
            border-left: 4px solid #dc3545;
        }

        /* Summary Panel */
        .summary-panel {
            width: 320px;
            position: sticky;
            top: 30px;
            background: white;
            border-radius: 16px;
            padding: 28px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.15);
            height: max-content;
            align-self: flex-start;
            border: 1px solid rgba(255,255,255,0.1);
        }

        .summary-panel h3 {
            font-size: 20px;
            color: #1a202c;
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 800;
        }

        .summary-panel h3 i {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            font-size: 24px;
        }

        .summary-item {
            margin-bottom: 18px;
            padding-bottom: 18px;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 14px;
        }

        .summary-item:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }

        .summary-item i {
            color: #667eea;
            font-size: 18px;
            min-width: 20px;
        }

        .summary-item strong {
            font-size: 16px;
            color: #1a202c;
            font-weight: 700;
        }

        .total-amount {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 16px;
            border-radius: 12px;
            text-align: center;
            margin-top: 20px;
            font-size: 18px;
            font-weight: 800;
        }

        /* Responsive */
        @media screen and (max-width: 1200px) {
            .container {
                flex-direction: column;
            }

            .main-content {
                min-width: 100%;
            }

            .summary-panel {
                width: 100%;
                position: relative;
                top: auto;
                margin-bottom: 20px;
            }
        }

        @media screen and (max-width: 768px) {
            body {
                padding: 20px 10px;
            }

            .header h1 {
                font-size: 32px;
            }

            .section-header {
                padding: 16px 18px;
                font-size: 16px;
            }

            .section-content {
                padding: 16px;
            }

            table, th, td {
                font-size: 13px;
                padding: 12px;
            }

            .summary-panel {
                padding: 20px;
            }

            th {
                font-size: 12px;
            }
        }
    </style>
</head>
<body>

<div class="header">
    <h1><i class="fas fa-stethoscope"></i> Appointment Details</h1>
    <p>Complete medical visit information</p>
</div>

<div class="container">
    <div class="main-content">

        <!-- Patient Info -->
        <div class="section">
            <div class="section-header">
                <span><i class="fas fa-user-circle"></i> Patient Information</span>
                <i class="fas fa-chevron-down toggle-icon"></i>
            </div>
            <div class="section-content">
                <table>
                    <tr>
                        <th><i class="fas fa-id-card"></i> Full Name</th>
                        <td><strong>${appointment.patient.fullName}</strong></td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-phone"></i> Phone</th>
                        <td>${appointment.patient.phone}</td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-envelope"></i> Email</th>
                        <td>${appointment.patient.email}</td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-birthday-cake"></i> Age</th>
                        <td>${appointment.patient.age} years</td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-venus-mars"></i> Gender</th>
                        <td>${appointment.patient.gender}</td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-map-marker-alt"></i> Address</th>
                        <td>${appointment.patient.address}</td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-droplet"></i> Blood Group</th>
                        <td><strong style="color: #d63031;">${appointment.patient.bloodGroup}</strong></td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-briefcase"></i> Occupation</th>
                        <td>${appointment.patient.occupation}</td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-phone-alt"></i> Emergency Contact</th>
                        <td>${appointment.patient.emergencyContactName} <br/><span style="color: #667eea; font-weight: 600;">${appointment.patient.emergencyContactPhone}</span></td>
                    </tr>
                </table>
            </div>
        </div>

        <!-- Visit Info -->
        <div class="section">
            <div class="section-header">
                <span><i class="fas fa-calendar-check"></i> Visit Details</span>
                <i class="fas fa-chevron-down toggle-icon"></i>
            </div>
            <div class="section-content">
                <table>
                    <tr>
                        <th><i class="fas fa-calendar-alt"></i> Appointment Date</th>
                        <td>${appointment.requestDate}</td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-clock"></i> Appointment Time</th>
                        <td><strong style="color: #667eea;">${appointment.requestTime}</strong></td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-hospital-user"></i> Visit Type</th>
                        <td>${appointment.visitType}</td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-symptoms"></i> Reason for Visit</th>
                        <td>${appointment.reasonForVisit}</td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-info-circle"></i> Status</th>
                        <td>
                            <span class="status-badge status-${appointment.status}">
                                <c:choose>
                                    <c:when test="${appointment.status=='Pending'}"><i class="fas fa-hourglass-half"></i></c:when>
                                    <c:when test="${appointment.status=='Completed'}"><i class="fas fa-check-circle"></i></c:when>
                                    <c:when test="${appointment.status=='Cancelled'}"><i class="fas fa-times-circle"></i></c:when>
                                    <c:otherwise><i class="fas fa-info-circle"></i></c:otherwise>
                                </c:choose>
                                ${appointment.status}
                            </span>
                            <c:if test="${appointment.emergency}">
                                <span class="emergency-badge"><i class="fas fa-exclamation-triangle"></i> Emergency</span>
                            </c:if>
                        </td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-clipboard"></i> Diagnosis Notes</th>
                        <td>${appointment.diagnosisNotes}</td>
                    </tr>
                </table>
            </div>
        </div>

        <!-- Selected Tests -->
        <div class="section">
            <div class="section-header">
                <span><i class="fas fa-flask-vial"></i> Selected Tests</span>
                <i class="fas fa-chevron-down toggle-icon"></i>
            </div>
            <div class="section-content">
                <table>
                    <thead>
                        <tr>
                            <th><i class="fas fa-microscope"></i> Test Name</th>
                            <th style="text-align: right;"><i class="fas fa-rupee-sign"></i> Cost</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:set var="totalCost" value="${appointment.doctor.consultationFee}" />
                        <c:forEach var="test" items="${tests}">
                            <c:if test="${fn:contains(appointment.selectedTestIds, test.testId)}">
                                <c:set var="costClass" value="cost-low" />
                                <c:if test="${test.cost >= 2000}"><c:set var="costClass" value="cost-high" /></c:if>
                                <c:if test="${test.cost >= 1000 && test.cost < 2000}"><c:set var="costClass" value="cost-medium" /></c:if>
                                <tr class="${costClass}">
                                    <td><strong>${test.name}</strong></td>
                                    <td style="text-align: right;"><strong>₹${test.cost}</strong></td>
                                </tr>
                                <c:set var="totalCost" value="${totalCost + test.cost}" />
                            </c:if>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Prescribed Medicines -->
        <div class="section">
            <div class="section-header">
                <span><i class="fas fa-prescription-bottle-medical"></i> Prescribed Medicines</span>
                <i class="fas fa-chevron-down toggle-icon"></i>
            </div>
            <div class="section-content">
                <table>
                    <thead>
                        <tr>
                            <th><i class="fas fa-pills"></i> Medicine Name</th>
                            <th style="text-align: right;"><i class="fas fa-rupee-sign"></i> Unit Price</th>
                            <th style="text-align: center;"><i class="fas fa-cubes"></i> Qty</th>
                            <th style="text-align: right;"><i class="fas fa-rupee-sign"></i> Subtotal</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="mq" items="${medicineQuantities}">
                            <c:forEach var="med" items="${medicines}">
                                <c:if test="${mq.id == med.medicineId}">
                                    <c:set var="costClass" value="cost-low" />
                                    <c:if test="${med.pricePerUnit >= 500}"><c:set var="costClass" value="cost-high" /></c:if>
                                    <c:if test="${med.pricePerUnit >= 200 && med.pricePerUnit < 500}"><c:set var="costClass" value="cost-medium" /></c:if>
                                    <tr class="${costClass}">
                                        <td><strong>${med.name}</strong></td>
                                        <td style="text-align: right;">₹${med.pricePerUnit}</td>
                                        <td style="text-align: center;"><strong>${mq.qty}</strong></td>
                                        <c:set var="subTotal" value="${med.pricePerUnit * mq.qty}" />
                                        <td style="text-align: right;"><strong>₹${subTotal}</strong></td>
                                        <c:set var="totalCost" value="${totalCost + subTotal}" />
                                    </tr>
                                </c:if>
                            </c:forEach>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

    </div>

    <!-- Summary Panel -->
    <div class="summary-panel">
        <h3><i class="fas fa-receipt"></i> Cost Summary</h3>
        
        <div class="summary-item">
            <i class="fas fa-user-md"></i>
            <div>
                <div style="font-size: 12px; color: #718096; text-transform: uppercase; letter-spacing: 0.5px;">Doctor Consultation</div>
                <strong>₹${appointment.doctor.consultationFee}</strong>
            </div>
        </div>

        <div class="total-amount">
            <div style="font-size: 12px; opacity: 0.9; margin-bottom: 8px; text-transform: uppercase; letter-spacing: 0.5px;">Total Amount</div>
            ₹${totalCost}
        </div>
    </div>
</div>

<script>
    // Collapsible Sections with improved UX
    document.querySelectorAll('.section').forEach(section => {
        const header = section.querySelector('.section-header');
        const content = section.querySelector('.section-content');
        
        header.addEventListener('click', () => {
            section.classList.toggle('collapsed');
        });
    });

    // Add subtle animation on load
    document.querySelectorAll('.section').forEach((section, index) => {
        section.style.animation = `fadeIn 0.5s ease ${index * 0.1}s forwards`;
        section.style.opacity = '0';
    });

    const style = document.createElement('style');
    style.textContent = `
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
    `;
    document.head.appendChild(style);
</script>

</body>
</html>