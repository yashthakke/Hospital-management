<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Staff Dashboard - Hospital Management</title>

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* Lab Test Department Colors */
:root.lab-test {
    --primary-color: #2E86AB;
    --secondary-color: #125D78;
    --accent-color: #A23B72;
    --light-accent: #F18F01;
    --card-gradient-1: linear-gradient(135deg, #2E86AB 0%, #125D78 100%);
    --card-gradient-2: linear-gradient(135deg, #A23B72 0%, #F18F01 100%);
    --dept-icon: '\f492'; /* flask */
}

/* Pharmacy Department Colors */
:root.pharmacy {
    --primary-color: #06A77D;
    --secondary-color: #005F4B;
    --accent-color: #D4317D;
    --light-accent: #F49F0A;
    --card-gradient-1: linear-gradient(135deg, #06A77D 0%, #005F4B 100%);
    --card-gradient-2: linear-gradient(135deg, #D4317D 0%, #F49F0A 100%);
    --dept-icon: '\f484'; /* pills */
}

/* Default Colors */
:root {
    --primary-color: #5B7C99;
    --secondary-color: #2C3E50;
    --accent-color: #8E44AD;
    --light-accent: #E67E22;
    --card-gradient-1: linear-gradient(135deg, #5B7C99 0%, #2C3E50 100%);
    --card-gradient-2: linear-gradient(135deg, #8E44AD 0%, #E67E22 100%);
    --dept-icon: '\f0f8'; /* stethoscope */
    --light-bg: #F5F7FA;
}

/* PRELOADER */
#preloader {
    position: fixed;
    left: 0;
    top: 0;
    width: 100%;
    height: 100%;
    z-index: 9999;
    background: #F5F7FA;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
}

.loader-container {
    text-align: center;
}

.loader-dots {
    display: flex;
    gap: 12px;
    margin-bottom: 20px;
}

.loader-dot {
    width: 16px;
    height: 16px;
    border-radius: 50%;
    background: var(--primary-color);
    animation: bounce 1.4s infinite ease-in-out both;
}

.loader-dot:nth-child(1) { animation-delay: -0.32s; }
.loader-dot:nth-child(2) { animation-delay: -0.16s; }

@keyframes bounce {
    0%, 80%, 100% { transform: scale(0); opacity: 0.5; }
    40% { transform: scale(1); opacity: 1; }
}

.loader-text {
    color: var(--secondary-color);
    font-size: 1rem;
    font-weight: 600;
    letter-spacing: 1px;
}

/* GLOBAL */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Poppins', sans-serif;
}

body {
    background: var(--light-bg);
    color: #333;
    overflow-x: hidden;
}

/* SIDEBAR */
.sidebar {
    position: fixed;
    top: 0;
    left: 0;
    width: 260px;
    height: 100%;
    background: var(--card-gradient-1);
    padding: 30px 0;
    box-shadow: 4px 0 20px rgba(0,0,0,0.1);
    transition: all 0.3s ease;
    z-index: 100;
}

.sidebar-header {
    text-align: center;
    margin-bottom: 40px;
    padding: 0 20px;
}

.sidebar-header .dept-icon {
    width: 70px;
    height: 70px;
    margin: 0 auto 15px;
    background: rgba(255,255,255,0.2);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 32px;
    color: #fff;
    backdrop-filter: blur(10px);
}

.sidebar-header h2 {
    font-size: 20px;
    font-weight: 700;
    color: #fff;
    margin: 0;
}

.sidebar-header p {
    font-size: 12px;
    color: rgba(255,255,255,0.8);
    margin-top: 5px;
}

.sidebar-menu {
    padding: 0 15px;
}

.sidebar a {
    display: flex;
    align-items: center;
    padding: 14px 20px;
    margin: 8px 0;
    border-radius: 12px;
    color: rgba(255,255,255,0.9);
    text-decoration: none;
    font-weight: 500;
    font-size: 15px;
    transition: all 0.3s ease;
    position: relative;
}

.sidebar a i {
    margin-right: 14px;
    font-size: 18px;
    width: 24px;
    text-align: center;
}

.sidebar a:hover,
.sidebar a.active {
    background: rgba(255,255,255,0.2);
    color: #fff;
    transform: translateX(5px);
}

.sidebar a.logout-btn {
    margin-top: 30px;
    background: rgba(255,255,255,0.1);
    border: 1px solid rgba(255,255,255,0.2);
}

.sidebar a.logout-btn:hover {
    background: rgba(220,53,69,0.8);
}

/* COLLAPSED SIDEBAR */
.sidebar.collapsed {
    width: 80px;
}

.sidebar.collapsed .sidebar-header h2,
.sidebar.collapsed .sidebar-header p {
    display: none;
}

.sidebar.collapsed a span {
    display: none;
}

.sidebar.collapsed a {
    justify-content: center;
    padding: 14px 0;
}

.sidebar.collapsed a i {
    margin: 0;
}

/* CONTENT */
.content {
    margin-left: 260px;
    padding: 30px;
    min-height: 100vh;
    transition: all 0.3s ease;
}

.sidebar.collapsed ~ .content {
    margin-left: 80px;
}

/* HEADER */
.header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 35px;
    background: #fff;
    padding: 20px 30px;
    border-radius: 16px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.05);
}

.header-left {
    display: flex;
    align-items: center;
    gap: 15px;
}

#sidebarToggle {
    background: var(--primary-color);
    border: none;
    color: #fff;
    font-size: 20px;
    width: 40px;
    height: 40px;
    border-radius: 10px;
    cursor: pointer;
    transition: all 0.3s ease;
}

#sidebarToggle:hover {
    background: var(--secondary-color);
    transform: rotate(90deg);
}

