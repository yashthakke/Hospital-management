<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <title>Medicine Restock Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Segoe+UI:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #e6f0fa;
            padding: 30px;
            color: #333;
        }

        h2 {
            text-align: center;
            color: #1f4e79;
            margin-bottom: 20px;
            font-size: 2em;
            text-shadow: 1px 1px 3px rgba(0,0,0,0.1);
        }

        .search-box {
            max-width: 450px;
            margin: 0 auto 20px auto;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .search-box input {
            width: 100%;
            padding: 12px 20px;
            border-radius: 25px;
            border: 1px solid #ccc;
            font-size: 1em;
            transition: all 0.3s ease;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .search-box input:focus {
            outline: none;
            border-color: #4b6cb7;
            box-shadow: 0 0 12px rgba(75,108,183,0.3);
        }

        .search-box span {
            font-size: 1.3em;
            color: #4b6cb7;
        }

        .filter-buttons {
            text-align: center;
            margin-bottom: 20px;
        }

        .filter-buttons button {
            margin: 0 5px;
            padding: 8px 15px;
            border: none;
            border-radius: 25px;
            font-weight: bold;
            cursor: pointer;
            color: #fff;
            transition: all 0.3s ease;
        }

        .filter-buttons button:nth-child(1) { background: #4b6cb7; } /* All */
        .filter-buttons button:nth-child(2) { background: #f39c12; } /* Pending */
        .filter-buttons button:nth-child(3) { background: #27ae60; } /* Approved */
        .filter-buttons button:nth-child(4) { background: #c0392b; } /* Rejected */

        .filter-buttons button:hover { opacity: 0.8; transform: translateY(-2px); }

        table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 12px 25px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
        }

        table:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.15);
        }

        th, td {
            padding: 15px 20px;
            text-align: left;
        }

        th {
            background: linear-gradient(135deg, #4b6cb7, #182848);
            color: #fff;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        tr:nth-child(even) { background: #f4f7fc; }
        tr:nth-child(odd) { background: #ffffff; }

        tr:hover { background: #d0e3ff; transform: scale(1.01); transition: all 0.2s ease; }

        .status {
            padding: 5px 14px;
            border-radius: 25px;
            font-weight: bold;
            color: #fff;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 0.9em;
        }

        .Pending { background-color: #f39c12; }
        .Approved { background-color: #27ae60; }
        .Rejected { background-color: #c0392b; }

        .status-icon { font-size: 1em; }
        .column-icon { margin-right: 5px; }

        @media (max-width: 768px) {
            th, td { padding: 10px; font-size: 0.9em; }
            .search-box { flex-direction: column; }
        }
    </style>
</head>
<body>

<h2>🩺 Medicine Restock Dashboard</h2>

<div class="search-box">
    <span>🔍</span>
    <input type="text" id="searchInput" placeholder="Search by medicine name or reason...">
</div>

<div class="filter-buttons">
    <button onclick="filterStatus('')">All</button>
    <button onclick="filterStatus('Pending')">⏳ Pending</button>
    <button onclick="filterStatus('Approved')">✅ Approved</button>
    <button onclick="filterStatus('Rejected')">❌ Rejected</button>
</div>

<c:if test="${empty restocks}">
    <p style="text-align:center; color:#c0392b;">No restock requests found.</p>
</c:if>

<c:if test="${not empty restocks}">
    <table id="restockTable">
        <thead>
            <tr>
                <th><span class="column-icon">#️⃣</span>ID</th>
                <th><span class="column-icon">💊</span>Medicine Name</th>
                <th><span class="column-icon">📦</span>Quantity</th>
                <th><span class="column-icon">📅</span>New Expiry</th>
                <th><span class="column-icon">📝</span>Reason</th>
                <th><span class="column-icon">⏱️</span>Added Date</th>
                <th><span class="column-icon">⚡</span>Status</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="restock" items="${restocks}">
                <tr style="<c:if test='${restock.addedQuantity < 10}'>background:#ffe6e6;</c:if>">
                    <td>${restock.id}</td>
                    <td class="medicineName">💊 ${restock.medicine.name}</td>
                    <td>
                        📦 ${restock.addedQuantity} 
                        <c:if test="${restock.addedQuantity < 10}">⚠️ Low</c:if>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty restock.newExpiry}">📅 ${restock.newExpiry}</c:when>
                            <c:otherwise>N/A</c:otherwise>
                        </c:choose>
                    </td>
                    <td class="reason">📝 ${restock.reason}</td>
                    <td>⏱️ ${restock.addedDate}</td>
                    <td>
                        <span class="status ${restock.status}">
                            <span class="status-icon">
                                <c:choose>
                                    <c:when test="${restock.status == 'Pending'}">⏳</c:when>
                                    <c:when test="${restock.status == 'Approved'}">✅</c:when>
                                    <c:when test="${restock.status == 'Rejected'}">❌</c:when>
                                    <c:otherwise>ℹ️</c:otherwise>
                                </c:choose>
                            </span>
                            ${restock.status}
                        </span>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</c:if>

<script>
    const searchInput = document.getElementById('searchInput');
    const table = document.getElementById('restockTable');
    const rows = table ? table.getElementsByTagName('tr') : [];

    // Search filter
    searchInput?.addEventListener('keyup', function () {
        const filter = this.value.toLowerCase();
        for (let i = 1; i < rows.length; i++) {
            const medicine = rows[i].querySelector('.medicineName')?.textContent.toLowerCase() || '';
            const reason = rows[i].querySelector('.reason')?.textContent.toLowerCase() || '';
            rows[i].style.display = (medicine.includes(filter) || reason.includes(filter)) ? '' : 'none';
        }
    });

    // Filter by status
    function filterStatus(status) {
        for (let i = 1; i < rows.length; i++) {
            const rowStatus = rows[i].querySelector('.status')?.textContent.trim() || '';
            rows[i].style.display = (status === '' || rowStatus === status) ? '' : 'none';
        }
    }
</script>

</body>
</html>
