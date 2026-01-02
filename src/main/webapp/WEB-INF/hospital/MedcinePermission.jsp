<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Medicine Restock Requests</title>

    <!-- Material Icons -->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

    <style>
        :root {
            --bg: #f5f7fb;
            --card: #ffffff;
            --text: #2c3e50;
            --header: #2c3e50;
        }
        body.dark {
            --bg: #121212;
            --card:#1e1e1e;
            --text:#f1f1f1;
            --header:#000000;
        }

        body {
            font-family:'Segoe UI',sans-serif;
            background:var(--bg);
            color:var(--text);
            padding:20px;
            transition:0.3s;
        }

        h2 { text-align:center; }

        .top-bar {
            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-bottom:15px;
        }

        .toggle {
            cursor:pointer;
            display:flex;
            align-items:center;
            gap:6px;
            font-weight:600;
        }

        .table-container {
            background:var(--card);
            padding:20px;
            border-radius:12px;
            box-shadow:0 6px 15px rgba(0,0,0,0.15);
        }

        table {
            width:100%;
            border-collapse:collapse;
        }

        thead {
            background:var(--header);
            color:white;
        }

        th, td {
            padding:12px;
            text-align:center;
        }

        tbody tr:hover {
            background: rgba(0,0,0,0.05);
        }

        .status {
            padding:6px 14px;
            border-radius:20px;
            display:inline-flex;
            align-items:center;
            gap:6px;
            font-size:13px;
            font-weight:600;
        }

        .pending { background:#fff3cd; color:#856404; }
        .accepted { background:#d4edda; color:#155724; }
        .rejected { background:#f8d7da; color:#721c24; }

        .btn {
            padding:6px 14px;
            border-radius:6px;
            color:white;
            font-size:13px;
            display:inline-flex;
            align-items:center;
            gap:5px;
            cursor:pointer;
            border:none;
        }

        .accept { background:#28a745; }
        .reject { background:#dc3545; }
        .disabled {
            background:#6c757d;
            cursor:not-allowed;
        }

        .spin {
            animation:spin 2s linear infinite;
        }

        @keyframes spin {
            100% { transform:rotate(360deg); }
        }
    </style>
</head>

<body>

<div class="top-bar">
    <h2>Medicine Restock Requests</h2>
    <div class="toggle" onclick="toggleDarkMode()">
        <span class="material-icons">dark_mode</span> Dark Mode
    </div>
</div>

<div class="table-container">
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Medicine</th>
                <th>Qty</th>
                <th>Expiry</th>
                <th>Reason</th>
                <th>Date</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
        <c:forEach var="r" items="${restockList}">
            <tr>
                <td>${r.id}</td>
                <td>${r.medicine.name}</td>
                <td>${r.addedQuantity}</td>
                <td>${r.newExpiry}</td>
                <td>${r.reason}</td>
                <td>${r.addedDate}</td>

                <td>
                    <c:choose>
                        <c:when test="${r.status == 'Pending'}">
                            <span class="status pending">
                                <span class="material-icons spin">hourglass_top</span>
                                Pending
                            </span>
                        </c:when>

                        <c:when test="${r.status == 'Accepted'}">
                            <span class="status accepted">
                                <span class="material-icons">check_circle</span>
                                Accepted
                            </span>
                        </c:when>

                        <c:otherwise>
                            <span class="status rejected">
                                <span class="material-icons">cancel</span>
                                Rejected
                            </span>
                        </c:otherwise>
                    </c:choose>
                </td>

                <td>
                    <c:if test="${r.status == 'Pending'}">
                        <form action="processRestock" method="post" style="display:inline;">
                            <input type="hidden" name="restockId" value="${r.id}">
                            <input type="hidden" name="action" value="accept">
                            <button type="submit" class="btn accept">
                                <span class="material-icons">done</span>
                                Accept
                            </button>
                        </form>

                        <form action="processRestock" method="post" style="display:inline;">
                            <input type="hidden" name="restockId" value="${r.id}">
                            <input type="hidden" name="action" value="reject">
                            <button type="submit" class="btn reject">
                                <span class="material-icons">close</span>
                                Reject
                            </button>
                        </form>
                    </c:if>

                    <c:if test="${r.status != 'Pending'}">
                        <span class="btn disabled">
                            <span class="material-icons">block</span>
                            No Action
                        </span>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

<script>
    function toggleDarkMode() {
        document.body.classList.toggle("dark");
        localStorage.setItem("darkMode",
            document.body.classList.contains("dark"));
    }

    if (localStorage.getItem("darkMode") === "true") {
        document.body.classList.add("dark");
    }
</script>

</body>
</html>