.header h1 {
    font-size: 28px;
    font-weight: 700;
    color: #2C3E50;
    margin: 0;
}

.header .welcome {
    display: flex;
    align-items: center;
    gap: 15px;
    font-size: 15px;
    color: #555;
}

.header .avatar {
    width: 50px;
    height: 50px;
    border-radius: 50%;
    background: var(--card-gradient-1);
    color: #fff;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 700;
    font-size: 20px;
    text-transform: uppercase;
}

/* CARDS */
.cards-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
    gap: 25px;
    margin-bottom: 30px;
}

.info-card {
    background: #fff;
    border-radius: 20px;
    padding: 30px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.08);
    transition: all 0.3s ease;
    border: 2px solid transparent;
}

.info-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 30px rgba(0,0,0,0.12);
    border-color: var(--primary-color);
}

.card-header-custom {
    display: flex;
    align-items: center;
    margin-bottom: 25px;
    padding-bottom: 15px;
    border-bottom: 2px solid #E9ECEF;
}

.card-icon {
    width: 60px;
    height: 60px;
    border-radius: 16px;
    background: var(--card-gradient-1);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 28px;
    color: #fff;
    margin-right: 20px;
}

.card-header-custom h2 {
    font-size: 22px;
    font-weight: 700;
    color: #2C3E50;
    margin: 0;
}

.info-item {
    display: flex;
    align-items: center;
    margin-bottom: 18px;
    padding: 12px;
    background: #F8F9FA;
    border-radius: 10px;
    transition: all 0.3s ease;
}

.info-item:hover {
    background: #E9ECEF;
}

.info-item i {
    width: 35px;
    height: 35px;
    border-radius: 8px;
    background: var(--card-gradient-2);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 16px;
    color: #fff;
    margin-right: 15px;
}

.info-item .label {
    font-size: 13px;
    color: #6C757D;
    font-weight: 500;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.info-item .value {
    font-size: 16px;
    color: #2C3E50;
    font-weight: 600;
    margin-top: 3px;
}

/* STATS CARD */
.stats-card {
    background: var(--card-gradient-1);
    color: #fff;
}

.stats-card .card-header-custom {
    border-bottom-color: rgba(255,255,255,0.2);
}

.stats-card .card-header-custom h2 {
    color: #fff;
}

.stats-card .card-icon {
    background: rgba(255,255,255,0.2);
}

.stat-item {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 18px;
    background: rgba(255,255,255,0.15);
    border-radius: 12px;
    margin-bottom: 15px;
    backdrop-filter: blur(10px);
}

.stat-item .stat-label {
    font-size: 14px;
    font-weight: 500;
    opacity: 0.9;
}

.stat-item .stat-value {
    font-size: 28px;
    font-weight: 700;
}

/* TABLE */
.table-container {
    background: #fff;
    border-radius: 20px;
    padding: 30px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.08);
    margin-top: 25px;
}

.table-header {
    display: flex;
    align-items: center;
    margin-bottom: 20px;
}

.table-header h3 {
    font-size: 20px;
    font-weight: 700;
    color: #2C3E50;
    margin: 0;
}

.table-header i {
    margin-right: 12px;
    color: var(--primary-color);
}

table {
    width: 100%;
    border-collapse: collapse;
}

thead {
    background: var(--card-gradient-1);
}

