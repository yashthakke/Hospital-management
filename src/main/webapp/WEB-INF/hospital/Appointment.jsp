<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Book Appointment</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', 'Poppins', sans-serif;
            background: linear-gradient(180deg, #fef5e7 0%, #fde9d9 50%, #fce0c7 100%);
            min-height: 100vh;
            padding: 30px 20px;
        }

        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            align-items: start;
        }

        /* LEFT SIDE - VISUAL SECTION */
        .visual-section {
            display: flex;
            flex-direction: column;
            gap: 25px;
            animation: slideInLeft 0.8s ease;
        }

        @keyframes slideInLeft {
            from {
                opacity: 0;
                transform: translateX(-40px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .hero-card {
            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a52 100%);
            border-radius: 25px;
            padding: 40px 30px;
            color: #fff;
            box-shadow: 0 15px 40px rgba(255, 107, 107, 0.3);
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .hero-card::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 300px;
            height: 300px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            animation: float 6s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px) translateX(0px); }
            50% { transform: translateY(-30px) translateX(30px); }
        }

        .hero-icon {
            font-size: 5rem;
            margin-bottom: 20px;
            position: relative;
            z-index: 1;
            animation: pulse-icon 2s ease-in-out infinite;
        }

        @keyframes pulse-icon {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.1); }
        }

        .hero-title {
            font-size: 2.2rem;
            font-weight: 800;
            margin-bottom: 15px;
            position: relative;
            z-index: 1;
        }

        .hero-subtitle {
            font-size: 1rem;
            opacity: 0.95;
            line-height: 1.6;
            position: relative;
            z-index: 1;
        }

        .benefits-container {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .benefit-card {
            background: #fff;
            border-radius: 18px;
            padding: 20px;
            display: flex;
            gap: 15px;
            align-items: flex-start;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
            border-left: 5px solid #ff6b6b;
            transition: all 0.3s ease;
            animation: slideUp 0.6s ease backwards;
        }

        .benefit-card:nth-child(1) { animation-delay: 0.1s; }
        .benefit-card:nth-child(2) { animation-delay: 0.2s; }
        .benefit-card:nth-child(3) { animation-delay: 0.3s; }
        .benefit-card:nth-child(4) { animation-delay: 0.4s; }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .benefit-card:hover {
            transform: translateX(10px);
            box-shadow: 0 12px 30px rgba(255, 107, 107, 0.15);
        }

        .benefit-icon {
            font-size: 1.8rem;
            color: #ff6b6b;
            flex-shrink: 0;
            animation: bounce 2s ease-in-out infinite;
        }

        .benefit-card:nth-child(1) .benefit-icon { animation-delay: 0s; }
        .benefit-card:nth-child(2) .benefit-icon { animation-delay: 0.3s; }
        .benefit-card:nth-child(3) .benefit-icon { animation-delay: 0.6s; }
        .benefit-card:nth-child(4) .benefit-icon { animation-delay: 0.9s; }

        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-8px); }
        }

        .benefit-text h4 {
            font-size: 1.05rem;
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: 5px;
        }

        .benefit-text p {
            font-size: 0.9rem;
            color: #666;
            margin: 0;
        }

        /* RIGHT SIDE - FORM SECTION */
        .form-section {
            background: #fff;
            border-radius: 25px;
            padding: 35px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.1);
            border: 2px solid #fff5e6;
            animation: slideInRight 0.8s ease;
            height: fit-content;
        }

        @keyframes slideInRight {
            from {
                opacity: 0;
                transform: translateX(40px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .form-title {
            font-size: 1.8rem;
            font-weight: 800;
            color: #1a1a2e;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }

        .form-title i {
            font-size: 2rem;
            color: #ff6b6b;
            animation: rotate 4s linear infinite;
        }

        @keyframes rotate {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .form-subtitle {
            color: #666;
            font-size: 0.95rem;
        }

        .form-groups-wrapper {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .form-group.full {
            grid-column: 1 / -1;
        }

        .form-group label {
            font-weight: 700;
            color: #1a1a2e;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-group label i {
            font-size: 1.1rem;
            color: #ff6b6b;
            transition: all 0.3s ease;
        }

        .form-group:focus-within label i {
            transform: scale(1.25) rotate(15deg);
        }

        .input-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-wrapper i {
            position: absolute;
            left: 14px;
            color: #ff6b6b;
            font-size: 1rem;
            pointer-events: none;
            transition: all 0.3s ease;
        }

        .input-wrapper:focus-within i {
            transform: scale(1.2);
            color: #ee5a52;
        }

        input, select, textarea {
            width: 100%;
            padding: 12px 14px 12px 42px;
            border-radius: 12px;
            border: 2px solid #f0f0f0;
            font-size: 13px;
            font-weight: 500;
            transition: all 0.3s ease;
            background: #fafbfc;
            font-family: 'Segoe UI', sans-serif;
        }

        textarea {
            padding: 12px 14px 12px 42px;
            min-height: 80px;
            resize: none;
        }

        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #ff6b6b;
            background: #fff;
            box-shadow: 0 0 0 4px rgba(255, 107, 107, 0.1);
            transform: translateY(-2px);
        }

        /* Select styling */
        select {
            appearance: none;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23ff6b6b' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 12px center;
            background-size: 18px;
            padding-right: 40px;
        }

        /* Radio styling */
        .radio-group {
            display: flex;
            gap: 25px;
            margin-top: 8px;
        }

        .radio-option {
            display: flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .radio-option input[type="radio"] {
            width: 18px;
            height: 18px;
            padding: 0;
            cursor: pointer;
            accent-color: #ff6b6b;
        }

        .radio-option label {
            margin: 0;
            cursor: pointer;
            font-weight: 600;
            color: #1a1a2e;
            font-size: 0.9rem;
        }

        .radio-option:hover label {
            color: #ff6b6b;
        }

        /* Button */
        .button-group {
            display: flex;
            gap: 12px;
            margin-top: 25px;
        }

        button {
            flex: 1;
            padding: 14px;
            font-size: 0.95rem;
            font-weight: 700;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            position: relative;
            overflow: hidden;
        }

        button i {
            font-size: 1.1rem;
            transition: all 0.3s ease;
        }

        .btn-submit {
            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a52 100%);
            color: #fff;
            box-shadow: 0 8px 20px rgba(255, 107, 107, 0.3);
        }

        .btn-submit:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 30px rgba(255, 107, 107, 0.4);
        }

        .btn-submit:active {
            transform: translateY(-1px);
        }

        .btn-submit::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            background: rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }

        .btn-submit:active::before {
            width: 300px;
            height: 300px;
        }

        .btn-reset {
            background: #f5f5f5;
            color: #1a1a2e;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            border: 2px solid #f0f0f0;
        }

        .btn-reset:hover {
            background: #efefef;
            transform: translateY(-2px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.12);
        }

        /* Loading state */
        button:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }

        .spinner-sm {
            width: 14px;
            height: 14px;
            border: 2px solid rgba(255,255,255,0.3);
            border-top-color: #fff;
            border-radius: 50%;
            animation: spin 0.8s linear infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        /* Step indicator */
        .step-indicator {
            display: flex;
            gap: 10px;
            margin-bottom: 25px;
            padding: 15px;
            background: #fff5e6;
            border-radius: 12px;
            justify-content: center;
        }

        .step {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            background: #fff;
            border: 2px solid #ff6b6b;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            color: #ff6b6b;
            font-size: 0.9rem;
            transition: all 0.3s ease;
        }

        .step.active {
            background: #ff6b6b;
            color: #fff;
            transform: scale(1.15);
            box-shadow: 0 4px 12px rgba(255, 107, 107, 0.3);
        }

        .step.completed {
            background: #ff6b6b;
            color: #fff;
        }

        /* Responsive */
        @media (max-width: 1024px) {
            .main-container {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .visual-section {
                order: 2;
            }

            .form-section {
                order: 1;
            }
        }

        @media (max-width: 768px) {
            .form-groups-wrapper {
                grid-template-columns: 1fr;
                gap: 15px;
            }

            .button-group {
                flex-direction: column-reverse;
            }

            .hero-card {
                padding: 30px 20px;
            }

            .hero-title {
                font-size: 1.6rem;
            }
        }
    </style>
</head>

<body>

<div class="main-container">
    <!-- LEFT SIDE - BENEFITS -->
    <div class="visual-section">
        <div class="hero-card">
            <div class="hero-icon">
                <i class="fas fa-hospital-user"></i>
            </div>
            <h2 class="hero-title">Quick Appointment Booking</h2>
            <p class="hero-subtitle">Schedule your consultation with our expert doctors in just a few clicks. Get the care you need, when you need it.</p>
        </div>

        <div class="benefits-container">
            <div class="benefit-card">
                <i class="benefit-icon fas fa-bolt"></i>
                <div class="benefit-text">
                    <h4>Fast & Easy</h4>
                    <p>Book in minutes without hassle</p>
                </div>
            </div>

            <div class="benefit-card">
                <i class="benefit-icon fas fa-lock"></i>
                <div class="benefit-text">
                    <h4>Secure & Safe</h4>
                    <p>Your data is protected always</p>
                </div>
            </div>

            <div class="benefit-card">
                <i class="benefit-icon fas fa-clock"></i>
                <div class="benefit-text">
                    <h4>24/7 Available</h4>
                    <p>Book appointments anytime</p>
                </div>
            </div>

            <div class="benefit-card">
                <i class="benefit-icon fas fa-check-circle"></i>
                <div class="benefit-text">
                    <h4>Instant Confirmation</h4>
                    <p>Get confirmation immediately</p>
                </div>
            </div>
        </div>
    </div>

    <!-- RIGHT SIDE - FORM -->
    <div class="form-section">
        <div class="form-header">
            <div class="form-title">
                <i class="fas fa-clipboard-list"></i> Appointment Details
            </div>
            <p class="form-subtitle">Fill in your information below</p>
        </div>

        <div class="step-indicator">
            <div class="step active">1</div>
            <div class="step">2</div>
            <div class="step">3</div>
        </div>

        <form action="saveAppointment" method="post" id="appointmentForm">

            <div class="form-groups-wrapper">
                <!-- Doctor Selection -->
                <div class="form-group">
                    <label>
                        <i class="fas fa-user-md"></i> Doctor
                    </label>
                    <div class="input-wrapper">
                        <i class="fas fa-stethoscope"></i>
                        <select name="doctorId" required>
                            <option value="">Select Doctor</option>
                            <c:forEach var="doc" items="${doctorList}">
                                <option value="${doc.doctorId}">
                                    Dr. ${doc.fullName} - ${doc.specialization}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                </div>

                <!-- Visit Type -->
                <div class="form-group">
                    <label>
                        <i class="fas fa-file-medical"></i> Visit Type
                    </label>
                    <div class="input-wrapper">
                        <i class="fas fa-list"></i>
                        <select name="visitType" required>
                            <option value="">Select Type</option>
                            <option value="NEW">New Visit</option>
                            <option value="FOLLOWUP">Follow-Up</option>
                        </select>
                    </div>
                </div>

                <!-- Preferred Date -->
                <div class="form-group">
                    <label>
                        <i class="fas fa-calendar-alt"></i> Date
                    </label>
                    <div class="input-wrapper">
                        <i class="fas fa-calendar-days"></i>
                        <input type="date" name="requestDate" required>
                    </div>
                </div>

                <!-- Preferred Time -->
                <div class="form-group">
                    <label>
                        <i class="fas fa-clock"></i> Time
                    </label>
                    <div class="input-wrapper">
                        <i class="fas fa-hourglass-end"></i>
                        <input type="time" name="requestTime" required>
                    </div>
                </div>

                <!-- Reason for Visit -->
                <div class="form-group full">
                    <label>
                        <i class="fas fa-pen-to-square"></i> Reason for Visit
                    </label>
                    <div class="input-wrapper">
                        <i class="fas fa-comment-medical"></i>
                        <textarea name="reasonForVisit" required placeholder="Describe your symptoms or concerns..."></textarea>
                    </div>
                </div>

                <!-- Emergency -->
                <div class="form-group full">
                    <label>
                        <i class="fas fa-exclamation-circle"></i> Is this Urgent?
                    </label>
                    <div class="radio-group">
                        <div class="radio-option">
                            <input type="radio" id="emergency-no" name="emergency" value="false" checked required>
                            <label for="emergency-no">No</label>
                        </div>
                        <div class="radio-option">
                            <input type="radio" id="emergency-yes" name="emergency" value="true" required>
                            <label for="emergency-yes">Yes, Urgent</label>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Buttons -->
            <div class="button-group">
                <button type="reset" class="btn-reset">
                    <i class="fas fa-redo-alt"></i> Clear
                </button>
                <button type="submit" class="btn-submit" id="submitBtn">
                    <i class="fas fa-check-circle"></i> Book Now
                </button>
            </div>

        </form>
    </div>
</div>

<script>
    document.getElementById('appointmentForm').addEventListener('submit', function(e) {
        const submitBtn = document.getElementById('submitBtn');
        submitBtn.disabled = true;
        submitBtn.innerHTML = '<span class="spinner-sm"></span> Booking...';
    });

    // Update step indicator
    const stepIndicators = document.querySelectorAll('.step');
    document.querySelectorAll('input, select, textarea').forEach((field, index) => {
        field.addEventListener('focus', function() {
            const filledCount = Array.from(document.querySelectorAll('input, select, textarea')).filter(f => f.value).length;
            stepIndicators.forEach((step, i) => {
                if (i < Math.ceil(filledCount / 2)) {
                    step.classList.add('completed');
                    if (i === Math.ceil(filledCount / 2) - 1) {
                        step.classList.add('active');
                        step.classList.remove('completed');
                    } else {
                        step.classList.remove('active');
                    }
                } else {
                    step.classList.remove('active', 'completed');
                }
            });
        });
    });
</script>

</body>
</html>