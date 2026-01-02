<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Appointment Details</title>

    <!-- FontAwesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary: #2563eb;
            --secondary: #1e40af;
            --accent: #22c55e;
            --danger: #ef4444;
            --bg: #f1f5f9;
            --card-bg: rgba(255,255,255,0.85);
            --text-dark: #0f172a;
            --text-muted: #64748b;
            --radius: 16px;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Inter', sans-serif;
        }

        body {
            background: linear-gradient(135deg, #e0e7ff, #f8fafc);
            min-height: 100vh;
            padding: 25px;
            color: var(--text-dark);
        }

        h2 {
            text-align: center;
            font-size: 30px;
            font-weight: 700;
            color: var(--secondary);
            margin-bottom: 30px;
        }

        /* Layout */
        .wrapper {
            max-width: 1100px;
            margin: auto;
            display: grid;
            gap: 25px;
        }

        /* Card */
        .card {
            background: var(--card-bg);
            backdrop-filter: blur(14px);
            border-radius: var(--radius);
            box-shadow: 0 25px 50px rgba(0,0,0,0.08);
            overflow: hidden;
            animation: fadeInUp 0.6s ease;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(25px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .card-header {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            padding: 16px 22px;
            font-size: 16px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .card-body {
            padding: 22px;
        }

        /* Table */
        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            width: 35%;
            color: var(--text-muted);
            font-weight: 500;
            padding: 12px 10px;
            text-align: left;
        }

        td {
            padding: 12px 10px;
            font-weight: 600;
            color: var(--text-dark);
        }

        tr:not(:last-child) {
            border-bottom: 1px solid #e5e7eb;
        }

        /* Status badge */
        .status {
            padding: 6px 14px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .Pending {
            background: #fef3c7;
            color: #92400e;
        }

        .Completed {
            background: #dcfce7;
            color: #166534;
        }

        .Cancelled {
            background: #fee2e2;
            color: #991b1b;
        }

        /* Lists */
        .list {
            display: grid;
            gap: 14px;
        }

        .list-item {
            background: #f8fafc;
            border-radius: 12px;
            padding: 14px 16px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: 0.25s;
        }

        .list-item:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.08);
        }

        .price {
            font-weight: 700;
            color: var(--primary);
        }

        /* Responsive */
        @media (max-width: 768px) {
            body {
                padding: 15px;
            }

            h2 {
                font-size: 24px;
            }

            th {
                width: 45%;
            }
        }
    </style>
</head>

<body>

<h2><i class="fa fa-calendar-check"></i> My Appointment Details</h2>

<div class="wrapper">

    <!-- Doctor Information -->
    <div class="card">
        <div class="card-header">
            <i class="fa fa-user-md"></i> Doctor Information
        </div>
        <div class="card-body">
            <table>
                <tr>
                    <th>Doctor Name</th>
                    <td>${appointment.doctor.fullName}</td>
                </tr>
                <tr>
                    <th>Specialization</th>
                    <td>${appointment.doctor.specialization}</td>
                </tr>
                <tr>
                    <th>Email</th>
                    <td>${appointment.doctor.loginUser.email}</td>
                </tr>
            </table>
        </div>
    </div>

    <!-- Appointment Info -->
    <div class="card">
        <div class="card-header">
            <i class="fa fa-notes-medical"></i> Appointment Information
        </div>
        <div class="card-body">
            <table>
                <tr>
                    <th>Date</th>
                    <td>${appointment.requestDate}</td>
                </tr>
                <tr>
                    <th>Time</th>
                    <td>${appointment.requestTime}</td>
                </tr>
                <tr>
                    <th>Status</th>
                    <td>
                        <span class="status ${appointment.status}">
                            <i class="fa fa-info-circle"></i>
                            ${appointment.status}
                        </span>
                    </td>
                </tr>
                <tr>
                    <th>Reason</th>
                    <td>${appointment.reasonForVisit}</td>
                </tr>
            </table>
        </div>
    </div>

    <!-- Tests -->
    <c:if test="${not empty tests}">
        <div class="card">
            <div class="card-header">
                <i class="fa fa-vials"></i> Selected Tests
            </div>
            <div class="card-body list">
                <c:forEach var="test" items="${tests}">
                    <c:if test="${appointment.selectedTestIds != null &&
                                 appointment.selectedTestIds.contains(test.testId.toString())}">
                        <div class="list-item">
                            <span>${test.name}</span>
                            <span class="price">₹${test.cost}</span>
                        </div>
                    </c:if>
                </c:forEach>
            </div>
        </div>
    </c:if>

    <!-- Medicines -->
    <c:if test="${not empty medicineQuantities}">
        <div class="card">
            <div class="card-header">
                <i class="fa fa-pills"></i> Prescribed Medicines
            </div>
            <div class="card-body list">
                <c:forEach var="mq" items="${medicineQuantities}">
                    <c:forEach var="med" items="${medicines}">
                        <c:if test="${mq.id == med.medicineId}">
                            <div class="list-item">
                                <span>${med.name}</span>
                                <span class="price">Qty: ${mq.qty}</span>
                            </div>
                        </c:if>
                    </c:forEach>
                </c:forEach>
            </div>
        </div>
    </c:if>

</div>

</body>
</html>
