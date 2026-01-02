<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Add Time Slot</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #0f766e 0%, #115e59 50%, #134e4a 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            position: relative;
            overflow: hidden;
        }

        /* Animated background elements */
        body::before {
            content: '';
            position: fixed;
            top: -50%;
            right: -50%;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(16, 185, 129, 0.1) 0%, transparent 70%);
            border-radius: 50%;
            animation: float 20s ease-in-out infinite;
            z-index: 0;
        }

        body::after {
            content: '';
            position: fixed;
            bottom: -30%;
            left: -30%;
            width: 400px;
            height: 400px;
            background: radial-gradient(circle, rgba(45, 212, 191, 0.1) 0%, transparent 70%);
            border-radius: 50%;
            animation: float-reverse 25s ease-in-out infinite;
            z-index: 0;
        }

        @keyframes float {
            0%, 100% { transform: translate(0, 0); }
            50% { transform: translate(30px, 30px); }
        }

        @keyframes float-reverse {
            0%, 100% { transform: translate(0, 0); }
            50% { transform: translate(-30px, -30px); }
        }

        .form-wrapper {
            position: relative;
            z-index: 10;
            width: 100%;
        }

        .form-container {
            max-width: 550px;
            width: 100%;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 50px 40px;
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.2), 0 0 1px rgba(255, 255, 255, 0.5) inset;
            border: 1px solid rgba(255, 255, 255, 0.3);
            margin: 0 auto;
            animation: slideUp 0.6s cubic-bezier(0.34, 1.56, 0.64, 1);
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .header-section {
            text-align: center;
            margin-bottom: 35px;
        }

        .header-icon {
            width: 70px;
            height: 70px;
            background: linear-gradient(135deg, #0f766e 0%, #10b981 100%);
            border-radius: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 32px;
            color: white;
            box-shadow: 0 10px 25px rgba(15, 118, 110, 0.3);
            animation: scaleIn 0.6s cubic-bezier(0.34, 1.56, 0.64, 1);
        }

        @keyframes scaleIn {
            from {
                transform: scale(0.5);
                opacity: 0;
            }
            to {
                transform: scale(1);
                opacity: 1;
            }
        }

        h2 {
            color: #0f3d38;
            font-size: 28px;
            font-weight: 800;
            margin-bottom: 8px;
            letter-spacing: -0.5px;
        }

        .form-subtitle {
            color: #6ee7b7;
            font-size: 13px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .form-group {
            margin-bottom: 24px;
            animation: fadeInUp 0.6s ease backwards;
        }

        .form-group:nth-child(1) { animation-delay: 0.1s; }
        .form-group:nth-child(2) { animation-delay: 0.2s; }
        .form-group:nth-child(3) { animation-delay: 0.3s; }
        .form-group:nth-child(4) { animation-delay: 0.4s; }
        .form-group:nth-child(5) { animation-delay: 0.5s; }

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

        .form-label {
            font-weight: 700;
            color: #0f3d38;
            margin-bottom: 10px;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-label i {
            color: #10b981;
            font-size: 16px;
        }

        .form-control,
        .form-select {
            border: 2px solid #d1fae5;
            border-radius: 12px;
            padding: 14px 16px;
            font-size: 14px;
            font-family: inherit;
            background: #f0fdf4;
            color: #0f3d38;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #10b981;
            background: white;
            box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.1), inset 0 1px 2px rgba(0, 0, 0, 0.05);
            color: #0f3d38;
        }

        .form-control::placeholder {
            color: #a7f3d0;
        }

        .form-select option {
            background: white;
            color: #0f3d38;
        }

        .form-select option:hover {
            background: #d1fae5;
        }

        .input-group-text {
            background: #f0fdf4;
            border: 2px solid #d1fae5;
            color: #10b981;
            font-weight: 600;
        }

        .btn-submit {
            background: linear-gradient(135deg, #0f766e 0%, #10b981 100%);
            color: white;
            font-weight: 700;
            font-size: 15px;
            padding: 14px 24px;
            border: none;
            border-radius: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            cursor: pointer;
            width: 100%;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            box-shadow: 0 15px 30px rgba(15, 118, 110, 0.3);
            position: relative;
            overflow: hidden;
        }

        .btn-submit::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
            transition: left 0.5s;
        }

        .btn-submit:hover::before {
            left: 100%;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 20px 40px rgba(15, 118, 110, 0.4);
            background: linear-gradient(135deg, #134e4a 0%, #059669 100%);
        }

        .btn-submit:active {
            transform: translateY(0);
        }

        .form-text {
            color: #a7f3d0;
            font-size: 12px;
            margin-top: 6px;
            font-weight: 500;
        }

        /* Input group styling */
        .time-input-group {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }

        .time-input-wrapper {
            flex: 1;
            min-width: 200px;
        }

        /* Success message styling (if needed) */
        .alert {
            border-radius: 12px;
            border: none;
            font-weight: 600;
            margin-bottom: 20px;
            animation: slideDown 0.4s ease;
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

        .alert-success {
            background: linear-gradient(135deg, #d1fae5 0%, #a7f3d0 100%);
            color: #065f46;
            border: 1px solid #6ee7b7;
        }

        .alert-danger {
            background: linear-gradient(135deg, #fee2e2 0%, #fecaca 100%);
            color: #7f1d1d;
            border: 1px solid #fca5a5;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .form-container {
                padding: 35px 25px;
                border-radius: 20px;
            }

            h2 {
                font-size: 24px;
            }

            .header-icon {
                width: 60px;
                height: 60px;
                font-size: 28px;
            }

            .time-input-group {
                flex-direction: column;
            }

            .time-input-wrapper {
                min-width: 100%;
            }

            .form-label {
                font-size: 13px;
            }

            .form-control,
            .form-select {
                font-size: 13px;
                padding: 12px 14px;
            }
        }

        /* Dark mode support */
        @media (prefers-color-scheme: dark) {
            .form-container {
                background: rgba(15, 24, 23, 0.85);
            }

            .form-control,
            .form-select {
                background: rgba(16, 185, 129, 0.05);
                border-color: rgba(16, 185, 129, 0.3);
                color: #d1fae5;
            }

            .form-control::placeholder {
                color: #6ee7b7;
            }

            .form-label {
                color: #a7f3d0;
            }

            h2 {
                color: #d1fae5;
            }
        }
    </style>
</head>
<body>

<div class="form-wrapper">
    <div class="form-container">
        <div class="header-section">
            <div class="header-icon">
                <i class="fas fa-clock"></i>
            </div>
            <h2>Schedule Time Slot</h2>
            <p class="form-subtitle">Create Weekly Staff Schedule</p>
        </div>

        <form action="saveTimeSlot" method="post" novalidate>
            <!-- Staff Selection -->
            <div class="form-group">
                <label class="form-label" for="staffId">
                    <i class="fas fa-user-tie"></i> Select Staff
                </label>
                <select class="form-select" id="staffId" name="staffId" required>
                    <option value="">-- Select Staff Member --</option>
                    <c:forEach var="staff" items="${staffList}">
                        <option value="${staff.staffId}">
                            ${staff.loginUser.username} - ${staff.department.departmentName}
                        </option>
                    </c:forEach>
                </select>
                <small class="form-text">Choose the staff member for this schedule</small>
            </div>

            <!-- Week Start Date -->
            <div class="form-group">
                <label class="form-label" for="weekStartDate">
                    <i class="fas fa-calendar-week"></i> Week Starting (Monday)
                </label>
                <input type="date" class="form-control" id="weekStartDate" name="weekStartDate" required>
                <small class="form-text">Select the Monday of the week</small>
            </div>

            <!-- Shift Times -->
            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-hourglass-start"></i> Shift Duration
                </label>
                <div class="time-input-group">
                    <div class="time-input-wrapper">
                        <label class="form-label" style="text-transform: none; font-size: 12px; margin-bottom: 6px; color: #6ee7b7;">
                            Start Time
                        </label>
                        <input type="time" class="form-control" id="shiftStartTime" name="shiftStartTime" required>
                    </div>
                    <div class="time-input-wrapper">
                        <label class="form-label" style="text-transform: none; font-size: 12px; margin-bottom: 6px; color: #6ee7b7;">
                            End Time
                        </label>
                        <input type="time" class="form-control" id="shiftEndTime" name="shiftEndTime" required>
                    </div>
                </div>
                <small class="form-text">Set the working hours for this shift</small>
            </div>

            <!-- Submit Button -->
            <div style="margin-top: 32px;">
                <button type="submit" class="btn-submit">
                    <i class="fas fa-plus-circle"></i>
                    <span>Create Time Slot</span>
                </button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Form validation feedback
    (function() {
        'use strict';
        const form = document.querySelector('form');
        
        form.addEventListener('submit', function(event) {
            if (!form.checkValidity()) {
                event.preventDefault();
                event.stopPropagation();
            }
            form.classList.add('was-validated');
        }, false);

        // Time validation
        const startTime = document.getElementById('shiftStartTime');
        const endTime = document.getElementById('shiftEndTime');

        endTime?.addEventListener('change', function() {
            if (startTime.value && endTime.value) {
                if (startTime.value >= endTime.value) {
                    endTime.setCustomValidity('End time must be after start time');
                } else {
                    endTime.setCustomValidity('');
                }
            }
        });
    })();
</script>

</body>
</html>