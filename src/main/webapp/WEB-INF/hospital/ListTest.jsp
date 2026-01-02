<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Tests | Lab Portal</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Optional FontAwesome for icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <!-- DataTables CSS -->
    <link href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f0f4f8;
            margin: 0;
            padding: 0;
        }

        .container {
            margin-top: 50px;
        }

        h2 {
            text-align: center;
            margin-bottom: 40px;
            font-weight: 700;
            color: #0d47a1;
        }

        /* -------- Table Styles -------- */
        table.dataTable {
            border-collapse: separate !important;
            border-spacing: 0 15px;
            width: 100% !important;
        }

        table.dataTable thead {
            background: linear-gradient(90deg, #2196f3, #21cbf3);
            color: #fff;
            font-weight: 600;
            border-radius: 12px;
        }

        table.dataTable tbody tr {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
        }

        table.dataTable tbody tr:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            background-color: #e3f2fd;
        }

        table.dataTable td, table.dataTable th {
            text-align: center;
            vertical-align: middle;
            padding: 12px 15px;
        }

        .badge-status {
            padding: 6px 16px;
            font-size: 0.85rem;
            border-radius: 20px;
            font-weight: 600;
        }

        .bg-active { background-color: #28a745; color: #fff; }
        .bg-inactive { background-color: #dc3545; color: #fff; }

        .btn-edit { background: #ff9800; color: #fff; border-radius: 12px; }
        .btn-delete { background: #e53935; color: #fff; border-radius: 12px; }
        .btn-edit:hover, .btn-delete:hover { transform: scale(1.1); opacity: 0.9; }

        /* -------- Card/Grid Styles -------- */
        .card-test {
            background: #fff;
            border-radius: 20px;
            padding: 20px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }

        .card-test:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 35px rgba(0,0,0,0.1);
        }

        .card-title {
            font-weight: 600;
            color: #0d47a1;
            margin-bottom: 10px;
        }

        .card-text { margin-bottom: 5px; }

        /* Responsive Tabs */
        .category-tabs .nav-link.active { background: #2196f3; color: #fff !important; border-radius: 12px; }
        .category-tabs .nav-link { border-radius: 12px; margin-right: 10px; }

        /* Mobile adjustments */
        @media (max-width: 768px) {
            table.dataTable { display: none; } /* Hide table on small screens */
            .card-test { padding: 15px; }
        }

        @media (min-width: 769px) {
            .card-view { display: none; } /* Hide cards on large screens */
        }
    </style>
</head>
<body>
<div class="container">

    <h2>All Available Tests</h2>

    <!-- Filter Tabs -->
    <ul class="nav nav-tabs category-tabs mb-4" id="categoryTab" role="tablist">
        <li class="nav-item" role="presentation">
            <button class="nav-link active" data-bs-toggle="tab" data-bs-target="#all" type="button">All</button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" data-bs-toggle="tab" data-bs-target="#blood" type="button">Blood</button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" data-bs-toggle="tab" data-bs-target="#urine" type="button">Urine</button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" data-bs-toggle="tab" data-bs-target="#imaging" type="button">Imaging</button>
        </li>
    </ul>

    <!-- -------- Desktop Table View -------- -->
    <table id="testTable" class="table table-hover align-middle">
        <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Category</th>
            <th>Type</th>
            <th>Sample</th>
            <th>Cost</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="test" items="${tests}">
            <tr>
                <td>${test.testId}</td>
                <td>${test.name}</td>
                <td>${test.category}</td>
                <td>${test.type}</td>
                <td>${test.sample}</td>
                <td>${test.cost}</td>
                <td>
                    <span class="badge-status ${test.status == 'Active' ? 'bg-active' : 'bg-inactive'}">
                        ${test.status}
                    </span>
                </td>
                <td>
                    <a href="editTest?id=${test.testId}" class="btn btn-sm btn-edit">Edit</a>
                    <a href="deleteTest?id=${test.testId}" class="btn btn-sm btn-delete"
                       onclick="return confirm('Are you sure you want to delete this test?')">Delete</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <!-- -------- Mobile Card View -------- -->
    <div class="tab-content card-view">
        <c:forEach var="test" items="${tests}">
            <div class="card-test mb-3">
                <div class="card-title">${test.name}</div>
                <div class="card-text"><strong>Category:</strong> ${test.category}</div>
                <div class="card-text"><strong>Type:</strong> ${test.type}</div>
                <div class="card-text"><strong>Sample:</strong> ${test.sample}</div>
                <div class="card-text"><strong>Cost:</strong> $${test.cost}</div>
                <div class="card-text">
                    <span class="badge-status ${test.status == 'Active' ? 'bg-active' : 'bg-inactive'}">${test.status}</span>
                </div>
                <div class="mt-2">
                    <a href="editTest?id=${test.testId}" class="btn btn-sm btn-edit">Edit</a>
                    <a href="deleteTest?id=${test.testId}" class="btn btn-sm btn-delete"
                       onclick="return confirm('Are you sure you want to delete this test?')">Delete</a>
                </div>
            </div>
        </c:forEach>
    </div>

</div>

<!-- JS -->
<script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>

<script>
    $(document).ready(function () {
        $('#testTable').DataTable({
            pageLength: 10,
            lengthMenu: [5, 10, 25, 50],
            order: [[0, "asc"]],
            responsive: true
        });
    });
</script>
</body>
</html>
