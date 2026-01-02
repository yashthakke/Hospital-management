<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Pending Staff Approval</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* ====== GLOBAL ====== */
body {
    background: #eef3f7;
    font-family: 'Segoe UI', Tahoma, sans-serif;
    padding: 30px 20px;
}

h2 {
    text-align: center;
    margin-bottom: 30px;
    color: #0d3056;
    font-weight: 700;
    letter-spacing: 0.5px;
}

/* ====== FILTER BUTTONS ====== */
.role-btn {
    margin: 5px;
    padding: 8px 18px;
    border-radius: 30px;
    font-weight: 500;
    transition: all 0.25s ease;
}

.role-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 5px 15px rgba(0,0,0,0.15);
}

/* ====== CARD CONTAINER ====== */
.card-container {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(270px, 1fr));
    gap: 25px;
    padding: 10px;
}

/* ====== STAFF CARDS ====== */
.staff-card {
    background: #fff;
    border-radius: 14px;
    padding: 22px;
    border-left: 6px solid transparent;
    transition: all 0.25s ease;
    box-shadow: 0px 4px 12px rgba(0,0,0,0.07);
}

.staff-card:hover {
    transform: translateY(-6px);
    box-shadow: 0px 8px 22px rgba(0,0,0,0.15);
}

/* Role Highlight Colors */
.staff-item[data-role="DOCTOR"] {
    border-left-color: #0dcaf0;
}

.staff-item[data-role="NURSE"] {
    border-left-color: #198754;
}

.staff-item[data-role="STAFF"] {
    border-left-color: #ffc107;
}

/* Role Badge */
.role-badge {
    display: inline-block;
    font-size: 0.82rem;
    padding: 6px 10px;
    border-radius: 20px;
    margin-bottom: 12px;
}

/* Text Styling */
.username {
    font-weight: 700;
    font-size: 1.15rem;
    color: #10375c;
    margin-bottom: 4px;
}

.email {
    font-size: 0.95rem;
    color: #555;
    margin-bottom: 18px;
}

/* Action Buttons */
form {
    display: inline-block;
}

.action-btn {
    margin: 3px;
    width: 95px;
    font-size: 0.85rem;
    border-radius: 6px;
    transition: all 0.25s ease;
}

.action-btn:hover {
    transform: translateY(-2px);
    opacity: 0.9;
}
</style>
</head>

<body>
<div class="container">
    <h2>Pending Staff Approval</h2>

    <!-- Role filter buttons -->
    <div class="text-center mb-4">
        <button class="btn btn-primary role-btn" data-role="ALL">All</button>
        <button class="btn btn-info role-btn" data-role="DOCTOR">Doctors</button>
        <button class="btn btn-success role-btn" data-role="NURSE">Nurses</button>
        <button class="btn btn-warning text-dark role-btn" data-role="STAFF">Staff</button>
    </div>

    <div class="card-container" id="staffCards">

        <!-- Doctors -->
        <c:forEach var="d" items="${doctors}">
            <div class="staff-card staff-item" data-role="DOCTOR">
                <span class="badge bg-info role-badge">DOCTOR</span>
                <div class="username">${d.loginUser.username}</div>
                <div class="email">${d.loginUser.email}</div>

                <c:if test="${d.loginUser.status eq 'PENDING'}">
                    <form action="accept" method="post">
                        <input type="hidden" name="id" value="${d.loginUser.id}" />
                        <button type="submit" class="btn btn-success btn-sm action-btn">Accept</button>
                    </form>

                    <form action="reject" method="post">
                        <input type="hidden" name="id" value="${d.loginUser.id}" />
                        <button type="submit" class="btn btn-danger btn-sm action-btn">Reject</button>
                    </form>
                </c:if>
            </div>
        </c:forEach>

        <!-- Nurses -->
        <c:forEach var="n" items="${nurses}">
            <div class="staff-card staff-item" data-role="NURSE">
                <span class="badge bg-success role-badge">NURSE</span>
                <div class="username">${n.loginUser.username}</div>
                <div class="email">${n.loginUser.email}</div>

                <c:if test="${n.loginUser.status eq 'PENDING'}">
                    <form action="accept" method="post">
                        <input type="hidden" name="id" value="${n.loginUser.id}" />
                        <button class="btn btn-success btn-sm action-btn">Accept</button>
                    </form>

                    <form action="reject" method="post">
                        <input type="hidden" name="id" value="${n.loginUser.id}" />
                        <button class="btn btn-danger btn-sm action-btn">Reject</button>
                    </form>
                </c:if>
            </div>
        </c:forEach>

        <!-- Staff -->
        <c:forEach var="s" items="${staffList}">
            <div class="staff-card staff-item" data-role="STAFF">
                <span class="badge bg-warning text-dark role-badge">STAFF</span>
                <div class="username">${s.loginUser.username}</div>
                <div class="email">${s.loginUser.email}</div>

                <c:if test="${s.loginUser.status eq 'PENDING'}">
                    <form action="accept" method="post">
                        <input type="hidden" name="id" value="${s.loginUser.id}" />
                        <button class="btn btn-success btn-sm action-btn">Accept</button>
                    </form>

                    <form action="reject" method="post">
                        <input type="hidden" name="id" value="${s.loginUser.id}" />
                        <button class="btn btn-danger btn-sm action-btn">Reject</button>
                    </form>
                </c:if>
            </div>
        </c:forEach>

        <c:if test="${empty doctors && empty nurses && empty staffList}">
            <div class="text-center text-muted mt-3">No pending staff found.</div>
        </c:if>

    </div>
</div>

<script>
    const buttons = document.querySelectorAll('.role-btn');
    const staffItems = document.querySelectorAll('.staff-item');

    buttons.forEach(btn => {
        btn.addEventListener('click', () => {
            const role = btn.getAttribute('data-role');
            staffItems.forEach(item => {
                item.style.display = (role === 'ALL' || item.getAttribute('data-role') === role) ? 'block' : 'none';
            });
        });
    });
</script>

</body>
</html>
