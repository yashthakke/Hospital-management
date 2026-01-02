<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add Follow-up Test Results</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Bootstrap & Font Awesome & Google Fonts -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
   

    <style>
        :root {
            --primary: #6366f1;
            --primary-dark: #4f46e5;
            --primary-light: #818cf8;
            --secondary: #ec4899;
            --success: #10b981;
            --danger: #ef4444;
            --warning: #f59e0b;
            --info: #06b6d4;
            --dark: #1e293b;
            --light: #f1f5f9;
            --white: #ffffff;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            min-height: 100vh;
            padding: 2rem 0;
            position: relative;
            overflow-x: hidden;
        }

        body::before {
            content: '';
            position: fixed;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 1px, transparent 1px);
            background-size: 50px 50px;
            animation: backgroundMove 20s linear infinite;
            pointer-events: none;
        }

        @keyframes backgroundMove {
            0% { transform: translate(0, 0); }
            100% { transform: translate(50px, 50px); }
        }

        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 1rem;
            position: relative;
            z-index: 1;
        }

        /* Loading Overlay */
        .loading-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.85);
            backdrop-filter: blur(10px);
            z-index: 9999;
            justify-content: center;
            align-items: center;
        }

        .loading-overlay.active {
            display: flex;
            animation: fadeIn 0.3s ease;
        }

        .spinner-container {
            text-align: center;
            color: white;
        }

        .spinner-wrapper {
            position: relative;
            width: 100px;
            height: 100px;
            margin: 0 auto 2rem;
        }

        .spinner {
            position: absolute;
            width: 100%;
            height: 100%;
            border: 4px solid transparent;
            border-top-color: var(--primary-light);
            border-radius: 50%;
            animation: spin 1s cubic-bezier(0.68, -0.55, 0.265, 1.55) infinite;
        }

        .spinner:nth-child(2) {
            border-top-color: var(--secondary);
            animation-delay: -0.15s;
        }

        .spinner:nth-child(3) {
            border-top-color: var(--success);
            animation-delay: -0.3s;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        .loading-text {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
            animation: pulse 1.5s ease infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.5; }
        }

        /* Page Header */
        .page-header {
            background: linear-gradient(135deg, rgba(255,255,255,0.95), rgba(255,255,255,0.85));
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 2.5rem;
            margin-bottom: 2rem;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3), 0 0 0 1px rgba(255, 255, 255, 0.5) inset;
            border: 1px solid rgba(255, 255, 255, 0.2);
            animation: slideDown 0.6s cubic-bezier(0.68, -0.55, 0.265, 1.55);
            position: relative;
            overflow: hidden;
        }

        .page-header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: linear-gradient(45deg, transparent, rgba(255,255,255,0.1), transparent);
            animation: shimmer 3s infinite;
        }

        @keyframes shimmer {
            0% { transform: translateX(-100%) translateY(-100%) rotate(45deg); }
            100% { transform: translateX(100%) translateY(100%) rotate(45deg); }
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-50px) scale(0.9);
            }
            to {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        .page-header-content {
            display: flex;
            align-items: center;
            gap: 1.5rem;
            position: relative;
            z-index: 1;
        }

        .page-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            color: white;
            box-shadow: 0 10px 30px rgba(99, 102, 241, 0.4);
            animation: float 3s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .page-header h1 {
            font-size: 2rem;
            font-weight: 700;
            color: var(--dark);
            margin: 0;
            line-height: 1.2;
        }

        .page-header p {
            color: #64748b;
            margin: 0.5rem 0 0 0;
            font-size: 0.95rem;
        }

        /* Cards */
        .card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 24px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.2);
            margin-bottom: 2rem;
            overflow: hidden;
            animation: fadeInUp 0.6s cubic-bezier(0.68, -0.55, 0.265, 1.55);
            transition: all 0.4s cubic-bezier(0.68, -0.55, 0.265, 1.55);
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 30px 80px rgba(0, 0, 0, 0.3);
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(40px) scale(0.95);
            }
            to {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        .card-header {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark), var(--secondary));
            background-size: 200% 200%;
            animation: gradientShift 5s ease infinite;
            padding: 2rem 2.5rem;
            border: none;
            position: relative;
            overflow: hidden;
        }

        @keyframes gradientShift {
            0%, 100% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
        }

        .card-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(45deg, transparent, rgba(255,255,255,0.1), transparent);
            animation: shimmer 3s infinite;
        }

        .card-header-content {
            display: flex;
            align-items: center;
            gap: 1rem;
            position: relative;
            z-index: 1;
        }

        .card-icon {
            width: 50px;
            height: 50px;
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(10px);
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .card-header h5 {
            margin: 0;
            color: white;
            font-weight: 600;
            font-size: 1.4rem;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
        }

        .card-body {
            padding: 2.5rem;
        }

        /* Info Grid */
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .info-item {
            background: linear-gradient(135deg, #f8fafc 0%, #e0e7ff 100%);
            border: 2px solid transparent;
            border-radius: 16px;
            padding: 1.25rem;
            transition: all 0.3s cubic-bezier(0.68, -0.55, 0.265, 1.55);
            position: relative;
            overflow: hidden;
        }

        .info-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 4px;
            height: 100%;
            background: linear-gradient(180deg, var(--primary), var(--secondary));
            transform: scaleY(0);
            transition: transform 0.3s ease;
        }

        .info-item:hover {
            border-color: var(--primary);
            transform: translateX(8px) scale(1.02);
            box-shadow: 0 10px 30px rgba(99, 102, 241, 0.2);
        }

        .info-item:hover::before {
            transform: scaleY(1);
        }

        .info-content {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .info-icon {
            width: 45px;
            height: 45px;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.2rem;
            flex-shrink: 0;
            box-shadow: 0 5px 15px rgba(99, 102, 241, 0.3);
        }

        .info-text {
            flex: 1;
        }

        .info-label {
            font-size: 0.8rem;
            color: #64748b;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 0.25rem;
        }

        .info-value {
            font-size: 1rem;
            color: var(--dark);
            font-weight: 600;
        }

        .divider {
            height: 2px;
            background: linear-gradient(90deg, transparent, var(--primary-light), transparent);
            margin: 2rem 0;
            border: none;
        }

        /* Test Sections */
        .test-section {
            background: linear-gradient(135deg, rgba(255,255,255,0.9) 0%, rgba(240,245,255,0.9) 100%);
            backdrop-filter: blur(10px);
            border: 2px solid rgba(99, 102, 241, 0.2);
            border-radius: 20px;
            padding: 2rem;
            margin-bottom: 2rem;
            position: relative;
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.68, -0.55, 0.265, 1.55);
            animation: fadeIn 0.6s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: scale(0.95); }
            to { opacity: 1; transform: scale(1); }
        }

        .test-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, var(--primary), var(--secondary), var(--info));
            background-size: 200% 100%;
            animation: slideGradient 3s ease infinite;
        }

        @keyframes slideGradient {
            0%, 100% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
        }

        .test-section:hover {
            border-color: var(--primary);
            box-shadow: 0 20px 50px rgba(99, 102, 241, 0.25);
            transform: translateY(-5px) scale(1.01);
        }

        .test-header {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 2rem;
            padding-bottom: 1.5rem;
            border-bottom: 2px solid rgba(99, 102, 241, 0.1);
        }

        .test-icon-wrapper {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, var(--info), #0891b2);
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.75rem;
            box-shadow: 0 10px 25px rgba(6, 182, 212, 0.3);
            animation: pulse-glow 2s ease-in-out infinite;
        }

        @keyframes pulse-glow {
            0%, 100% { box-shadow: 0 10px 25px rgba(6, 182, 212, 0.3); }
            50% { box-shadow: 0 10px 35px rgba(6, 182, 212, 0.5); }
        }

        .test-header h6 {
            margin: 0;
            color: var(--dark);
            font-weight: 700;
            font-size: 1.3rem;
        }

        .test-badge {
            margin-left: auto;
            padding: 0.5rem 1rem;
            background: linear-gradient(135deg, var(--success), #059669);
            color: white;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            box-shadow: 0 5px 15px rgba(16, 185, 129, 0.3);
        }

        /* Form Controls */
        .form-label {
            font-weight: 600;
            color: var(--dark);
            margin-bottom: 0.75rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            font-size: 0.95rem;
        }

        .form-label i {
            color: var(--primary);
            font-size: 1.1rem;
        }

        .required::after {
            content: " *";
            color: var(--danger);
            font-weight: 700;
            font-size: 1.2rem;
        }

        .form-control, .form-select {
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            padding: 0.9rem 1.2rem;
            transition: all 0.3s cubic-bezier(0.68, -0.55, 0.265, 1.55);
            font-size: 1rem;
            background: white;
            font-family: 'Poppins', sans-serif;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.1);
            outline: none;
            transform: translateY(-2px);
        }

        .form-control:hover, .form-select:hover {
            border-color: var(--primary-light);
        }

        .form-control::placeholder {
            color: #94a3b8;
        }

        /* File Upload */
        .file-upload-wrapper {
            position: relative;
        }

        .file-upload-wrapper input[type="file"] {
            cursor: pointer;
            border: 2px dashed #cbd5e1;
            background: linear-gradient(135deg, #f8fafc, #f1f5f9);
        }

        .file-upload-wrapper input[type="file"]:hover {
            border-color: var(--primary);
            background: linear-gradient(135deg, #eef2ff, #e0e7ff);
        }

        .file-upload-wrapper input[type="file"]::-webkit-file-upload-button {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            padding: 0.7rem 1.5rem;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-weight: 600;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s ease;
            margin-right: 1rem;
        }

        .file-upload-wrapper input[type="file"]::-webkit-file-upload-button:hover {
            background: linear-gradient(135deg, var(--primary-dark), var(--secondary));
            transform: scale(1.05);
        }

        /* Buttons */
        .btn {
            padding: 1rem 2.5rem;
            border-radius: 14px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: all 0.3s cubic-bezier(0.68, -0.55, 0.265, 1.55);
            display: inline-flex;
            align-items: center;
            gap: 0.75rem;
            border: none;
            font-size: 0.95rem;
            position: relative;
            overflow: hidden;
        }

        .btn::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.3);
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }

        .btn:hover::before {
            width: 300px;
            height: 300px;
        }

        .btn i {
            position: relative;
            z-index: 1;
        }

        .btn span {
            position: relative;
            z-index: 1;
        }

        .btn-success {
            background: linear-gradient(135deg, var(--success), #059669);
            color: white;
            box-shadow: 0 10px 30px rgba(16, 185, 129, 0.3);
        }

        .btn-success:hover {
            background: linear-gradient(135deg, #059669, #047857);
            transform: translateY(-3px);
            box-shadow: 0 15px 40px rgba(16, 185, 129, 0.4);
        }

        .btn-secondary {
            background: linear-gradient(135deg, #64748b, #475569);
            color: white;
            box-shadow: 0 10px 30px rgba(100, 116, 139, 0.3);
        }

        .btn-secondary:hover {
            background: linear-gradient(135deg, #475569, #334155);
            transform: translateY(-3px);
            box-shadow: 0 15px 40px rgba(100, 116, 139, 0.4);
        }

        .action-buttons {
            display: flex;
            gap: 1.5rem;
            justify-content: flex-end;
            margin-top: 3rem;
            padding-top: 2.5rem;
            border-top: 2px solid rgba(99, 102, 241, 0.1);
        }

        /* Alert Styling */
        .text-muted {
            color: #64748b !important;
            font-size: 0.875rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            margin-top: 0.5rem;
        }

        /* Responsive */
        @media (max-width: 768px) {
            body {
                padding: 1rem 0;
            }

            .page-header, .card-body {
                padding: 1.5rem;
            }

            .page-icon {
                width: 60px;
                height: 60px;
                font-size: 2rem;
            }

            .page-header h1 {
                font-size: 1.5rem;
            }

            .test-section {
                padding: 1.5rem;
            }

            .action-buttons {
                flex-direction: column;
            }

            .btn {
                width: 100%;
                justify-content: center;
            }

            .info-grid {
                grid-template-columns: 1fr;
            }
        }

        /* Accessibility */
        .form-control:focus-visible,
        .form-select:focus-visible,
        .btn:focus-visible {
            outline: 3px solid var(--primary-light);
            outline-offset: 2px;
        }
    </style>
   
</head>
<body>
<div class="container main-container">
    <!-- Page Header & Patient Info (unchanged) -->
    <div class="page-header">
        <div class="page-header-content">
            <div class="page-icon"><i class="fas fa-flask"></i></div>
            <div>
                <h1>Follow-up Laboratory Test Results</h1>
                <p><i class="fas fa-shield-alt"></i> Secure medical data entry system</p>
            </div>
        </div>
    </div>

    <!-- Patient & Request Details Card -->
    <div class="card">
        <div class="card-header">
            <div class="card-header-content">
                <div class="card-icon"><i class="fas fa-user-injured"></i></div>
                <h5>Patient Information</h5>
            </div>
        </div>
        <div class="card-body">
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-content">
                        <div class="info-icon"><i class="fas fa-user"></i></div>
                        <div class="info-text">
                            <div class="info-label">Full Name</div>
                            <div class="info-value">${labRequest.patient.fullName}</div>
                        </div>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-content">
                        <div class="info-icon"><i class="fas fa-venus-mars"></i></div>
                        <div class="info-text">
                            <div class="info-label">Gender</div>
                            <div class="info-value">${labRequest.patient.gender}</div>
                        </div>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-content">
                        <div class="info-icon"><i class="fas fa-calendar-alt"></i></div>
                        <div class="info-text">
                            <div class="info-label">Age</div>
                            <div class="info-value">${labRequest.patient.age} years</div>
                        </div>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-content">
                        <div class="info-icon"><i class="fas fa-phone"></i></div>
                        <div class="info-text">
                            <div class="info-label">Phone</div>
                            <div class="info-value">${labRequest.patient.phone}</div>
                        </div>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-content">
                        <div class="info-icon"><i class="fas fa-envelope"></i></div>
                        <div class="info-text">
                            <div class="info-label">Email</div>
                            <div class="info-value">${labRequest.patient.email}</div>
                        </div>
                    </div>
                </div>
            </div>

            <hr class="divider">

            <div class="info-grid">
                <div class="info-item">
                    <div class="info-content">
                        <div class="info-icon"><i class="fas fa-user-md"></i></div>
                        <div class="info-text">
                            <div class="info-label">Referring Doctor</div>
                            <div class="info-value">${labRequest.doctor.fullName}</div>
                        </div>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-content">
                        <div class="info-icon"><i class="fas fa-hashtag"></i></div>
                        <div class="info-text">
                            <div class="info-label">Request ID</div>
                            <div class="info-value">${labRequest.followuplabRequestId}</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Test Results Form Card -->
    <div class="card">
        <div class="card-header">
            <div class="card-header-content">
                <div class="card-icon"><i class="fas fa-vials"></i></div>
                <h5>Laboratory Test Results Entry</h5>
            </div>
        </div>
        <div class="card-body">
            <form action="saveFollowupResult" method="post" enctype="multipart/form-data" id="resultsForm">
                <input type="hidden" name="labRequestId" value="${labRequest.followuplabRequestId}" />

                <!-- Loop through tests -->
                <c:forEach var="t" items="${tests}" varStatus="status">
                    <c:if test="${testIdList.contains(t.testId)}">
                        <div class="test-section">
                            <div class="test-header">
                                <div class="test-icon-wrapper"><i class="fas fa-vial"></i></div>
                                <h6>${t.name}</h6>
                                <span class="test-badge"><i class="fas fa-check-circle"></i> Active</span>
                            </div>

                            <div class="row mb-3">
                                <!-- Result Value -->
                                <div class="col-md-4 mb-3">
                                    <label class="form-label required"><i class="fas fa-chart-line"></i> Result Value</label>
                                    <input type="text" 
                                           class="form-control" 
                                           name="resultValues" 
                                           placeholder="Enter result value" 
                                           required>
                                </div>

                                <!-- Unit -->
                                <div class="col-md-4 mb-3">
                                    <label class="form-label"><i class="fas fa-ruler"></i> Unit</label>
                                    <input type="text" 
                                           class="form-control" 
                                           name="units" 
                                           placeholder="Unit (e.g., mg/dL)">
                                </div>

                                <!-- Normal Range -->
                                <div class="col-md-4 mb-3">
                                    <label class="form-label"><i class="fas fa-balance-scale"></i> Normal Range</label>
                                    <input type="text" 
                                           class="form-control" 
                                           name="normalRanges" 
                                           placeholder="Normal range">
                                </div>

                                <!-- Abnormal Flag -->
                                <div class="col-md-4 mb-3">
                                    <label class="form-label"><i class="fas fa-exclamation-triangle"></i> Abnormal Flag</label>
                                    <select class="form-select" name="abnormalFlags">
                                        <option value="">Select</option>
                                        <option value="High">High</option>
                                        <option value="Low">Low</option>
                                        <option value="Normal">Normal</option>
                                    </select>
                                </div>

                                <!-- Technician Remarks -->
                                <div class="col-md-8 mb-3">
                                    <label class="form-label"><i class="fas fa-comment-medical"></i> Technician Remarks</label>
                                    <input type="text" class="form-control" name="technicianRemarks" placeholder="Remarks">
                                </div>

                                <!-- Upload PDF -->
                                <div class="col-md-12 mb-3">
                                    <label class="form-label"><i class="fas fa-file-upload"></i> Upload Result PDF</label>
                                    <input type="file" class="form-control" name="resultPdfs" accept=".pdf">
                                </div>
                            </div>
                        </div>
                    </c:if>
                </c:forEach>

                <!-- Submit Buttons -->
                <div class="action-buttons">
                    <button type="submit" class="btn btn-success"><i class="fas fa-save"></i> <span>Save Results</span></button>
                    <a href="followupList" class="btn btn-secondary"><i class="fas fa-times"></i> <span>Cancel</span></a>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    const form = document.getElementById('resultsForm');
    const overlay = document.getElementById('loadingOverlay');

    form.addEventListener('submit', () => {
        overlay.classList.add('active');
    });
</script>
</body>
</html>
