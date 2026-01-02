<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Follow-up Lab Requests</title>

    <!-- Bootstrap & FontAwesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-color: #0d6efd;
            --secondary-color: #6c757d;
            --success-color: #198754;
            --warning-color: #ffc107;
            --danger-color: #dc3545;
            --light-bg: #f8f9fa;
            --card-shadow: 0 4px 20px rgba(0,0,0,0.08);
            --card-hover-shadow: 0 8px 30px rgba(0,0,0,0.12);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            font-family: "Poppins", sans-serif;
            min-height: 100vh;
            padding: 20px 0;
        }

        /* Loading Animation */
        .loading-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(255, 255, 255, 0.95);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 9999;
            transition: opacity 0.3s ease;
        }

        .loading-overlay.hidden {
            opacity: 0;
            pointer-events: none;
        }

        .loading-spinner {
            text-align: center;
        }

        .spinner-icon {
            font-size: 3rem;
            color: var(--primary-color);
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .loading-text {
            margin-top: 15px;
            color: var(--secondary-color);
            font-weight: 500;
        }

        /* Container */
        .container {
            max-width: 1200px;
            margin-top: 30px;
        }

        /* Header */
        .page-header {
            background: white;
            border-radius: 16px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: var(--card-shadow);
            text-align: center;
        }

        .page-header h2 {
            color: var(--primary-color);
            font-weight: 700;
            margin: 0;
            font-size: 2rem;
        }

        .page-header .subtitle {
            color: var(--secondary-color);
            margin-top: 8px;
            font-size: 0.95rem;
        }

        .page-header-icon {
            font-size: 2.5rem;
            color: var(--primary-color);
            margin-bottom: 15px;
            display: inline-block;
            animation: pulse 2s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.1); }
        }

        /* Alert */
        .alert {
            border-radius: 12px;
            border: none;
            box-shadow: var(--card-shadow);
            animation: slideDown 0.5s ease;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Cards */
        .lab-card {
            background: white;
            border-radius: 16px;
            box-shadow: var(--card-shadow);
            margin-bottom: 20px;
            overflow: hidden;
            transition: all 0.3s ease;
            animation: fadeInUp 0.5s ease;
            border: none;
        }

        .lab-card:hover {
            box-shadow: var(--card-hover-shadow);
            transform: translateY(-5px);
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

        .card-header {
            background: linear-gradient(135deg, var(--primary-color) 0%, #0a58ca 100%);
            color: white;
            padding: 20px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border: none;
        }

        .card-header-info {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            align-items: center;
        }

        .header-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 0.95rem;
        }

        .header-item i {
            font-size: 1.1rem;
        }

        .close-btn {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: white;
            width: 35px;
            height: 35px;
            border-radius: 50%;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .close-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: rotate(180deg);
        }

        .close-btn i {
            transition: transform 0.3s ease;
        }

        .card-body {
            padding: 25px;
            transition: all 0.3s ease;
        }

        .card-body.collapsed {
            max-height: 0;
            padding: 0 25px;
            opacity: 0;
            overflow: hidden;
        }

        .info-row {
            display: flex;
            align-items: flex-start;
            margin-bottom: 15px;
            padding: 12px;
            background: var(--light-bg);
            border-radius: 10px;
            transition: background 0.3s ease;
        }

        .info-row:hover {
            background: #e9ecef;
        }

        .info-row:last-child {
            margin-bottom: 0;
        }

        .info-icon {
            min-width: 35px;
            height: 35px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 8px;
            margin-right: 15px;
        }

        .info-icon.tests {
            background: rgba(13, 110, 253, 0.1);
            color: var(--primary-color);
        }

        .info-icon.status {
            background: rgba(23, 162, 184, 0.1);
            color: #17a2b8;
        }

        .info-icon.remark {
            background: rgba(108, 117, 125, 0.1);
            color: var(--secondary-color);
        }

        .info-content {
            flex: 1;
        }

        .info-label {
            font-weight: 600;
            color: var(--secondary-color);
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 5px;
        }

        .info-value {
            color: #212529;
            font-size: 1rem;
        }

        .status-badge {
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            display: inline-block;
            letter-spacing: 0.3px;
        }

        .status-pending {
            background: linear-gradient(135deg, #ffc107 0%, #ff9800 100%);
            color: #000;
        }

        .status-completed {
            background: linear-gradient(135deg, #198754 0%, #20c997 100%);
            color: white;
        }

        .action-btn {
            background: linear-gradient(135deg, var(--primary-color) 0%, #0a58ca 100%);
            border: none;
            padding: 12px 24px;
            border-radius: 10px;
            color: white;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-top: 15px;
            text-decoration: none;
            box-shadow: 0 4px 15px rgba(13, 110, 253, 0.3);
        }

        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(13, 110, 253, 0.4);
            color: white;
        }

        .action-btn i {
            transition: transform 0.3s ease;
        }

        .action-btn:hover i {
            transform: translateX(3px);
        }

        /* Statistics Bar */
        .stats-bar {
            background: white;
            border-radius: 16px;
            padding: 20px;
            margin-bottom: 30px;
            box-shadow: var(--card-shadow);
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
            gap: 20px;
        }

        .stat-item {
            text-align: center;
            padding: 10px;
        }

        .stat-value {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary-color);
        }

        .stat-label {
            font-size: 0.9rem;
            color: var(--secondary-color);
            margin-top: 5px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .card-header-info {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }

            .page-header h2 {
                font-size: 1.5rem;
            }

            .stats-bar {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>

<!-- Loading Overlay -->
<div class="loading-overlay" id="loadingOverlay">
    <div class="loading-spinner">
        <i class="fas fa-flask-vial spinner-icon"></i>
        <p class="loading-text">Loading lab requests...</p>
    </div>
</div>

<div class="container">
    <!-- Page Header -->
    <div class="page-header">
        <i class="fas fa-flask-vial page-header-icon"></i>
        <h2>Follow-up Lab Requests</h2>
        <p class="subtitle">Manage and track laboratory test follow-ups</p>
    </div>

    <!-- Statistics (Optional - if you have counts) -->
    <c:if test="${not empty follows}">
        <div class="stats-bar">
            <div class="stat-item">
                <div class="stat-value">${follows.size()}</div>
                <div class="stat-label">Total Requests</div>
            </div>
        </div>
    </c:if>

    <!-- No Data Alert -->
    <c:if test="${empty follows}">
        <div class="alert alert-warning text-center">
            <i class="fas fa-info-circle fa-2x mb-3"></i>
            <h5>No Follow-up Lab Requests Found</h5>
            <p class="mb-0">There are currently no follow-up lab requests to display.</p>
        </div>
    </c:if>

    <!-- Lab Request Cards -->
    <c:forEach var="f" items="${follows}" varStatus="status">
        <div class="lab-card" style="animation-delay: ${status.index * 0.1}s">
            <div class="card-header">
                <div class="card-header-info">
                    <div class="header-item">
                        <i class="fas fa-user-doctor"></i>
                        <span><strong>Dr.</strong> ${f.doctor.fullName}</span>
                    </div>
                    <div class="header-item">
                        <i class="fas fa-user"></i>
                        <span>${f.patient.fullName}</span>
                    </div>
                </div>
                <button class="close-btn" onclick="toggleCard(this)" aria-label="Toggle details">
                    <i class="fas fa-chevron-up"></i>
                </button>
            </div>
            <div class="card-body">
                <!-- Test Information -->
                <div class="info-row">
                    <div class="info-icon tests">
                        <i class="fas fa-flask-vial"></i>
                    </div>
                    <div class="info-content">
                        <div class="info-label">Requested Tests</div>
                        <div class="info-value">${f.testIds}</div>
                    </div>
                </div>

                <!-- Status Information -->
                <div class="info-row">
                    <div class="info-icon status">
                        <i class="fas fa-circle-info"></i>
                    </div>
                    <div class="info-content">
                        <div class="info-label">Current Status</div>
                        <div class="info-value">
                            <span class="status-badge ${f.status eq 'Pending' ? 'status-pending' : 'status-completed'}">
                                <i class="fas ${f.status eq 'Pending' ? 'fa-clock' : 'fa-check-circle'}"></i>
                                ${f.status}
                            </span>
                        </div>
                    </div>
                </div>

                <!-- Remarks -->
                <div class="info-row">
                    <div class="info-icon remark">
                        <i class="fas fa-note-sticky"></i>
                    </div>
                    <div class="info-content">
                        <div class="info-label">Remarks</div>
                        <div class="info-value">
                            <c:choose>
                                <c:when test="${empty f.statusRemark or f.statusRemark eq 'null'}">
                                    <em style="color: #6c757d;">No remarks available</em>
                                </c:when>
                                <c:otherwise>
                                    ${f.statusRemark}
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>

                <!-- Action Button -->
                <a href="addFollowupDetails?labRequestId=${f.followuplabRequestId}" class="action-btn">
                    <i class="fas fa-plus"></i>
                    <span>Add Details</span>
                </a>
            </div>
        </div>
    </c:forEach>
</div>

<script>
    // Hide loading overlay when page loads
    window.addEventListener('load', function() {
        setTimeout(function() {
            document.getElementById('loadingOverlay').classList.add('hidden');
        }, 500);
    });

    // Toggle card body with smooth animation
    function toggleCard(btn) {
        const body = btn.closest('.lab-card').querySelector('.card-body');
        const icon = btn.querySelector('i');
        
        body.classList.toggle('collapsed');
        icon.classList.toggle('fa-chevron-up');
        icon.classList.toggle('fa-chevron-down');
    }

    // Add stagger animation on scroll
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };

    const observer = new IntersectionObserver(function(entries) {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
            }
        });
    }, observerOptions);

    document.querySelectorAll('.lab-card').forEach(card => {
        observer.observe(card);
    });
</script>

</body>
</html>