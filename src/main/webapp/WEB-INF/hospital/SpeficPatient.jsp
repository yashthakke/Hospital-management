<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Patient Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary: #0066ff;
            --primary-dark: #0052cc;
            --secondary: #00d4ff;
            --success: #00b894;
            --danger: #ff6b6b;
            --warning: #ffa502;
            --info: #0099ff;
            --bg: #f8fafc;
            --text-dark: #1a202c;
            --text-light: #64748b;
            --white: #ffffff;
            --card-shadow: 0 10px 30px rgba(0, 102, 255, 0.12);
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
            background: linear-gradient(135deg, var(--bg) 0%, #f0f4f8 100%);
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', sans-serif;
            color: var(--text-dark);
            min-height: 100vh;
            padding: 30px 20px;
        }

        /* HEADER */
        .dashboard-header {
            text-align: center;
            margin-bottom: 50px;
            animation: slideDown 0.6s ease;
        }

        .dashboard-header h1 {
            font-size: 42px;
            font-weight: 900;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 10px;
        }

        .dashboard-header p {
            color: var(--text-light);
            font-size: 16px;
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

        /* MAIN CONTAINER */
        .dashboard-container {
            max-width: 1100px;
            margin: 0 auto;
        }

        /* SECTION CONTAINER */
        .section-container {
            background: var(--white);
            border-radius: 20px;
            padding: 40px;
            margin-bottom: 30px;
            box-shadow: var(--card-shadow);
            border-top: 5px solid var(--primary);
            animation: fadeInUp 0.6s ease;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .section-container:nth-child(2) {
            border-top-color: var(--primary);
        }

        .section-container:nth-child(3) {
            border-top-color: var(--danger);
        }

        .section-container:nth-child(4) {
            border-top-color: var(--warning);
        }

        /* SECTION TITLE */
        .section-title {
            font-size: 24px;
            font-weight: 800;
            color: var(--text-dark);
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 15px;
            padding-bottom: 15px;
            border-bottom: 2px solid rgba(0, 102, 255, 0.1);
        }

        .section-icon {
            width: 45px;
            height: 45px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 22px;
        }

        /* INFO GRID */
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
        }

        .info-item {
            background: linear-gradient(135deg, rgba(0, 102, 255, 0.02), rgba(0, 212, 255, 0.02));
            padding: 20px;
            border-radius: 15px;
            border: 1px solid rgba(0, 102, 255, 0.1);
            transition: all 0.3s ease;
        }

        .info-item:hover {
            background: linear-gradient(135deg, rgba(0, 102, 255, 0.08), rgba(0, 212, 255, 0.08));
            border-color: rgba(0, 102, 255, 0.2);
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0, 102, 255, 0.1);
        }

        .info-label {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            font-weight: 700;
            color: var(--text-light);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 8px;
        }

        .info-label i {
            color: var(--primary);
            font-size: 14px;
        }

        .info-value {
            font-size: 16px;
            font-weight: 600;
            color: var(--text-dark);
            word-break: break-word;
        }

        /* BADGES */
        .badge-custom {
            display: inline-block;
            padding: 8px 16px;
            font-size: 13px;
            font-weight: 700;
            border-radius: 30px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
        }

        .badge-role {
            background: linear-gradient(135deg, #0099ff, #00d4ff);
            color: white;
        }

        .badge-blood {
            background: linear-gradient(135deg, #ff6b6b, #ff8787);
            color: white;
        }

        .badge-marital {
            background: linear-gradient(135deg, #a855f7, #d946ef);
            color: white;
        }

        .badge-custom:hover {
            transform: scale(1.05);
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
        }

        /* EMPTY STATE */
        .empty-state {
            padding: 20px;
            background: rgba(100, 116, 139, 0.05);
            border-radius: 10px;
            color: var(--text-light);
            font-size: 14px;
            font-style: italic;
            text-align: center;
        }

        /* BUTTONS */
        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 14px 30px;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            font-weight: 700;
            border: none;
            border-radius: 50px;
            text-decoration: none;
            transition: all 0.3s ease;
            box-shadow: 0 8px 20px rgba(0, 102, 255, 0.3);
            margin-top: 40px;
        }

        .btn-back:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 30px rgba(0, 102, 255, 0.4);
            color: white;
        }

        .btn-back i {
            font-size: 18px;
        }

        /* RESPONSIVE */
        @media (max-width: 768px) {
            .dashboard-header h1 {
                font-size: 32px;
            }

            .section-container {
                padding: 25px;
            }

            .info-grid {
                grid-template-columns: 1fr;
                gap: 15px;
            }

            .section-title {
                font-size: 20px;
                gap: 10px;
            }

            .section-icon {
                width: 38px;
                height: 38px;
                font-size: 18px;
            }
        }

        /* ANIMATION DELAY */
        .section-container:nth-child(1) { animation-delay: 0.1s; }
        .section-container:nth-child(2) { animation-delay: 0.2s; }
        .section-container:nth-child(3) { animation-delay: 0.3s; }
        .section-container:nth-child(4) { animation-delay: 0.4s; }
    </style>
</head>
<body>

<div class="dashboard-container">
    <!-- HEADER -->
    <div class="dashboard-header">
        <h1><i class="fas fa-user-circle"></i> Patient Dashboard</h1>
        <p>Complete patient medical and personal information</p>
    </div>

    <!-- BASIC INFORMATION -->
    <div class="section-container">
        <div class="section-title">
            <div class="section-icon">
                <i class="fas fa-id-card"></i>
            </div>
            Basic Information
        </div>
        <div class="info-grid">
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-user"></i> Full Name
                </div>
                <div class="info-value">${patient.fullName}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-envelope"></i> Email
                </div>
                <div class="info-value">${patient.loginUser.email}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-phone"></i> Phone
                </div>
                <div class="info-value">${patient.phone}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-venus-mars"></i> Gender
                </div>
                <div class="info-value">${patient.gender}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-birthday-cake"></i> Age
                </div>
                <div class="info-value">${patient.age} years</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-map-marker-alt"></i> Address
                </div>
                <div class="info-value">${patient.address}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-droplet"></i> Blood Group
                </div>
                <div class="info-value">
                    <span class="badge-custom badge-blood">${patient.bloodGroup}</span>
                </div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-user-tag"></i> Role
                </div>
                <div class="info-value">
                    <span class="badge-custom badge-role">${patient.loginUser.role}</span>
                </div>
            </div>
        </div>
    </div>

    <!-- GUARDIAN INFORMATION -->
    <div class="section-container">
        <div class="section-title">
            <div class="section-icon">
                <i class="fas fa-users"></i>
            </div>
            Guardian & Emergency Contact
        </div>
        <div class="info-grid">
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-user-shield"></i> Guardian Name
                </div>
                <div class="info-value">${patient.guardianName != null && patient.guardianName != '' ? patient.guardianName : '<span class="empty-state">Not provided</span>'}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-link"></i> Relationship
                </div>
                <div class="info-value">${patient.guardianRelationship != null && patient.guardianRelationship != '' ? patient.guardianRelationship : '<span class="empty-state">Not provided</span>'}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-phone-alt"></i> Emergency Contact Name
                </div>
                <div class="info-value">${patient.emergencyContactName != null && patient.emergencyContactName != '' ? patient.emergencyContactName : '<span class="empty-state">Not provided</span>'}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-mobile-alt"></i> Emergency Phone
                </div>
                <div class="info-value">${patient.emergencyContactPhone != null && patient.emergencyContactPhone != '' ? patient.emergencyContactPhone : '<span class="empty-state">Not provided</span>'}</div>
            </div>
        </div>
    </div>

    <!-- MEDICAL INFORMATION -->
    <div class="section-container">
        <div class="section-title">
            <div class="section-icon">
                <i class="fas fa-heartbeat"></i>
            </div>
            Medical Information
        </div>
        <div class="info-grid">
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-history"></i> Medical History
                </div>
                <div class="info-value">${patient.medicalHistory != null && patient.medicalHistory != '' ? patient.medicalHistory : '<span class="empty-state">No history recorded</span>'}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-exclamation-triangle"></i> Allergies
                </div>
                <div class="info-value">${patient.allergies != null && patient.allergies != '' ? patient.allergies : '<span class="empty-state">No allergies recorded</span>'}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-leaf"></i> Lifestyle
                </div>
                <div class="info-value">${patient.lifestyle != null && patient.lifestyle != '' ? patient.lifestyle : '<span class="empty-state">Not specified</span>'}</div>
            </div>
        </div>
    </div>

    <!-- OCCUPATION & INSURANCE -->
    <div class="section-container">
        <div class="section-title">
            <div class="section-icon">
                <i class="fas fa-briefcase"></i>
            </div>
            Occupation & Insurance
        </div>
        <div class="info-grid">
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-briefcase"></i> Occupation
                </div>
                <div class="info-value">${patient.occupation != null && patient.occupation != '' ? patient.occupation : '<span class="empty-state">Not provided</span>'}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-globe"></i> Preferred Language
                </div>
                <div class="info-value">${patient.preferredLanguage != null && patient.preferredLanguage != '' ? patient.preferredLanguage : '<span class="empty-state">Not specified</span>'}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-ring"></i> Marital Status
                </div>
                <div class="info-value">
                    <span class="badge-custom badge-marital">${patient.maritalStatus != null && patient.maritalStatus != '' ? patient.maritalStatus : 'Not specified'}</span>
                </div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-shield-alt"></i> Insurance Provider
                </div>
                <div class="info-value">${patient.insuranceProvider != null && patient.insuranceProvider != '' ? patient.insuranceProvider : '<span class="empty-state">Not provided</span>'}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-file-contract"></i> Policy Number
                </div>
                <div class="info-value">${patient.insurancePolicyNumber != null && patient.insurancePolicyNumber != '' ? patient.insurancePolicyNumber : '<span class="empty-state">Not provided</span>'}</div>
            </div>
            <div class="info-item">
                <div class="info-label">
                    <i class="fas fa-calendar-check"></i> Insurance Validity
                </div>
                <div class="info-value">${patient.insuranceValidity != null && patient.insuranceValidity != '' ? patient.insuranceValidity : '<span class="empty-state">Not specified</span>'}</div>
            </div>
        </div>
    </div>

    <!-- BACK BUTTON -->
    <div style="text-align: center;">
        <a href="listPatient" class="btn-back">
            <i class="fas fa-arrow-left"></i> Back to Patient List
        </a>
    </div>
</div>

</body>
</html>