<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <title>Request Medicine Restock</title>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #e3f2fd, #dbeafe);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px;
        }

        .container {
            width: 100%;
            max-width: 720px;
            background: rgba(255, 255, 255, 0.88);
            backdrop-filter: blur(12px);
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 25px 60px rgba(0,0,0,0.12);
            animation: fadeIn 0.5s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h2 {
            text-align: center;
            font-size: 2.3rem;
            font-weight: 700;
            color: #1e3a8a;
            margin-bottom: 30px;
        }

        .info-text, .error-text {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 16px 20px;
            border-radius: 16px;
            margin-bottom: 25px;
            font-size: 0.95rem;
        }

        .info-text {
            background: linear-gradient(135deg, #e0f2fe, #dbeafe);
            color: #1e40af;
            border-left: 6px solid #2563eb;
        }

        .error-text {
            background: #fee2e2;
            color: #b91c1c;
            border-left: 6px solid #dc2626;
            font-weight: 600;
        }

        .current-info {
            background: #f8fafc;
            padding: 22px 25px;
            border-radius: 18px;
            margin-bottom: 30px;
            border: 1px solid #e5e7eb;
        }

        .current-info p {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 12px;
            font-size: 0.95rem;
            font-weight: 500;
        }

        form label {
            font-weight: 600;
            font-size: 0.9rem;
            color: #374151;
            margin-bottom: 6px;
            display: block;
        }

        form input,
        form select {
            width: 100%;
            padding: 14px 16px;
            border-radius: 14px;
            border: 1px solid #d1d5db;
            margin-bottom: 22px;
            font-size: 0.95rem;
            transition: all 0.25s ease;
        }

        form input:focus,
        form select:focus {
            outline: none;
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37,99,235,0.15);
        }

        select {
            appearance: none;
            background: #fff url("data:image/svg+xml,%3Csvg fill='none' stroke='%23374151' stroke-width='2' viewBox='0 0 24 24' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath stroke-linecap='round' stroke-linejoin='round' d='M19 9l-7 7-7-7'%3E%3C/path%3E%3C/svg%3E") no-repeat right 16px center;
            background-size: 16px 16px;
        }

        input[disabled] {
            background: #f1f5f9;
            color: #475569;
        }

        button {
            width: 100%;
            padding: 16px;
            border-radius: 50px;
            border: none;
            background: linear-gradient(135deg, #2563eb, #1e40af);
            color: #fff;
            font-size: 1.05rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 12px 30px rgba(37,99,235,0.3);
        }

        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 18px 40px rgba(37,99,235,0.45);
        }

        @media (max-width: 600px) {
            .container {
                padding: 30px 22px;
            }

            h2 {
                font-size: 1.9rem;
            }
        }
    </style>
</head>

<body>

<div class="container">
    <h2>📝 Request Medicine Restock</h2>

    <!-- Error -->
    <c:if test="${empty medicine}">
        <div class="error-text">❌ Invalid Medicine selected.</div>
    </c:if>

    <!-- Form -->
    <c:if test="${not empty medicine}">
        <div class="info-text">
            ℹ️ Fill in the details below. Restock status will be <strong>Pending</strong>.
        </div>

        <div class="current-info">
            <p>💊 <strong>Medicine Name:</strong> ${medicine.name}</p>
            <p>📦 <strong>Current Stock:</strong> ${medicine.stockQuantity}</p>
            <p>⏳ <strong>Current Expiry:</strong>
                <c:choose>
                    <c:when test="${not empty medicine.expiry}">
                        ${medicine.expiry}
                    </c:when>
                    <c:otherwise>N/A</c:otherwise>
                </c:choose>
            </p>
        </div>

        <form method="post" action="saveRestock">
            <input type="hidden" name="medicineId" value="${medicine.medicineId}">
            <input type="hidden" name="status" value="Pending">

            <label>Restock Quantity</label>
            <input type="number" name="addedQuantity" min="1"
                   placeholder="Enter restock quantity" required>

            <label>Expiry Date</label>
            <input type="date" name="newExpiry" required>

            <label>Restock Reason</label>
            <select name="reason" required>
                <option value="" disabled selected>Select reason</option>
                <option value="Low Stock">Low Stock</option>
                <option value="Expiry">Expiry</option>
            </select>

            <label>Status</label>
            <input type="text" value="Pending" disabled>

            <button type="submit">✅ Submit Restock Request</button>
        </form>
    </c:if>
</div>

</body>
</html>
