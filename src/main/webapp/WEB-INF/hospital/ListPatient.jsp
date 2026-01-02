<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Patient List</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: #f4f6f9;
            font-family: 'Inter', 'Segoe UI', sans-serif;
            color: #333;
        }

        h2 {
            font-weight: 700;
            margin-bottom: 30px;
            color: #0d6efd;
            text-align: center;
        }

        .card-container {
            background-color: #fff;
            border-radius: 20px;
            padding: 25px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        }

        table {
            border-radius: 15px;
            overflow: hidden;
            font-size: 0.95rem;
        }

        thead {
            background: linear-gradient(90deg, #0d6efd, #0a58ca);
            color: #fff;
            text-transform: uppercase;
            letter-spacing: 0.03em;
            font-size: 0.85rem;
        }

        tbody tr {
            transition: all 0.25s ease;
            cursor: pointer;
        }

        tbody tr:hover {
            background-color: #e6f0ff;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }

        .btn-icon {
            padding: 0.35rem 0.7rem;
            font-size: 0.9rem;
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .btn-view {
            background-color: #28a745;
            color: #fff;
            border: none;
        }

        .btn-view:hover {
            background-color: #218838;
            transform: scale(1.08);
        }

        @media (max-width: 768px) {
            table {
                font-size: 0.85rem;
            }
            .btn-icon {
                font-size: 0.75rem;
                padding: 0.3rem 0.55rem;
            }
        }
    </style>
</head>
<body>

<div class="container mt-5">
    <div class="card-container">
        <h2>Patient Details</h2>
        
        <div class="table-responsive">
            <table class="table table-borderless align-middle">
                <thead>
                    <tr>
                        <th>Full Name</th>
                        <th>Email</th>
                        <th>Role</th>
                        <th>Phone</th>
                        <th>Blood Group</th>
                        <th class="text-center">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="patient" items="${users}">
                        <tr>
                            <td>${patient.fullName}</td>
                            <td>${patient.loginUser.email}</td>
                            <td>${patient.loginUser.role}</td>
                            <td>${patient.phone}</td>
                            <td>${patient.bloodGroup}</td>
                            <td class="text-center">
                                <a href="viewPatient?patientId=${patient.patientId}" 
                                   class="btn btn-icon btn-view" 
                                   data-bs-toggle="tooltip" 
                                   data-bs-placement="top" 
                                   title="View Full Details">
                                    <i class="bi bi-eye"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Bootstrap JS & Tooltip Activation -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Enable all tooltips
    const tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))
    tooltipTriggerList.forEach(function (tooltipTriggerEl) {
        new bootstrap.Tooltip(tooltipTriggerEl)
    })
</script>

</body>
</html>
