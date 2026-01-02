<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.time.LocalDate, java.time.temporal.ChronoUnit" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<html>
<head>
    <title>Pharmacy Dashboard</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f0f2f5; margin: 0; padding: 0; }
        .container { max-width: 1300px; margin: 40px auto; padding: 20px; background: #fff; border-radius: 15px; box-shadow: 0 8px 20px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #1f4e79; margin-bottom: 10px; }
        .btn-group { text-align: center; margin-bottom: 30px; }
        .btn { padding: 10px 20px; margin: 0 10px; border: none; border-radius: 50px; cursor: pointer; font-weight: 600; color: #fff; transition: 0.3s; }
        .btn-restock { background: linear-gradient(135deg,#27ae60,#2ecc71); }
        .btn-all { background: linear-gradient(135deg,#4b6cb7,#182848); }
        .btn-expiry { background: linear-gradient(135deg,#f39c12,#d35400); }
        .btn-stock { background: linear-gradient(135deg,#e74c3c,#c0392b); }

        table { width: 100%; border-collapse: collapse; border-radius: 12px; overflow: hidden; font-size: 0.95em; }
        th, td { padding: 12px 15px; text-align: left; vertical-align: middle; }
        th { background: #4b6cb7; color: #fff; }
        tbody tr:nth-child(even) { background: #f9f9f9; }
        tbody tr:hover { background: #e8f0fe; }

        .badge { display: inline-block; padding: 3px 8px; border-radius: 12px; font-size: 0.75em; font-weight: 600; color: #fff; margin-left: 6px; }
        .badge-low { background-color: #c0392b; }
        .badge-expiry { background-color: #d35400; }
        .badge-expired { background-color: #7f8c8d; }

        .days-left-safe { color: green; font-weight: 600; }
        .days-left-warning { color: orange; font-weight: 600; }
        .days-left-expired { color: red; font-weight: 600; }

        @media (max-width: 768px) { th, td { font-size: 0.85em; padding: 10px 12px; } .btn { margin: 8px 0; display: block; width: 80%; } }
    </style>
</head>
<body>
<div class="container">
    <h2>Pharmacy Dashboard</h2>
    <div class="btn-group">
        <button class="btn btn-all">All Medicines</button>
        <button class="btn btn-expiry">Expiring Soon</button>
        <button class="btn btn-stock">Low Stock</button>
    </div>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Generic Name</th>
            <th>Type</th>
            <th>Expiry</th>
            <th>Price/Unit</th>
            <th>Stock Quantity</th>
            <th>Already Expired</th>
            <th>Days Left</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="med" items="${medicines}">
            <c:set var="today" value="<%= LocalDate.now() %>"/>
            <c:set var="daysLeft" value="0"/>
            <c:choose>
                <c:when test="${not empty med.expiry}">
                    <c:set var="daysLeft" value="${med.expiry.toEpochDay() - today.toEpochDay()}"/>
                </c:when>
            </c:choose>

            <tr 
                class="<c:if test='${med.stockQuantity <= 10}'>low-stock</c:if>
                       <c:if test='${daysLeft <= 30 && daysLeft >= 0}'> expiring-soon</c:if>
                       <c:if test='${daysLeft < 0}'> expired</c:if>"
            >
                <td>${med.medicineId}</td>
                <td>💊 ${med.name}</td>
                <td>🧪 ${med.genericName}</td>
                <td>🏷️ ${med.medicineType}</td>
                <td>
                    ${med.expiry}
                    <c:choose>
                        <c:when test="${daysLeft < 0}">
                            <span class="badge badge-expired">⛔ Expired</span>
                        </c:when>
                        <c:when test="${daysLeft <= 30}">
                            <span class="badge badge-expiry">⚠️ Expiring Soon</span>
                        </c:when>
                    </c:choose>
                </td>
                <td>₹${med.pricePerUnit}</td>
                <td>
                    ${med.stockQuantity}
                    <c:if test="${med.stockQuantity <= 10}">
                        <span class="badge badge-low">🛒 Low Stock</span>
                    </c:if>
                </td>
                <td>
                    <c:choose>
                        <c:when test="${daysLeft < 0}">⛔ Yes</c:when>
                        <c:otherwise>❌ No</c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:choose>
                        <c:when test="${daysLeft >= 0}">${daysLeft}</c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:if test="${med.stockQuantity <= 10 || daysLeft <= 2}">
                        <form method="get" action="restock">
                            <input type="hidden" name="medicineId" value="${med.medicineId}"/>
                            <button type="submit" class="btn btn-restock">Request Restock</button>
                        </form>
                    </c:if>
                    <c:if test="${med.stockQuantity > 10 && daysLeft > 2}">-</c:if>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>
