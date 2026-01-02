<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Follow-up Test Results</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Inter', 'Segoe UI', sans-serif;
            background: #0a0e27;
            min-height: 100vh;
            position: relative;
            overflow-x: hidden;
        }
        
        /* Animated Background */
        .bg-animation {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 0;
            background: linear-gradient(45deg, #0a0e27, #1a1f3a, #0a0e27);
            background-size: 400% 400%;
            animation: gradientShift 15s ease infinite;
        }
        
        .bg-animation::before {
            content: '';
            position: absolute;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(59, 130, 246, 0.1) 0%, transparent 70%);
            animation: pulse 8s ease-in-out infinite;
        }
        
        @keyframes gradientShift {
            0%, 100% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
        }
        
        @keyframes pulse {
            0%, 100% { transform: translate(-25%, -25%) scale(1); opacity: 0.5; }
            50% { transform: translate(-25%, -25%) scale(1.1); opacity: 0.8; }
        }
        
        /* Loading Animation */
        .loader-wrapper {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: #0a0e27;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            z-index: 9999;
            transition: opacity 0.5s, visibility 0.5s;
        }
        
        .loader-wrapper.hidden {
            opacity: 0;
            visibility: hidden;
        }
        
        .dna-loader {
            position: relative;
            width: 100px;
            height: 100px;
        }
        
        .dna-strand {
            position: absolute;
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: #3b82f6;
            box-shadow: 0 0 20px #3b82f6;
        }
        
        .dna-strand:nth-child(1) { animation: dna1 2s infinite; }
        .dna-strand:nth-child(2) { animation: dna2 2s infinite; }
        .dna-strand:nth-child(3) { animation: dna3 2s infinite; }
        .dna-strand:nth-child(4) { animation: dna4 2s infinite; }
        
        @keyframes dna1 {
            0%, 100% { top: 0; left: 20px; background: #3b82f6; }
            25% { top: 25px; left: 50px; background: #8b5cf6; }
            50% { top: 50px; left: 80px; background: #ec4899; }
            75% { top: 75px; left: 50px; background: #8b5cf6; }
        }
        
        @keyframes dna2 {
            0%, 100% { top: 0; left: 80px; background: #ec4899; }
            25% { top: 25px; left: 50px; background: #8b5cf6; }
            50% { top: 50px; left: 20px; background: #3b82f6; }
            75% { top: 75px; left: 50px; background: #8b5cf6; }
        }
        
        @keyframes dna3 {
            0%, 100% { top: 100px; left: 20px; background: #3b82f6; }
            25% { top: 75px; left: 50px; background: #8b5cf6; }
            50% { top: 50px; left: 80px; background: #ec4899; }
            75% { top: 25px; left: 50px; background: #8b5cf6; }
        }
        
        @keyframes dna4 {
            0%, 100% { top: 100px; left: 80px; background: #ec4899; }
            25% { top: 75px; left: 50px; background: #8b5cf6; }
            50% { top: 50px; left: 20px; background: #3b82f6; }
            75% { top: 25px; left: 50px; background: #8b5cf6; }
        }
        
        .loading-text {
            color: #fff;
            margin-top: 40px;
            font-size: 1.2em;
            font-weight: 600;
            animation: textPulse 1.5s ease-in-out infinite;
        }
        
        @keyframes textPulse {
            0%, 100% { opacity: 0.5; }
            50% { opacity: 1; }
        }
        
        /* Main Container */
        .container {
            position: relative;
            z-index: 1;
            max-width: 1400px;
            margin: 40px auto;
            padding: 0 20px;
            opacity: 0;
            animation: fadeInUp 0.8s ease forwards 0.3s;
        }
        
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        /* Glass Morphism Header */
        .header {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 24px;
            padding: 50px 40px;
            margin-bottom: 30px;
            position: relative;
            overflow: hidden;
        }
        
        .header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(59, 130, 246, 0.1) 0%, transparent 70%);
            animation: rotate 20s linear infinite;
        }
        
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        
        .header-content {
            position: relative;
            z-index: 1;
            text-align: center;
        }
        
        .header-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 20px;
            background: linear-gradient(135deg, #3b82f6, #8b5cf6);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5em;
            color: white;
            box-shadow: 0 10px 40px rgba(59, 130, 246, 0.4);
            animation: float 3s ease-in-out infinite;
        }
        
        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
        }
        
        .header h1 {
            font-size: 2.8em;
            color: white;
            margin-bottom: 10px;
            font-weight: 700;
            text-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
        }
        
        .header p {
            color: rgba(255, 255, 255, 0.7);
            font-size: 1.2em;
        }
        
        /* Grid Layout */
        .grid-layout {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 30px;
            margin-bottom: 30px;
        }
        
        /* Card Styles */
        .card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 30px;
            position: relative;
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            animation: slideIn 0.6s ease forwards;
        }
        
        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(-30px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }
        
        .card:hover {
            transform: translateY(-5px);
            border-color: rgba(59, 130, 246, 0.5);
            box-shadow: 0 20px 60px rgba(59, 130, 246, 0.2);
        }
        
        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(90deg, #3b82f6, #8b5cf6, #ec4899);
            background-size: 200% 100%;
            animation: gradientSlide 3s ease infinite;
        }
        
        @keyframes gradientSlide {
            0%, 100% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
        }
        
        .card-header {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .card-icon {
            width: 50px;
            height: 50px;
            background: linear-gradient(135deg, #3b82f6, #8b5cf6);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5em;
            color: white;
            box-shadow: 0 5px 20px rgba(59, 130, 246, 0.4);
        }
        
        .card-title {
            font-size: 1.4em;
            color: white;
            font-weight: 600;
        }
        
        .info-row {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
            margin-bottom: 15px;
        }
        
        .info-item {
            background: rgba(255, 255, 255, 0.03);
            padding: 15px;
            border-radius: 12px;
            border: 1px solid rgba(255, 255, 255, 0.05);
            transition: all 0.3s;
        }
        
        .info-item:hover {
            background: rgba(255, 255, 255, 0.08);
            transform: translateX(5px);
        }
        
        .info-label {
            display: flex;
            align-items: center;
            gap: 8px;
            color: rgba(255, 255, 255, 0.6);
            font-size: 0.85em;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .info-label i {
            color: #3b82f6;
        }
        
        .info-value {
            color: white;
            font-size: 1.05em;
            font-weight: 500;
        }
        
        /* Results Table */
        .results-section {
            grid-column: 1 / -1;
        }
        
        .table-container {
            background: rgba(255, 255, 255, 0.03);
            border-radius: 16px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        thead {
            background: linear-gradient(135deg, rgba(59, 130, 246, 0.2), rgba(139, 92, 246, 0.2));
        }
        
        th {
            padding: 18px 15px;
            color: white;
            font-weight: 600;
            text-align: left;
            font-size: 0.9em;
            text-transform: uppercase;
            letter-spacing: 1px;
            border-bottom: 2px solid rgba(59, 130, 246, 0.3);
        }
        
        th i {
            margin-right: 8px;
            color: #3b82f6;
        }
        
        tbody tr {
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
            transition: all 0.3s;
        }
        
        tbody tr:hover {
            background: rgba(59, 130, 246, 0.1);
            transform: scale(1.01);
        }
        
        td {
            padding: 18px 15px;
            color: rgba(255, 255, 255, 0.8);
            font-size: 0.95em;
        }
        
        .result-value {
            font-weight: 600;
            font-size: 1.1em;
        }
        
        .result-high {
            color: #ef4444;
            background: rgba(239, 68, 68, 0.1);
            padding: 6px 12px;
            border-radius: 8px;
            display: inline-block;
        }
        
        .result-low {
            color: #f59e0b;
            background: rgba(245, 158, 11, 0.1);
            padding: 6px 12px;
            border-radius: 8px;
            display: inline-block;
        }
        
        .badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 0.85em;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .badge-high {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            color: white;
            box-shadow: 0 4px 15px rgba(239, 68, 68, 0.4);
        }
        
        .badge-low {
            background: linear-gradient(135deg, #f59e0b, #d97706);
            color: white;
            box-shadow: 0 4px 15px rgba(245, 158, 11, 0.4);
        }
        
        .badge-normal {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            box-shadow: 0 4px 15px rgba(16, 185, 129, 0.4);
        }
        
        .badge-completed {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            box-shadow: 0 4px 15px rgba(16, 185, 129, 0.4);
        }
        
        .badge-pending {
            background: linear-gradient(135deg, #8b5cf6, #7c3aed);
            color: white;
            box-shadow: 0 4px 15px rgba(139, 92, 246, 0.4);
        }
        
        .btn-pdf {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 20px;
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 600;
            font-size: 0.9em;
            transition: all 0.3s;
            box-shadow: 0 5px 20px rgba(16, 185, 129, 0.3);
        }
        
        .btn-pdf:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 30px rgba(16, 185, 129, 0.5);
        }
        
        .na-text {
            color: rgba(255, 255, 255, 0.3);
            font-style: italic;
        }
        
        @media (max-width: 1024px) {
            .grid-layout {
                grid-template-columns: 1fr;
            }
            
            .info-row {
                grid-template-columns: 1fr;
            }
        }
        
        @media (max-width: 768px) {
            .header h1 {
                font-size: 2em;
            }
            
            .card {
                padding: 20px;
            }
            
            .table-container {
                overflow-x: auto;
            }
            
            th, td {
                white-space: nowrap;
            }
        }
    </style>
</head>
<body>

<!-- Loading Animation -->
<div class="loader-wrapper" id="loader">
    <div class="dna-loader">
        <div class="dna-strand"></div>
        <div class="dna-strand"></div>
        <div class="dna-strand"></div>
        <div class="dna-strand"></div>
    </div>
    <div class="loading-text">Loading Medical Reports...</div>
</div>

<!-- Animated Background -->
<div class="bg-animation"></div>

<div class="container">
    <!-- Header -->
    <div class="header">
        <div class="header-content">
            <div class="header-icon">
                <i class="fas fa-heartbeat"></i>
            </div>
            <h1>Follow-up Lab Test Results</h1>
            <p>Comprehensive Medical Laboratory Analysis</p>
        </div>
    </div>

    <!-- Grid Layout -->
    <div class="grid-layout">
        <!-- Doctor Card -->
        <div class="card">
            <div class="card-header">
                <div class="card-icon">
                    <i class="fas fa-user-md"></i>
                </div>
                <h2 class="card-title">Physician Details</h2>
            </div>
            
            <div class="info-row">
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-user"></i>
                        <span>Doctor Name</span>
                    </div>
                    <div class="info-value">${labRequest.doctor.fullName}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-stethoscope"></i>
                        <span>Specialization</span>
                    </div>
                    <div class="info-value">${labRequest.doctor.specialization}</div>
                </div>
            </div>
            
            <div class="info-row">
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-hospital"></i>
                        <span>Department</span>
                    </div>
                    <div class="info-value">${labRequest.doctor.department}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-phone-alt"></i>
                        <span>Contact</span>
                    </div>
                    <div class="info-value">${labRequest.doctor.loginUser.number}</div>
                </div>
            </div>
        </div>

        <!-- Patient Card -->
        <div class="card">
            <div class="card-header">
                <div class="card-icon">
                    <i class="fas fa-user-injured"></i>
                </div>
                <h2 class="card-title">Patient Information</h2>
            </div>
            
            <div class="info-row">
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-id-card"></i>
                        <span>Full Name</span>
                    </div>
                    <div class="info-value">${labRequest.patient.fullName}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-venus-mars"></i>
                        <span>Age / Gender</span>
                    </div>
                    <div class="info-value">${labRequest.patient.age} / ${labRequest.patient.gender}</div>
                </div>
            </div>
            
            <div class="info-row">
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-mobile-alt"></i>
                        <span>Phone</span>
                    </div>
                    <div class="info-value">${labRequest.patient.phone}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-envelope"></i>
                        <span>Email</span>
                    </div>
                    <div class="info-value">${labRequest.patient.email}</div>
                </div>
            </div>
            
            <div class="info-row">
                <div class="info-item" style="grid-column: 1 / -1;">
                    <div class="info-label">
                        <i class="fas fa-map-marker-alt"></i>
                        <span>Address</span>
                    </div>
                    <div class="info-value">${labRequest.patient.address}</div>
                </div>
            </div>
        </div>

        <!-- Results Section -->
        <div class="card results-section">
            <div class="card-header">
                <div class="card-icon">
                    <i class="fas fa-vial"></i>
                </div>
                <h2 class="card-title">Laboratory Test Results</h2>
            </div>
            
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th><i class="fas fa-hashtag"></i>ID</th>
                            <th><i class="fas fa-microscope"></i>Test Name</th>
                            <th><i class="fas fa-chart-bar"></i>Result</th>
                            <th><i class="fas fa-ruler-combined"></i>Unit</th>
                            <th><i class="fas fa-arrows-alt-h"></i>Normal Range</th>
                            <th><i class="fas fa-flag"></i>Status</th>
                            <th><i class="fas fa-user-nurse"></i>Lab Staff</th>
                            <th><i class="fas fa-tasks"></i>Progress</th>
                            <th><i class="fas fa-calendar-check"></i>Date</th>
                            <th><i class="fas fa-file-pdf"></i>PDF</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="r" items="${testResults}">
                            <tr>
                                <td>#${r.followupResultId}</td>
                                <td><strong>${r.test.name}</strong></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${r.abnormalFlag == 'H'}">
                                            <span class="result-value result-high">${r.resultValue}</span>
                                        </c:when>
                                        <c:when test="${r.abnormalFlag == 'L'}">
                                            <span class="result-value result-low">${r.resultValue}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="result-value">${r.resultValue}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>${r.unit}</td>
                                <td>${r.normalRange}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${r.abnormalFlag == 'H'}">
                                            <span class="badge badge-high">
                                                <i class="fas fa-arrow-up"></i>High
                                            </span>
                                        </c:when>
                                        <c:when test="${r.abnormalFlag == 'L'}">
                                            <span class="badge badge-low">
                                                <i class="fas fa-arrow-down"></i>Low
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-normal">
                                                <i class="fas fa-check"></i>Normal
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${r.labStaff != null}">
                                           
                                        </c:when>
                                        <c:otherwise>
                                            <span class="na-text">N/A</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${r.status == 'Completed'}">
                                            <span class="badge badge-completed">
                                                <i class="fas fa-check-double"></i>${r.status}
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-pending">
                                                <i class="fas fa-clock"></i>${r.status}
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>${r.resultDate}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty r.resultPdfPath}">
                                            <a class="btn-pdf" href="viewFollowupResultPdf?resultId=${r.followupResultId}" target="_blank">
                                                <i class="fas fa-file-pdf"></i>View
                                            </a>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="na-text">N/A</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script>
    // Hide loader after page loads
    window.addEventListener('load', function() {
        setTimeout(function() {
            document.getElementById('loader').classList.add('hidden');
        }, 1500);
    });
</script>

</body>
</html>