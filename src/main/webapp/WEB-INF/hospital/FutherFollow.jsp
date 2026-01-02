<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Schedule Follow-Up Appointment</title>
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
            padding: 40px 20px;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
        }

        /* Header */
        .page-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .page-header h1 {
            font-size: 2.8rem;
            font-weight: 800;
            color: #fff;
            text-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .page-header p {
            color: rgba(255, 255, 255, 0.95);
            font-size: 1.1rem;
            font-weight: 500;
        }

        /* Error Alert */
        .error-alert {
            background: rgba(239, 68, 68, 0.95);
            backdrop-filter: blur(20px);
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: 20px;
            padding: 20px 25px;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 15px;
            color: white;
            font-weight: 600;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
        }

        /* Main Layout - Side by Side */
        .main-layout {
            display: grid;
            grid-template-columns: 350px 1fr;
            gap: 30px;
            align-items: start;
        }

        /* Left Sidebar - Info Cards */
        .sidebar {
            display: flex;
            flex-direction: column;
            gap: 20px;
            position: sticky;
            top: 20px;
        }

        .info-card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(30px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 25px;
            padding: 25px;
            box-shadow: 0 15px 50px rgba(0, 0, 0, 0.25);
            transition: all 0.3s ease;
        }

        .info-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.35);
        }

        .card-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid rgba(255, 255, 255, 0.2);
        }

        .card-icon {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: linear-gradient(135deg, #ffd89b 0%, #19547b 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: white;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
        }

        .card-title {
            font-size: 1.1rem;
            font-weight: 700;
            color: #fff;
        }

        .info-list {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .info-item {
            display: flex;
            align-items: center;
            gap: 10px;
            color: rgba(255, 255, 255, 0.95);
            font-size: 0.9rem;
        }

        .info-item i {
            width: 20px;
            text-align: center;
            color: #ffd89b;
        }

        /* Wizard Form Container */
        .wizard-container {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(30px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 25px;
            padding: 40px;
            box-shadow: 0 15px 50px rgba(0, 0, 0, 0.25);
        }

        /* Progress Steps */
        .progress-steps {
            display: flex;
            justify-content: space-between;
            margin-bottom: 50px;
            position: relative;
        }

        .progress-steps::before {
            content: '';
            position: absolute;
            top: 25px;
            left: 0;
            right: 0;
            height: 3px;
            background: rgba(255, 255, 255, 0.2);
            z-index: 0;
        }

        .progress-line {
            position: absolute;
            top: 25px;
            left: 0;
            height: 3px;
            background: linear-gradient(90deg, #43e97b 0%, #38f9d7 100%);
            transition: width 0.5s ease;
            z-index: 1;
        }

        .step {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 10px;
            position: relative;
            z-index: 2;
            flex: 1;
        }

        .step-circle {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.2);
            border: 3px solid rgba(255, 255, 255, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.3rem;
            color: rgba(255, 255, 255, 0.6);
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .step.active .step-circle {
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
            border-color: #43e97b;
            color: #1a1a1a;
            transform: scale(1.1);
            box-shadow: 0 8px 25px rgba(67, 233, 123, 0.4);
        }

        .step.completed .step-circle {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-color: #667eea;
            color: white;
        }

        .step-label {
            font-size: 0.85rem;
            font-weight: 700;
            color: rgba(255, 255, 255, 0.7);
            text-align: center;
        }

        .step.active .step-label {
            color: #fff;
        }

        /* Form Steps Content */
        .form-step {
            display: none;
        }

        .form-step.active {
            display: block;
            animation: fadeInSlide 0.5s ease;
        }

        @keyframes fadeInSlide {
            from {
                opacity: 0;
                transform: translateX(30px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .step-header {
            margin-bottom: 30px;
        }

        .step-header h2 {
            font-size: 1.8rem;
            font-weight: 700;
            color: #fff;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .step-header h2 i {
            color: #ffd89b;
        }

        .step-header p {
            color: rgba(255, 255, 255, 0.8);
            font-size: 1rem;
        }

        /* Form Groups */
        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 700;
            color: #fff;
            font-size: 1rem;
            margin-bottom: 12px;
        }

        .form-label i {
            color: #ffd89b;
        }

        .form-label .required {
            color: #ff6b6b;
            margin-left: 3px;
        }

        .input-wrapper {
            position: relative;
        }

        .form-control {
            width: 100%;
            padding: 16px 20px;
            padding-left: 50px;
            border: 2px solid rgba(255, 255, 255, 0.2);
            border-radius: 15px;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            color: #fff;
            font-size: 1rem;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .form-control::placeholder {
            color: rgba(255, 255, 255, 0.5);
        }

        .form-control:focus {
            outline: none;
            border-color: #ffd89b;
            background: rgba(255, 255, 255, 0.15);
            box-shadow: 0 0 20px rgba(255, 217, 155, 0.3);
        }

        .input-icon {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #ffd89b;
            font-size: 1.1rem;
        }

        textarea.form-control {
            min-height: 150px;
            resize: vertical;
            padding-top: 16px;
        }

        select.form-control {
            cursor: pointer;
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%23ffd89b' d='M6 9L1 4h10z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 20px center;
            padding-right: 45px;
        }

        select.form-control option {
            background: #764ba2;
            color: white;
        }

        /* Date Time Grid */
        .datetime-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        /* Status Cards */
        .status-options {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 15px;
        }

        .status-card {
            position: relative;
            cursor: pointer;
        }

        .status-card input[type="radio"] {
            position: absolute;
            opacity: 0;
        }

        .status-label {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 10px;
            padding: 20px;
            background: rgba(255, 255, 255, 0.1);
            border: 2px solid rgba(255, 255, 255, 0.2);
            border-radius: 15px;
            transition: all 0.3s ease;
        }

        .status-card input[type="radio"]:checked + .status-label {
            background: rgba(255, 255, 255, 0.2);
            border-color: #43e97b;
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(67, 233, 123, 0.3);
        }

        .status-label:hover {
            background: rgba(255, 255, 255, 0.15);
        }

        .status-icon {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: white;
        }

        .status-scheduled .status-icon {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        }

        .status-completed .status-icon {
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
        }

        .status-cancelled .status-icon {
            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a6f 100%);
        }

        .status-text {
            font-weight: 700;
            color: #fff;
            font-size: 0.95rem;
        }

        /* Navigation Buttons */
        .step-navigation {
            display: flex;
            justify-content: space-between;
            margin-top: 40px;
            gap: 15px;
        }

        .btn {
            padding: 16px 35px;
            border: none;
            border-radius: 15px;
            font-size: 1.05rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
        }

        .btn-prev {
            background: rgba(255, 255, 255, 0.15);
            color: #fff;
            border: 2px solid rgba(255, 255, 255, 0.3);
        }

        .btn-prev:hover:not(:disabled) {
            background: rgba(255, 255, 255, 0.25);
            transform: translateY(-2px);
        }

        .btn-prev:disabled {
            opacity: 0.4;
            cursor: not-allowed;
        }

        .btn-next, .btn-submit {
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
            color: #1a1a1a;
            margin-left: auto;
        }

        .btn-next:hover, .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 35px rgba(67, 233, 123, 0.4);
        }

        .btn-submit:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }

        .spinner {
            display: none;
            width: 18px;
            height: 18px;
            border: 3px solid rgba(26, 26, 26, 0.3);
            border-top: 3px solid #1a1a1a;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        .btn-submit:disabled .spinner {
            display: inline-block;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        /* Summary Display */
        .summary-section {
            background: rgba(255, 255, 255, 0.08);
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 20px;
        }

        .summary-item {
            display: flex;
            justify-content: space-between;
            padding: 15px 0;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .summary-item:last-child {
            border-bottom: none;
        }

        .summary-label {
            color: rgba(255, 255, 255, 0.7);
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .summary-value {
            color: #fff;
            font-weight: 700;
            text-align: right;
        }

        /* Responsive */
        @media (max-width: 1024px) {
            .main-layout {
                grid-template-columns: 1fr;
            }

            .sidebar {
                position: static;
                display: grid;
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            body {
                padding: 20px 15px;
            }

            .page-header h1 {
                font-size: 2rem;
                flex-direction: column;
            }

            .sidebar {
                grid-template-columns: 1fr;
            }

            .wizard-container {
                padding: 25px;
            }

            .progress-steps {
                margin-bottom: 40px;
            }

            .step-circle {
                width: 40px;
                height: 40px;
                font-size: 1rem;
            }

            .step-label {
                font-size: 0.75rem;
            }

            .datetime-grid {
                grid-template-columns: 1fr;
            }

            .status-options {
                grid-template-columns: 1fr;
            }

            .step-navigation {
                flex-direction: column;
            }

            .btn-next, .btn-submit {
                margin-left: 0;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Page Header -->
        <div class="page-header">
            <h1>
                <i class="fas fa-calendar-plus"></i>
                Schedule Follow-Up Appointment
            </h1>
            <p>Complete the steps below to create a new follow-up consultation</p>
        </div>

        <!-- Error Alert -->
        <c:if test="${not empty error}">
            <div class="error-alert">
                <i class="fas fa-exclamation-triangle"></i>
                <span>${error}</span>
            </div>
        </c:if>

        <!-- Main Layout -->
        <div class="main-layout">
            <!-- Left Sidebar -->
            <div class="sidebar">
                <!-- Patient Info -->
                <div class="info-card">
                    <div class="card-header">
                        <div class="card-icon">
                            <i class="fas fa-user"></i>
                        </div>
                        <h3 class="card-title">Patient</h3>
                    </div>
                    <div class="info-list">
                        <div class="info-item">
                            <i class="fas fa-user-circle"></i>
                            <span>${previousFollowup.patient.fullName}</span>
                        </div>
                        <div class="info-item">
                            <i class="fas fa-envelope"></i>
                            <span>${previousFollowup.patient.email}</span>
                        </div>
                        <div class="info-item">
                            <i class="fas fa-phone"></i>
                            <span>${previousFollowup.patient.phone}</span>
                        </div>
                        <div class="info-item">
                            <i class="fas fa-birthday-cake"></i>
                            <span>${previousFollowup.patient.age} years, ${previousFollowup.patient.gender}</span>
                        </div>
                    </div>
                </div>

                <!-- Doctor Info -->
                <div class="info-card">
                    <div class="card-header">
                        <div class="card-icon">
                            <i class="fas fa-user-md"></i>
                        </div>
                        <h3 class="card-title">Doctor</h3>
                    </div>
                    <div class="info-list">
                        <div class="info-item">
                            <i class="fas fa-stethoscope"></i>
                            <span>Dr. ${previousFollowup.doctor.fullName}</span>
                        </div>
                        <div class="info-item">
                            <i class="fas fa-hospital"></i>
                            <span>${previousFollowup.doctor.specialization}</span>
                        </div>
                        <div class="info-item">
                            <i class="fas fa-award"></i>
                            <span>${previousFollowup.doctor.experience} years exp.</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Wizard Form -->
            <div class="wizard-container">
                <!-- Progress Steps -->
                <div class="progress-steps">
                    <div class="progress-line" id="progressLine" style="width: 0%;"></div>
                    <div class="step active" data-step="1">
                        <div class="step-circle">
                            <i class="fas fa-calendar"></i>
                        </div>
                        <span class="step-label">Date & Time</span>
                    </div>
                    <div class="step" data-step="2">
                        <div class="step-circle">
                            <i class="fas fa-comment-medical"></i>
                        </div>
                        <span class="step-label">Details</span>
                    </div>
                    <div class="step" data-step="3">
                        <div class="step-circle">
                            <i class="fas fa-flag"></i>
                        </div>
                        <span class="step-label">Status</span>
                    </div>
                    <div class="step" data-step="4">
                        <div class="step-circle">
                            <i class="fas fa-check"></i>
                        </div>
                        <span class="step-label">Review</span>
                    </div>
                </div>

                <!-- Form -->
                <form action="nextsaveFollowUp" method="post" id="wizardForm">
                    <!-- Hidden Fields -->
                    <input type="hidden" name="previousFollowupId" value="${previousFollowup.id}" />
                    <input type="hidden" name="patientId" value="${previousFollowup.patient.patientId}" />
                    <input type="hidden" name="doctorId" value="${previousFollowup.doctor.doctorId}" />
                    <input type="hidden" name="appointmentId" value="${previousFollowup.appointment.appointmentId}" />

                    <!-- Step 1: Date & Time -->
                    <div class="form-step active" data-step="1">
                        <div class="step-header">
                            <h2>
                                <i class="fas fa-calendar-alt"></i>
                                Select Date & Time
                            </h2>
                            <p>Choose when the follow-up appointment should be scheduled</p>
                        </div>

                        <div class="datetime-grid">
                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-calendar-day"></i>
                                    Appointment Date
                                    <span class="required">*</span>
                                </label>
                                <div class="input-wrapper">
                                    <i class="fas fa-calendar input-icon"></i>
                                    <input type="date" 
                                           name="followupDate" 
                                           id="followupDate"
                                           class="form-control" 
                                           required />
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-clock"></i>
                                    Appointment Time
                                    <span class="required">*</span>
                                </label>
                                <div class="input-wrapper">
                                    <i class="far fa-clock input-icon"></i>
                                    <input type="time" 
                                           name="followupTime" 
                                           id="followupTime"
                                           class="form-control" 
                                           required />
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Step 2: Details -->
                    <div class="form-step" data-step="2">
                        <div class="step-header">
                            <h2>
                                <i class="fas fa-file-medical"></i>
                                Appointment Details
                            </h2>
                            <p>Provide the reason and any additional notes</p>
                        </div>

                        <div class="form-group">
                            <label class="form-label">
                                <i class="fas fa-notes-medical"></i>
                                Reason for Follow-Up
                                <span class="required">*</span>
                            </label>
                            <div class="input-wrapper">
                                <i class="fas fa-comment-medical input-icon"></i>
                                <input type="text" 
                                       name="reason" 
                                       id="reason"
                                       class="form-control" 
                                       placeholder="e.g., Medication review, Progress check, Test results discussion" 
                                       required />
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">
                                <i class="fas fa-file-alt"></i>
                                Additional Notes
                            </label>
                            <div class="input-wrapper">
                                <textarea name="notes" 
                                          id="notes"
                                          class="form-control" 
                                          placeholder="Enter any additional information, special instructions, or observations..."
                                          style="padding-left: 20px;"></textarea>
                            </div>
                        </div>
                    </div>

                    <!-- Step 3: Status -->
                    <div class="form-step" data-step="3">
                        <div class="step-header">
                            <h2>
                                <i class="fas fa-clipboard-check"></i>
                                Set Appointment Status
                            </h2>
                            <p>Choose the current status of this follow-up</p>
                        </div>

                        <div class="status-options">
                            <div class="status-card status-scheduled">
                                <input type="radio" name="status" id="scheduled" value="Scheduled" checked>
                                <label for="scheduled" class="status-label">
                                    <div class="status-icon">
                                        <i class="fas fa-calendar-check"></i>
                                    </div>
                                    <span class="status-text">Scheduled</span>
                                </label>
                            </div>

                            <div class="status-card status-completed">
                                <input type="radio" name="status" id="completed" value="Completed">
                                <label for="completed" class="status-label">
                                    <div class="status-icon">
                                        <i class="fas fa-check-circle"></i>
                                    </div>
                                    <span class="status-text">Completed</span>
                                </label>
                            </div>

                            <div class="status-card status-cancelled">
                                <input type="radio" name="status" id="cancelled" value="Cancelled">
                                <label for="cancelled" class="status-label">
                                    <div class="status-icon">
                                        <i class="fas fa-times-circle"></i>
                                    </div>
                                    <span class="status-text">Cancelled</span>
                                </label>
                            </div>
                        </div>
                    </div>

                    <!-- Step 4: Review -->
                    <div class="form-step" data-step="4">
                        <div class="step-header">
                            <h2>
                                <i class="fas fa-eye"></i>
                                Review & Confirm
                            </h2>
                            <p>Please review all details before submitting</p>
                        </div>

                        <div class="summary-section">
                            <div class="summary-item">
                                <span class="summary-label">
                                    <i class="fas fa-calendar"></i>
                                    Appointment Date
                                </span>
                                <span class="summary-value" id="summaryDate">-</span>
                            </div>
                            <div class="summary-item">
                                <span class="summary-label">
                                    <i class="fas fa-clock"></i>
                                    Appointment Time
                                </span>
                                <span class="summary-value" id="summaryTime">-</span>
                            </div>
                            <div class="summary-item">
                                <span class="summary-label">
                                    <i class="fas fa-comment-medical"></i>
                                    Reason
                                </span>
                                <span class="summary-value" id="summaryReason">-</span>
                            </div>
                            <div class="summary-item">
                                <span class="summary-label">
                                    <i class="fas fa-flag"></i>
                                    Status
                                </span>
                                <span class="summary-value" id="summaryStatus">-</span>
                            </div>
                            <div class="summary-item">
                                <span class="summary-label">
                                    <i class="fas fa-file-alt"></i>
                                    Notes
                                </span>
                                <span class="summary-value" id="summaryNotes">-</span>
                            </div>
                        </div>
                    </div>

                    <!-- Navigation -->
                    <div class="step-navigation">
                        <button type="button" class="btn btn-prev" id="prevBtn" disabled>
                            <i class="fas fa-arrow-left"></i>
                            Previous
                        </button>
                                                <button type="button" class="btn btn-next" id="nextBtn">
                            Next
                            <i class="fas fa-arrow-right"></i>
                        </button>
                        <button type="submit" class="btn btn-submit" id="submitBtn" disabled>
                            <span class="spinner"></span>
                            Submit
                            <i class="fas fa-check"></i>
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        const form = document.getElementById('wizardForm');
        const steps = document.querySelectorAll('.form-step');
        const stepCircles = document.querySelectorAll('.step');
        const progressLine = document.getElementById('progressLine');
        const prevBtn = document.getElementById('prevBtn');
        const nextBtn = document.getElementById('nextBtn');
        const submitBtn = document.getElementById('submitBtn');

        let currentStep = 0;

        function showStep(step) {
            steps.forEach((s, i) => s.classList.toggle('active', i === step));
            stepCircles.forEach((circle, i) => {
                circle.classList.remove('active', 'completed');
                if(i < step) circle.classList.add('completed');
                if(i === step) circle.classList.add('active');
            });
            const progressPercent = (step) / (steps.length - 1) * 100;
            progressLine.style.width = progressPercent + '%';
            prevBtn.disabled = step === 0;
            nextBtn.style.display = step === steps.length - 1 ? 'none' : 'inline-flex';
            submitBtn.disabled = step !== steps.length - 1;
            submitBtn.style.display = step === steps.length - 1 ? 'inline-flex' : 'none';
            updateSummary();
        }

        function nextStep() {
            if(currentStep < steps.length - 1) {
                currentStep++;
                showStep(currentStep);
            }
        }

        function prevStep() {
            if(currentStep > 0) {
                currentStep--;
                showStep(currentStep);
            }
        }

        function updateSummary() {
            document.getElementById('summaryDate').textContent = document.getElementById('followupDate').value || '-';
            document.getElementById('summaryTime').textContent = document.getElementById('followupTime').value || '-';
            document.getElementById('summaryReason').textContent = document.getElementById('reason').value || '-';
            const status = form.querySelector('input[name="status"]:checked');
            document.getElementById('summaryStatus').textContent = status ? status.value : '-';
            document.getElementById('summaryNotes').textContent = document.getElementById('notes').value || '-';
        }

        nextBtn.addEventListener('click', nextStep);
        prevBtn.addEventListener('click', prevStep);

        // Update summary live
        form.querySelectorAll('input, textarea').forEach(el => {
            el.addEventListener('input', updateSummary);
        });
        form.querySelectorAll('input[name="status"]').forEach(el => {
            el.addEventListener('change', updateSummary);
        });

        // Submit form with spinner
        form.addEventListener('submit', function(e) {
            submitBtn.disabled = true;
            submitBtn.querySelector('.spinner').style.display = 'inline-block';
        });

        // Initialize first step
        showStep(currentStep);
    </script>
</body>
</html>
                        