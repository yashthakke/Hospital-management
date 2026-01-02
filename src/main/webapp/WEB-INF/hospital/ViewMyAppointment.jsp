<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>My Appointments</title>

    <style>
        /* Global Styles */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 0;
            color: #2c3e50;
        }

        h2 {
            text-align: center;
            margin-top: 40px;
            font-size: 32px;
            color: #1f4e79;
            font-weight: 600;
        }

        .back-btn {
            display: inline-block;
            margin: 20px;
            padding: 10px 20px;
            font-weight: 600;
            border-radius: 25px;
            text-decoration: none;
            background: linear-gradient(90deg, #1f4e79, #3b75a8);
            color: #fff;
            transition: 0.3s ease;
        }

        .back-btn:hover {
            background: linear-gradient(90deg, #163a5f, #2b5c84);
        }

        /* Table container */
        .table-container {
            width: 95%;
            max-width: 1100px;
            margin: 30px auto 60px auto;
            overflow-x: auto;
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 12px 30px rgba(0,0,0,0.1);
            padding: 20px;
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }

        th, td {
            padding: 15px 20px;
            text-align: left;
        }

        th {
            background-color: #1f4e79;
            color: #fff;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-top-left-radius: 15px;
            border-top-right-radius: 15px;
        }

        tr:nth-child(even) {
            background-color: #f8faff;
        }

        tr:hover {
            background-color: #e0f0ff;
            transition: background-color 0.3s ease;
        }

        /* Status badges */
        .status {
            padding: 6px 12px;
            border-radius: 20px;
            color: #fff;
            font-weight: 600;
            font-size: 13px;
            text-align: center;
            display: inline-block;
        }

        .PENDING {
            background-color: #f39c12; /* Orange */
        }

        .APPROVED {
            background-color: #27ae60; /* Green */
        }

        .CANCELLED {
            background-color: #c0392b; /* Red */
        }

        .no-data {
            text-align: center;
            margin-top: 50px;
            color: #777;
            font-size: 20px;
            font-style: italic;
        }

        /* Responsive */
        @media screen and (max-width: 768px) {
            th, td {
                padding: 12px 10px;
                font-size: 14px;
            }

            h2 {
                font-size: 28px;
            }

            .back-btn {
                padding: 8px 16px;
            }
        }

        @media screen and (max-width: 480px) {
            table {
                min-width: unset;
            }

            th, td {
                padding: 10px 8px;
                font-size: 13px;
            }

            h2 {
                font-size: 24px;
            }
        }
    </style>
</head>

<body>

<a class="back-btn" href="patientDashboard">← Back</a>

<h2>My Appointments</h2>

<c:if test="${empty Appoint}">
    <p class="no-data">You have not booked any appointments yet.</p>
</c:if>

<c:if test="${not empty Appoint}">
    <div class="table-container">
        <table>
            <tr>
                <th>Doctor</th>
                <th>Specialization</th>
                <th>Date & Time</th>
                <th>Status</th>
                <th>Reason</th>
            </tr>

            <c:forEach var="app" items="${Appoint}">
                <tr>
                    <td>Dr. ${app.doctor.fullName}</td>
                    <td>${app.doctor.specialization}</td>
                    <td>${app.appointmentDateTime}</td>
                    <td><span class="status ${app.status}">${app.status}</span></td>
                    <td>${app.reason}</td>
                </tr>
            </c:forEach>
        </table>
    </div>
</c:if>

</body>
</html>