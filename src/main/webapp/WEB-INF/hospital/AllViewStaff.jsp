<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Pending Staff Approval</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* ===== GLOBAL ===== */
body {
    background: #eef3f8;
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

/* ===== ROLE FILTER BUTTONS ===== */
.role-btn {
    margin: 5px;
    padding: 8px 20px;
    border-radius: 30px;
    font-weight: 500;
    transition: all 0.25s ease;
}

.role-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 5px 15px rgba(0,0,0,0.15);
}

/* ===== CARD CONTAINER ===== */
.card-container {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    gap: 25px;
    padding: 10px;
}

/* ===== STAFF CARDS ===== */
.staff-card {
    background: #fff;
    border-radius: 16px;
    padding: 20px;
    border-left: 6px solid transparent;
    transition: all 0.35s ease;
    box-shadow: 0 6px 18px rgba(0,0,0,0.07);
    position: relative;
}

.staff-card:hover {
    transform: translateY(-8px) scale(1.02);
    box-shadow: 0 12px 30px rgba(0,0,0,0.15);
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

/* Role Badge Gradient */
.role-badge {
    display: inline-block;
    font-size: 0.85rem;
    padding: 6px 14px;
    border-radius: 20px;
    margin-bottom: 12px;
    font-weight: 600;
    color: #fff;
}

.staff-item[data-role="DOCTOR"] .role-badge {
    background: linear-gradient(135deg, #4facfe, #00f2fe);
}

.staff-item[data-role="NURSE"] .role-badge {
    background: linear-gradient(135deg, #43e97b, #38f9d7);
}

.staff-item[data-role="STAFF"] .role-badge {
    background: linear-gradient(135deg, #ffd86f, #fc6262);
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
.form-inline {
    display: flex;
    flex-wrap: wrap;
    gap: 6px;
}

.action-btn {
    flex: 1;
    min-width: 80px;
    font-size: 0.85rem;
    border-radius: 6px;
    transition: all 0.25s ease;
}

.action-btn:hover {
    transform: translateY(-2px);
    opacity: 0.9;
}

.delete-btn {
    background-color: #dc3545;
    color: #fff;
}

.delete-btn:hover {
    background-color: #c82333;
    color: #fff;
}

/* Responsive */
@media (max-width: 576px) {
    .action-btn { flex: 1 1 100%; }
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
                <span class="badge role-badge">DOCTOR</span>
                <div class="username">${d.loginUser.username}</div>
                <div class="email">${d.loginUser.email}</div>

                <c:if test="${d.loginUser.status eq 'PENDING'}">
                    <div class="form-inline">
                        <form action="accept" method="post">
                            <input type="hidden" name="id" value="${d.loginUser.id}" />
                            <button type="submit" class="btn btn-success btn-sm action-btn">Accept</button>
                        </form>

                        <form action="reject" method="post">
                            <input type="hidden" name="id" value="${d.loginUser.id}" />
                            <button type="submit" class="btn btn-danger btn-sm action-btn">Reject</button>
                        </form>

                        <form action="delete" method="post">
                            <input type="hidden" name="id" value="${d.loginUser.id}" />
                            <button type="submit" class="btn btn-sm action-btn delete-btn">Delete</button>
                        </form>
                    </div>
                </c:if>
            </div>
        </c:forEach>

        <!-- Nurses -->
        <c:forEach var="n" items="${nurses}">
            <div class="staff-card staff-item" data-role="NURSE">
                <span class="badge role-badge">NURSE</span>
                <div class="username">${n.loginUser.username}</div>
                <div class="email">${n.loginUser.email}</div>

                <c:if test="${n.loginUser.status eq 'PENDING'}">
                    <div class="form-inline">
                        <form action="accept" method="post">
                            <input type="hidden" name="id" value="${n.loginUser.id}" />
                            <button class="btn btn-success btn-sm action-btn">Accept</button>
                        </form>

                        <form action="reject" method="post">
                            <input type="hidden" name="id" value="${n.loginUser.id}" />
                            <button class="btn btn-danger btn-sm action-btn">Reject</button>
                        </form>

                        <form action="delete" method="post">
                            <input type="hidden" name="id" value="${n.loginUser.id}" />
                            <button type="submit" class="btn btn-sm action-btn delete-btn">Delete</button>
                        </form>
                    </div>
                </c:if>
            </div>
        </c:forEach>

        <!-- Staff -->
        <c:forEach var="s" items="${staffList}">
            <div class="staff-card staff-item" data-role="STAFF">
                <span class="badge role-badge">STAFF</span>
                <div class="username">${s.loginUser.username}</div>
                <div class="email">${s.loginUser.email}</div>

                <c:if test="${s.loginUser.status eq 'PENDING'}">
                    <div class="form-inline">
                        <form action="accept" method="post">
                            <input type="hidden" name="id" value="${s.loginUser.id}" />
                            <button class="btn btn-success btn-sm action-btn">Accept</button>
                        </form>

                        <form action="reject" method="post">
                            <input type="hidden" name="id" value="${s.loginUser.id}" />
                            <button class="btn btn-danger btn-sm action-btn">Reject</button>
                        </form>

                        <form action="delete" method="post">
                            <input type="hidden" name="id" value="${s.loginUser.id}" />
                            <button type="submit" class="btn btn-sm action-btn delete-btn">Delete</button>
                        </form>
                    </div>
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
