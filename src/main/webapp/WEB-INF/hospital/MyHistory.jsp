<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>My Appointments</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #e0f0ff, #f2f6fc);
            margin: 0;
            padding: 20px;
            color: #2c3e50;
        }

        /* Loader */
        #loader {
            position: fixed;
            width: 100%;
            height: 100%;
            background: rgba(240, 244, 255, 0.9);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }
        .spinner {
            width: 60px;
            height: 60px;
            border: 6px solid #e0e0e0;
            border-top-color: #4b6cb7;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }
        @keyframes spin { to { transform: rotate(360deg); } }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 32px;
            font-weight: 700;
            background: linear-gradient(90deg, #1f4e79, #3b75a8);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .back-btn {
            display: inline-block;
            margin-bottom: 20px;
            padding: 10px 20px;
            font-weight: 600;
            border-radius: 25px;
            text-decoration: none;
            background: linear-gradient(90deg, #1f4e79, #3b75a8);
            color: #fff;
            transition: 0.3s ease;
        }
        .back-btn:hover {
            background: linear-gradient(90deg, #3b75a8, #1f4e79);
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 10px;
        }

        th, td {
            padding: 15px 20px;
            text-align: left;
        }

        th {
            background: linear-gradient(135deg, #4b6cb7, #182848);
            color: #ffffff;
            font-weight: 600;
            font-size: 15px;
            border-radius: 10px 10px 0 0;
        }

        tbody tr {
            background: linear-gradient(90deg, #ffffff, #f9faff);
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        tbody tr:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }

        td { background: transparent; border-bottom: none; }

        .status {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 13px;
            text-align: center;
            color: #fff;
        }
        .PENDING { background: #f39c12; }       /* Orange */
        .COMPLETED { background: #27ae60; }     /* Green */
        .REJECTED, .CANCELLED { background: #e74c3c; } /* Red */

        .btn {
            padding: 8px 16px;
            background: linear-gradient(135deg, #1f4e79, #3b75a8);
            color: #fff;
            border-radius: 8px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: 0.3s;
        }
        .btn:hover {
            background: linear-gradient(135deg, #3b75a8, #1f4e79);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
    </style>
</head>

<body>
<div id="loader">
    <div class="spinner"></div>
</div>

<div id="content" style="display:none;">
    <a class="back-btn" href="Patienthome"><i class="fas fa-arrow-left"></i> Back</a>
    <h2><i class="fas fa-calendar-check"></i> My Appointments</h2>

    <table>
        <thead>
            <tr>
                <th>Doctor Name</th>
                <th>Specialization</th>
                <th>Email</th>
                <th>Appointment Date</th>
                <th>Time</th>
                <th>Status</th>
                <th>Details</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="appt" items="${appointments}">
                <tr>
                    <td>${appt.doctor.fullName}</td>
                    <td>${appt.doctor.specialization}</td>
                    <td>${appt.doctor.loginUser.email}</td>
                    <td>${appt.requestDate}</td>
                    <td>${appt.requestTime}</td>
                    <td><span class="status ${appt.status}">${appt.status}</span></td>
                    <td>
                        <a class="btn" href="/viewallmyDetails?appointmentId=${appt.appointmentId}">View</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<script>
    window.addEventListener('load', function() {
        document.getElementById('loader').style.display = 'none';
        document.getElementById('content').style.display = 'block';
    });
</script>
</body>
</html>