th {
    padding: 16px;
    text-align: left;
    font-size: 14px;
    font-weight: 600;
    color: #fff;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

th:first-child {
    border-radius: 12px 0 0 0;
}

th:last-child {
    border-radius: 0 12px 0 0;
}

td {
    padding: 16px;
    font-size: 15px;
    color: #495057;
    border-bottom: 1px solid #E9ECEF;
}

tbody tr {
    transition: all 0.3s ease;
}

tbody tr:hover {
    background: #F8F9FA;
}

tbody tr:last-child td {
    border-bottom: none;
}

/* EMPTY STATE */
.empty-state {
    text-align: center;
    padding: 60px 20px;
    color: #6C757D;
}

.empty-state i {
    font-size: 64px;
    color: #DEE2E6;
    margin-bottom: 20px;
}

.empty-state p {
    font-size: 16px;
    font-weight: 500;
}

/* RESPONSIVE */
@media (max-width: 992px) {
    .sidebar {
        transform: translateX(-100%);
    }
    
    .sidebar.active {
        transform: translateX(0);
    }
    
    .content {
        margin-left: 0;
    }
    
    .cards-grid {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 768px) {
    .header {
        flex-direction: column;
        gap: 15px;
        text-align: center;
    }
    
    .header-left {
        flex-direction: column;
    }
    
    .header h1 {
        font-size: 24px;
    }
}
</style>
</head>

<body>
<!-- Preloader -->
<div id="preloader">
    <div class="loader-container">
        <div class="loader-dots">
            <div class="loader-dot"></div>
            <div class="loader-dot"></div>
            <div class="loader-dot"></div>
        </div>
        <div class="loader-text">Loading Dashboard...</div>
    </div>
</div>

<!-- Set CSS Variables Based on Department -->
<c:choose>
    <c:when test="${staff.department.departmentName == 'Lab Test'}">
        <script>document.documentElement.className = 'lab-test';</script>
    </c:when>
    <c:when test="${staff.department.departmentName == 'Pharmacy'}">
        <script>document.documentElement.className = 'pharmacy';</script>
    </c:when>
</c:choose>

<!-- SIDEBAR -->
<div class="sidebar" id="sidebar">
    <div class="sidebar-header">
        <div class="dept-icon">
            <c:choose>
                <c:when test="${staff.department.departmentName == 'Lab Test'}">
                    <i class="fas fa-flask"></i>
                </c:when>
                <c:when test="${staff.department.departmentName == 'Pharmacy'}">
                    <i class="fas fa-pills"></i>
                </c:when>
                <c:otherwise>
                    <i class="fas fa-user-nurse"></i>
                </c:otherwise>
            </c:choose>
        </div>
        <h2>Staff Panel</h2>
        <p>
            <c:choose>
                <c:when test="${not empty staff.department}">
                    ${staff.department.departmentName}
                </c:when>
                <c:otherwise>General Staff</c:otherwise>
            </c:choose>
        </p>
    </div>
    
    <div class="sidebar-menu">
        <c:choose>
            <c:when test="${staff.department.departmentName == 'Lab Test'}">
                <a href="assignedDepartment" class="active">
                    <i class="fas fa-calendar-check"></i>
                    <span>Appointment Tests</span>
                </a>
                <a href="viewfollowupslab">
                    <i class="fas fa-vial"></i>
                    <span>Follow Up Tests</span>
                </a>
                  <a href="viewresult" class="active">
                    <i class="fas fa-calendar-check"></i>
                    <span>Appointment Tests  Result</span>
                </a>
                <a href="viewtestfollow">
                    <i class="fas fa-vial"></i>
                    <span>Follow Up Tests Result</span>
                </a>
            </c:when>
            <c:when test="${staff.department.departmentName == 'Pharmacy'}">
                <a href="assignedDepartment" class="active">
                    <i class="fas fa-prescription-bottle"></i>
                    <span>Prescriptions</span>
                </a>
                <a href="#">
                    <i class="fas fa-capsules"></i>
                    <span>Inventory</span>
                </a>
            </c:when>
            
              
            
            
            
            <c:otherwise>
                <a href="assignedDepartment" class="active">
                    <i class="fas fa-building"></i>
                    <span>My Department</span>
                </a>
            </c:otherwise>
        </c:choose>
        
        <a href="#">
            <i class="fas fa-user"></i>
            <span>Profile</span>
        </a>
        <a href="viewresult">
            <i class="fas fa-bell"></i>
            <span>Notifications</span>
        </a>
        <a href="/logout" class="logout-btn">
            <i class="fas fa-sign-out-alt"></i>
            <span>Logout</span>
        </a>
    </div>
</div>

<!-- CONTENT -->
<div class="content">
    <div class="header">
        <div class="header-left">
            <button id="sidebarToggle"><i class="fas fa-bars"></i></button>
            <h1>
                <c:choose>
                    <c:when test="${staff.department.departmentName == 'Lab Test'}">
                        <i class="fas fa-flask"></i> Lab Test Dashboard
                    </c:when>
                    <c:when test="${staff.department.departmentName == 'Pharmacy'}">
                        <i class="fas fa-pills"></i> Pharmacy Dashboard
                    </c:when>
                    <c:otherwise>
                        <i class="fas fa-th-large"></i> Staff Dashboard
                    </c:otherwise>
                </c:choose>
            </h1>
        </div>
        <div class="welcome">
            <div class="avatar">
                <c:out value="${fn:substring(staff.loginUser.username,0,1)}"/>
            </div>
            <div>
                <div style="font-size: 13px; color: #6C757D;">Welcome back,</div>
                <strong style="font-size: 16px; color: #2C3E50;"><c:out value="${staff.loginUser.username}"/></strong>
            </div>
        </div>
    </div>

    <div class="cards-grid">
        <!-- Profile Card -->
        <div class="info-card">
            <div class="card-header-custom">
                <div class="card-icon">
                    <i class="fas fa-id-card"></i>
                </div>
                <h2>Personal Information</h2>
            </div>
            
            <div class="info-item">
                <i class="fas fa-envelope"></i>
                <div>
                    <div class="label">Email Address</div>
                    <div class="value"><c:out value="${staff.loginUser.email}"/></div>
                </div>
            </div>
            
            <div class="info-item">
                <i class="fas fa-briefcase"></i>
                <div>
                    <div class="label">Job Title</div>
                    <div class="value"><c:out value="${staff.jobTitle}"/></div>
                </div>
            </div>
            
            <div class="info-item">
                <i class="fas fa-clock"></i>
                <div>
                    <div class="label">Shift Timing</div>
                    <div class="value"><c:out value="${staff.shiftTiming}"/></div>
                </div>
            </div>
            
            <div class="info-item">
                <i class="fas fa-building"></i>
                <div>
                    <div class="label">Department</div>
                    <div class="value">
                        <c:choose>
                            <c:when test="${not empty staff.department}">
                                <c:out value="${staff.department.departmentName}"/>
                            </c:when>
                            <c:otherwise>Not assigned yet</c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>

        <!-- Department Stats Card -->
        <div class="info-card stats-card">
            <div class="card-header-custom">
                <div class="card-icon">
                    <i class="fas fa-chart-line"></i>
                </div>
                <h2>Department Overview</h2>
            </div>
            
            <div class="stat-item">
                <div class="stat-label">
                    <i class="fas fa-users"></i> Total Staff Members
                </div>
                <div class="stat-value">
                    <c:choose>
                        <c:when test="${not empty staff.department}">
                            <c:out value="${fn:length(staff.department.staffList)}"/>
                        </c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </div>
            </div>
            
            <c:choose>
                <c:when test="${staff.department.departmentName == 'Lab Test'}">
                    <div class="stat-item">
                        <div class="stat-label">
                            <i class="fas fa-flask"></i> Pending Tests
                        </div>
                        <div class="stat-value">--</div>
                    </div>
                </c:when>
                <c:when test="${staff.department.departmentName == 'Pharmacy'}">
                    <div class="stat-item">
                        <div class="stat-label">
                            <i class="fas fa-prescription"></i> Pending Orders
                        </div>
                        <div class="stat-value">--</div>
                    </div>
                </c:when>
            </c:choose>
        </div>
    </div>

    <!-- Department Staff Table -->
    <c:if test="${not empty staff.department}">
        <div class="table-container">
            <div class="table-header">
                <h3><i class="fas fa-users"></i> Department Staff Members</h3>
            </div>
            
            <c:choose>
                <c:when test="${not empty staff.department.staffList}">
                    <table>
                        <thead>
                            <tr>
                                <th><i class="fas fa-user"></i> Username</th>
                                <th><i class="fas fa-envelope"></i> Email</th>
                                <th><i class="fas fa-briefcase"></i> Job Title</th>
                                <th><i class="fas fa-clock"></i> Shift</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="s" items="${staff.department.staffList}">
                                <tr>
                                    <td><c:out value="${s.loginUser.username}"/></td>
                                    <td><c:out value="${s.loginUser.email}"/></td>
                                    <td><c:out value="${s.jobTitle}"/></td>
                                    <td><c:out value="${s.shiftTiming}"/></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <i class="fas fa-users-slash"></i>
                        <p>No staff members found in this department</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </c:if>
</div>

<script>
// Preloader
window.addEventListener('load', function() {
    setTimeout(() => {
        document.getElementById('preloader').style.display = 'none';
    }, 800);
});

// Sidebar toggle
const toggleBtn = document.getElementById('sidebarToggle');
const sidebar = document.getElementById('sidebar');

toggleBtn.addEventListener('click', () => {
    if (window.innerWidth <= 992) {
        sidebar.classList.toggle('active');
    } else {
        sidebar.classList.toggle('collapsed');
    }
});

// Close sidebar on mobile when clicking outside
document.addEventListener('click', (e) => {
    if (window.innerWidth <= 992) {
        if (!sidebar.contains(e.target) && !toggleBtn.contains(e.target)) {
            sidebar.classList.remove('active');
        }
    }
});
</script>

</body>
</html>