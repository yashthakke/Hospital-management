<%-- <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | Smart Hospital</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
body {
    font-family: "Poppins", sans-serif;
    background: #f5f7fa;
    margin: 0;
    padding: 0;
    color: #333;
}

/* ===========================
        SIDEBAR
=========================== */
.sidebar {
    position: fixed;
    top: 0;
    left: 0;
    width: 230px;
    height: 100%;
    background: linear-gradient(135deg, #6a11cb, #2575fc);
    color: white;
    padding-top: 60px;
    display: flex;
    flex-direction: column;
    gap: 15px;
    transition: width 0.3s ease;
    overflow: hidden;
}

.sidebar.collapsed { width: 70px; }
.sidebar a { 
    color: white;
    text-decoration: none;
    padding: 12px 20px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    gap: 12px;
    transition: 0.3s;
}
.sidebar a:hover { background: rgba(255,255,255,0.2); }
.sidebar.collapsed a span { display: none; }

/* ===========================
        TOPBAR
=========================== */
.topbar {
    position: fixed;
    top: 0;
    left: 230px;
    right: 0;
    height: 60px;
    background: #fff;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0 25px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    z-index: 100;
    transition: left 0.3s ease;
}
.topbar.collapsed { left: 70px; }
.toggle-btn { background: transparent; border: none; font-size: 1.4rem; color: #333; cursor: pointer; }
.logout-btn { background: linear-gradient(45deg, #ff416c, #ff4b2b); color: white; border: none; border-radius: 12px; padding: 8px 18px; font-weight: 600; transition: 0.3s; }
.logout-btn:hover { transform: scale(1.05); }

/* ===========================
        MAIN CONTENT
=========================== */
.main-content {
    margin-left: 230px;
    padding: 90px 40px 40px 40px;
    transition: margin-left 0.3s ease;
}
.main-content.collapsed { margin-left: 70px; }
.main-content h2 { font-size: 2rem; font-weight: 700; color: #10375c; }
.main-content p { font-size: 1rem; color: #555; margin-bottom: 30px; }

/* ===========================
        CARD ROWS
=========================== */
.category-title {
    margin: 30px 0 15px 10px;
    font-size: 1.3rem;
    font-weight: 600;
    color: #10375c;
}

.card-row {
    display: flex;
    overflow-x: auto;
    gap: 20px;
    padding-bottom: 20px;
}

.card-row::-webkit-scrollbar { height: 6px; }
.card-row::-webkit-scrollbar-thumb { background: rgba(0,0,0,0.2); border-radius: 3px; }

.feature-card {
    flex: 0 0 300px;
    display: flex;
    align-items: center;
    gap: 20px;
    background: #fff;
    border-radius: 15px;
    padding: 20px;
    position: relative;
    box-shadow: 0 6px 20px rgba(0,0,0,0.1);
    text-decoration: none;
    color: #333;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.feature-card:hover { transform: translateY(-5px); box-shadow: 0 10px 25px rgba(0,0,0,0.15); }

.feature-card i {
    font-size: 3rem;
    width: 60px; height: 60px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    color: #fff;
}

.card-department i { background: linear-gradient(135deg, #6a11cb, #2575fc); }
.card-medicine i { background: linear-gradient(135deg, #ff416c, #ff4b2b); }
.card-test i { background: linear-gradient(135deg, #28a745, #218838); }
.card-permission i { background: linear-gradient(135deg, #20c997, #0f9d7a); }
.card-schedule i { background: linear-gradient(135deg, #ffc107, #e0a800); }
.card-staff i { background: linear-gradient(135deg, #17a2b8, #117a8b); }

.feature-card .content {
    display: flex;
    flex-direction: column;
}
.feature-card h5 { font-weight: 600; margin: 0 0 5px 0; }
.feature-card p { margin: 0; font-size: 0.9rem; color: #555; }

.badge-count {
    position: absolute;
    top: 15px; right: 15px;
    background: #ff3b30;
    color: white;
    font-weight: 600;
    font-size: 0.8rem;
    padding: 4px 8px;
    border-radius: 12px;
}

/* Responsive for smaller screens */
@media(max-width:768px){
    .sidebar { width: 70px; }
    .sidebar a span { display:none; }
    .topbar { left:70px; }
    .main-content { margin-left:70px; }
    .feature-card { flex: 0 0 240px; }
}
</style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar" id="sidebar">
    <a href="increasestock"><i class="bi bi-house-door-fill"></i> <span>Medicine Stock </span></a>
    <a href="Testadd"><i class="bi bi-building"></i> <span>Add Test</span></a>
    <a href="ListStaff"><i class="bi bi-people-fill"></i> <span>Staff Approvals</span></a>
    <a href="ViewMedicine"><i class="bi bi-capsule"></i> <span>View Medicines</span></a>
    <a href="ListallStaff"><i class="bi bi-people-fill"></i> <span>All Staff</span></a>
    <a href="listPatient"><i class="bi bi-people-fill"></i> <span>Patients</span></a>
    <a href="Departments"><i class="bi bi-calendar-check-fill"></i> <span>Create Department</span></a>
</div>

<!-- Topbar -->
<div class="topbar" id="topbar">
    <button class="toggle-btn" id="toggleBtn"><i class="bi bi-list"></i></button>
    <form action="logout" method="post">
        <button type="submit" class="logout-btn"><i class="bi bi-box-arrow-right"></i> Logout</button>
    </form>
</div>

<!-- Main Content -->
<div class="main-content" id="mainContent">
    <h2>Admin Dashboard</h2>
    <p>Manage hospital operations efficiently</p>

    <!-- Staff Cards -->
    <div class="category-title">Staff Management</div>
    <div class="card-row">
        <a href="ListStaff" class="feature-card card-permission">
            <i class="bi bi-person-check-fill"></i>
            <div class="content">
                <h5>Pending Approvals</h5>
                <p>Accept or reject staff</p>
            </div>
            <span class="badge-count"><%= request.getAttribute("pendingStaff") != null ? request.getAttribute("pendingStaff") : "0" %></span>
        </a>

        <a href="ListallStaff" class="feature-card card-staff">
            <i class="bi bi-people-fill"></i>
            <div class="content">
                <h5>All Staff</h5>
                <p>View all hospital staff</p>
            </div>
        </a>
    </div>

    <!-- Medicine Cards -->
    <div class="category-title">Medicine Inventory</div>
    <div class="card-row">
        <a href="ViewMedicine" class="feature-card card-medicine">
            <i class="bi bi-capsule"></i>
            <div class="content">
                <h5>Medicines</h5>
                <p>Manage medicine inventory</p>
            </div>
            <span class="badge-count"><%= request.getAttribute("totalMedicines") != null ? request.getAttribute("totalMedicines") : "0" %></span>
        </a>
    </div>

    <!-- Department Cards -->
    <div class="category-title">Departments</div>
    <div class="card-row">
        <a href="manageMember" class="feature-card card-department">
            <i class="bi bi-building"></i>
            <div class="content">
                <h5>Departments</h5>
                <p>Manage departments</p>
            </div>
            <span class="badge-count"><%= request.getAttribute("totalDepartments") != null ? request.getAttribute("totalDepartments") : "0" %></span>
        </a>
    </div>

    <!-- Tests Cards -->
    <div class="category-title">Medical Tests</div>
    <div class="card-row">
        <a href="ViewTest" class="feature-card card-test">
            <i class="bi bi-file-earmark-medical-fill"></i>
            <div class="content">
                <h5>Tests</h5>
                <p>View all tests</p>
            </div>
        </a>
    </div>

    <!-- Schedules Cards -->
    <div class="category-title">Schedules</div>
    <div class="card-row">
        <a href="schedules.jsp" class="feature-card card-schedule">
            <i class="bi bi-calendar-week-fill"></i>
            <div class="content">
                <h5>Schedules</h5>
                <p>Manage schedules</p>
            </div>
            <span class="badge-count"><%= request.getAttribute("totalSchedules") != null ? request.getAttribute("totalSchedules") : "0" %></span>
        </a>
    </div>

</div>

<script>
const sidebar = document.getElementById("sidebar");
const topbar = document.getElementById("topbar");
const mainContent = document.getElementById("mainContent");
const toggleBtn = document.getElementById("toggleBtn");

toggleBtn.addEventListener("click", () => {
    sidebar.classList.toggle("collapsed");
    topbar.classList.toggle("collapsed");
    mainContent.classList.toggle("collapsed");
});
</script>

</body>
</html>
 --%>
 
 
 <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard | Smart Hospital</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: "Poppins", sans-serif;
    background: linear-gradient(135deg, #f5f7fa 0%, #e9ecef 100%);
    color: #333;
    transition: all 0.3s ease;
}

/* ===========================
        SIDEBAR
=========================== */
.sidebar {
    position: fixed;
    top: 0;
    left: 0;
    width: 260px;
    height: 100vh;
    background: linear-gradient(180deg, #6a11cb 0%, #2575fc 100%);
    color: white;
    padding: 25px 0;
    display: flex;
    flex-direction: column;
    gap: 8px;
    transition: width 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    overflow-y: auto;
    z-index: 20;
    box-shadow: 4px 0 20px rgba(0,0,0,0.15);
}

.sidebar-logo {
    padding: 20px 24px;
    text-align: center;
    border-bottom: 1px solid rgba(255,255,255,0.2);
    margin: 0 12px 15px;
    border-radius: 12px;
    font-weight: 700;
    font-size: 1.2rem;
    display: flex;
    align-items: center;
    gap: 12px;
    justify-content: center;
}

.sidebar-logo i {
    font-size: 1.8rem;
}

.sidebar a {
    color: rgba(255,255,255,0.9);
    text-decoration: none;
    padding: 14px 24px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    gap: 14px;
    transition: all 0.3s ease;
    margin: 0 12px;
    font-weight: 500;
}

.sidebar a:hover {
    background: rgba(255,255,255,0.15);
    color: white;
    transform: translateX(5px);
}

.sidebar a i {
    font-size: 1.2rem;
    min-width: 24px;
}

.sidebar.collapsed {
    width: 70px;
}

.sidebar.collapsed .sidebar-logo span {
    display: none;
}

.sidebar.collapsed a span {
    display: none;
}

.sidebar::-webkit-scrollbar {
    width: 6px;
}

.sidebar::-webkit-scrollbar-thumb {
    background: rgba(255,255,255,0.2);
    border-radius: 3px;
}

/* ===========================
        TOPBAR
=========================== */
.topbar {
    position: fixed;
    top: 0;
    left: 260px;
    right: 0;
    height: 70px;
    background: white;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0 30px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    z-index: 15;
    transition: left 0.3s cubic-bezier(0.4, 0, 0.2, 1);
}

.topbar.collapsed {
    left: 70px;
}

.topbar-left {
    display: flex;
    align-items: center;
    gap: 15px;
}

.topbar-right {
    display: flex;
    align-items: center;
    gap: 20px;
}

.toggle-btn {
    background: transparent;
    border: none;
    font-size: 1.5rem;
    color: #6a11cb;
    cursor: pointer;
    transition: all 0.3s ease;
    padding: 8px;
    border-radius: 8px;
}

.toggle-btn:hover {
    background: #f5f7fa;
    transform: rotate(90deg);
}

.logout-btn {
    background: linear-gradient(45deg, #ff416c, #ff4b2b);
    color: white;
    border: none;
    border-radius: 10px;
    padding: 10px 20px;
    font-weight: 600;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    gap: 8px;
    cursor: pointer;
}

.logout-btn:hover {
    transform: scale(1.05);
    box-shadow: 0 5px 15px rgba(255, 65, 108, 0.3);
}

/* ===========================
        MAIN CONTENT
=========================== */
.main-content {
    margin-left: 260px;
    padding: 100px 40px 40px;
    transition: margin-left 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    min-height: 100vh;
}

.main-content.collapsed {
    margin-left: 70px;
}

.header-section {
    margin-bottom: 50px;
    animation: slideDown 0.6s ease;
}

.header-section h2 {
    font-size: 2.2rem;
    font-weight: 700;
    color: #10375c;
    margin-bottom: 8px;
}

.header-section p {
    font-size: 1rem;
    color: #6b7280;
}

/* ===========================
        CATEGORY SECTIONS
=========================== */
.category-section {
    margin-bottom: 45px;
}

.category-title {
    font-size: 1.4rem;
    font-weight: 700;
    color: #10375c;
    margin-bottom: 20px;
    display: flex;
    align-items: center;
    gap: 12px;
    padding-bottom: 12px;
    border-bottom: 2px solid rgba(106, 17, 203, 0.1);
}

.category-title i {
    color: #6a11cb;
    font-size: 1.6rem;
}

.card-row {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
    gap: 24px;
    margin-bottom: 10px;
}

/* ===========================
        FEATURE CARDS
=========================== */
.feature-card {
    position: relative;
    display: flex;
    align-items: center;
    gap: 24px;
    background: white;
    border-radius: 16px;
    padding: 28px;
    text-decoration: none;
    color: #333;
    transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
    box-shadow: 0 10px 30px rgba(0,0,0,0.08);
    border: 2px solid transparent;
    overflow: hidden;
}

.feature-card::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 4px;
    background: linear-gradient(90deg, #6a11cb, #2575fc);
    transform: scaleX(0);
    transform-origin: left;
    transition: transform 0.4s ease;
}

.feature-card:hover::before {
    transform: scaleX(1);
}

.feature-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 20px 40px rgba(0,0,0,0.15);
}

.feature-card-icon {
    width: 80px;
    height: 80px;
    border-radius: 16px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 2.5rem;
    color: white;
    flex-shrink: 0;
    transition: transform 0.3s ease;
}

.feature-card:hover .feature-card-icon {
    transform: scale(1.1) rotate(-5deg);
}

.feature-card-content {
    flex: 1;
    display: flex;
    flex-direction: column;
}

.feature-card h5 {
    font-weight: 700;
    font-size: 1.15rem;
    margin: 0 0 6px 0;
    color: #10375c;
}

.feature-card p {
    margin: 0;
    font-size: 0.95rem;
    color: #6b7280;
}

.badge-count {
    position: absolute;
    top: 20px;
    right: 20px;
    background: linear-gradient(135deg, #ff416c, #ff4b2b);
    color: white;
    font-weight: 700;
    font-size: 1.1rem;
    padding: 8px 14px;
    border-radius: 20px;
    box-shadow: 0 4px 12px rgba(255, 65, 108, 0.3);
}

/* Card Color Variants */
.card-staff { --color: #6a11cb; }
.card-staff .feature-card-icon { background: linear-gradient(135deg, #6a11cb, #2575fc); }

.card-medicine { --color: #ff416c; }
.card-medicine .feature-card-icon { background: linear-gradient(135deg, #ff416c, #ff4b2b); }

.card-department { --color: #2575fc; }
.card-department .feature-card-icon { background: linear-gradient(135deg, #2575fc, #29b6f6); }

.card-test { --color: #28a745; }
.card-test .feature-card-icon { background: linear-gradient(135deg, #28a745, #218838); }

.card-permission { --color: #20c997; }
.card-permission .feature-card-icon { background: linear-gradient(135deg, #20c997, #0f9d7a); }

.card-schedule { --color: #ffc107; }
.card-schedule .feature-card-icon { background: linear-gradient(135deg, #ffc107, #e0a800); }

/* ===========================
        ANIMATIONS
=========================== */
@keyframes slideDown {
    from {
        opacity: 0;
        transform: translateY(-20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes fadeIn {
    from {
        opacity: 0;
    }
    to {
        opacity: 1;
    }
}

/* ===========================
        RESPONSIVE
=========================== */
@media(max-width: 1024px) {
    .main-content {
        padding: 100px 25px 40px;
    }

    .card-row {
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 18px;
    }

    .feature-card {
        padding: 24px;
        gap: 18px;
    }

    .feature-card-icon {
        width: 70px;
        height: 70px;
        font-size: 2rem;
    }
}

@media(max-width: 768px) {
    .sidebar {
        width: 70px;
    }

    .sidebar.collapsed {
        width: 70px;
    }

    .sidebar-logo span {
        display: none;
    }

    .sidebar a span {
        display: none;
    }

    .topbar {
        left: 70px;
        padding: 0 15px;
    }

    .topbar.collapsed {
        left: 70px;
    }

    .main-content {
        margin-left: 70px;
        padding: 100px 15px 40px;
    }

    .main-content.collapsed {
        margin-left: 70px;
    }

    .header-section h2 {
        font-size: 1.6rem;
    }

    .category-title {
        font-size: 1.1rem;
    }

    .card-row {
        grid-template-columns: 1fr;
        gap: 15px;
    }

    .feature-card {
        padding: 20px;
        gap: 16px;
    }

    .feature-card-icon {
        width: 60px;
        height: 60px;
        font-size: 1.8rem;
    }

    .feature-card h5 {
        font-size: 1rem;
    }

    .feature-card p {
        font-size: 0.85rem;
    }

    .badge-count {
        top: 15px;
        right: 15px;
        font-size: 0.9rem;
        padding: 6px 12px;
    }
}

@media(max-width: 480px) {
    .topbar {
        height: 60px;
        padding: 0 12px;
        gap: 10px;
    }

    .logout-btn {
        padding: 8px 14px;
        font-size: 0.85rem;
    }

    .header-section h2 {
        font-size: 1.4rem;
    }

    .feature-card {
        flex-direction: column;
        text-align: center;
    }

    .feature-card-content {
        align-items: center;
    }
}
</style>
</head>
<body>

<!-- =================== SIDEBAR =================== -->
<div class="sidebar" id="sidebar">
    <div class="sidebar-logo">
        <i class="bi bi-hospital"></i>
        <span>Smart Hospital</span>
    </div>

    <a href="increasestock" title="Manage medicine stock">
        <i class="bi bi-capsule"></i> 
        <span>Medicine Stock</span>
    </a>

    <a href="Testadd" title="Add medical tests">
        <i class="bi bi-file-earmark-medical"></i> 
        <span>Add Test</span>
    </a>

    <a href="ListStaff" title="Approve pending staff">
        <i class="bi bi-person-check-fill"></i> 
        <span>Staff Approvals</span>
    </a>

    <a href="ViewMedicine" title="View all medicines">
        <i class="bi bi-capsule-pill"></i> 
        <span>View Medicines</span>
    </a>

    <a href="ListallStaff" title="View all staff members">
        <i class="bi bi-people-fill"></i> 
        <span>All Staff</span>
    </a>

    <a href="listPatient" title="View all patients">
        <i class="bi bi-person-heart"></i> 
        <span>Patients</span>
    </a>

    <a href="Departments" title="Create new department">
        <i class="bi bi-building"></i> 
        <span>Departments</span>
    </a>
</div>

<!-- =================== TOPBAR =================== -->
<div class="topbar" id="topbar">
    <div class="topbar-left">
        <button class="toggle-btn" id="toggleBtn" title="Toggle sidebar">
            <i class="bi bi-list"></i>
        </button>
        <h5 class="mb-0" style="color: #6a11cb; font-weight: 700;">Smart Hospital</h5>
    </div>

    <div class="topbar-right">
        <form action="logout" method="post" class="mb-0">
            <button type="submit" class="logout-btn">
                <i class="bi bi-box-arrow-right"></i> 
                <span>Logout</span>
            </button>
        </form>
    </div>
</div>

<!-- =================== MAIN CONTENT =================== -->
<div class="main-content" id="mainContent">
    
    <div class="header-section">
        <h2>Admin Dashboard</h2>
        <p>Manage hospital operations efficiently and securely</p>
    </div>

    <!-- Staff Management Section -->
    <div class="category-section">
        <div class="category-title">
            <i class="bi bi-people-fill"></i>
            Staff Management
        </div>
        <div class="card-row">
            <a href="ListStaff" class="feature-card card-permission">
                <div class="feature-card-icon">
                    <i class="bi bi-person-check-fill"></i>
                </div>
                <div class="feature-card-content">
                    <h5>Pending Approvals</h5>
                    <p>Accept or reject staff applications</p>
                </div>
                <span class="badge-count"><%= request.getAttribute("pendingStaff") != null ? request.getAttribute("pendingStaff") : "0" %></span>
            </a>

            <a href="ListallStaff" class="feature-card card-staff">
                <div class="feature-card-icon">
                    <i class="bi bi-people-fill"></i>
                </div>
                <div class="feature-card-content">
                    <h5>All Staff</h5>
                    <p>View and manage all staff members</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Medicine Inventory Section -->
    <div class="category-section">
        <div class="category-title">
            <i class="bi bi-capsule"></i>
            Medicine Inventory
        </div>
        <div class="card-row">
            <a href="increasestock" class="feature-card card-schedule">
                <div class="feature-card-icon">
                    <i class="bi bi-plus-square"></i>
                </div>
                <div class="feature-card-content">
                    <h5>Medicine Stock</h5>
                    <p>Increase and manage inventory</p>
                </div>
            </a>

            <a href="ViewMedicine" class="feature-card card-medicine">
                <div class="feature-card-icon">
                    <i class="bi bi-capsule-pill"></i>
                </div>
                <div class="feature-card-content">
                    <h5>View Medicines</h5>
                    <p>Browse all available medicines</p>
                </div>
                <span class="badge-count"><%= request.getAttribute("totalMedicines") != null ? request.getAttribute("totalMedicines") : "0" %></span>
            </a>
        </div>
    </div>

    <!-- Departments Section -->
    <div class="category-section">
        <div class="category-title">
            <i class="bi bi-building"></i>
            Departments
        </div>
        <div class="card-row">
            <a href="Departments" class="feature-card card-department">
                <div class="feature-card-icon">
                    <i class="bi bi-building"></i>
                </div>
                <div class="feature-card-content">
                    <h5>Create Department</h5>
                    <p>Add new departments</p>
                </div>
            </a>

            <a href="manageMember" class="feature-card card-department">
                <div class="feature-card-icon">
                    <i class="bi bi-graph-up"></i>
                </div>
                <div class="feature-card-content">
                    <h5>Manage Departments</h5>
                    <p>Edit and view departments</p>
                </div>
                <span class="badge-count"><%= request.getAttribute("totalDepartments") != null ? request.getAttribute("totalDepartments") : "0" %></span>
            </a>
        </div>
    </div>

    <!-- Medical Tests Section -->
    <div class="category-section">
        <div class="category-title">
            <i class="bi bi-flask"></i>
            Medical Tests
        </div>
        <div class="card-row">
            <a href="Testadd" class="feature-card card-test">
                <div class="feature-card-icon">
                    <i class="bi bi-plus-circle"></i>
                </div>
                <div class="feature-card-content">
                    <h5>Add Test</h5>
                    <p>Create new medical tests</p>
                </div>
            </a>

            <a href="ViewTest" class="feature-card card-test">
                <div class="feature-card-icon">
                    <i class="bi bi-file-earmark-medical"></i>
                </div>
                <div class="feature-card-content">
                    <h5>View Tests</h5>
                    <p>Browse all available tests</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Schedules Section -->
    <div class="category-section">
        <div class="category-title">
            <i class="bi bi-calendar-week"></i>
            Schedules & Calendar
        </div>
        <div class="card-row">
            <a href="schedules.jsp" class="feature-card card-schedule">
                <div class="feature-card-icon">
                    <i class="bi bi-calendar-week-fill"></i>
                </div>
                <div class="feature-card-content">
                    <h5>Manage Schedules</h5>
                    <p>View and organize schedules</p>
                </div>
                <span class="badge-count"><%= request.getAttribute("totalSchedules") != null ? request.getAttribute("totalSchedules") : "0" %></span>
            </a>
        </div>
    </div>

    <!-- Patients Section -->
    <div class="category-section">
        <div class="category-title">
            <i class="bi bi-person-heart"></i>
            Patients
        </div>
        <div class="card-row">
            <a href="listPatient" class="feature-card card-department">
                <div class="feature-card-icon">
                    <i class="bi bi-person-heart"></i>
                </div>
                <div class="feature-card-content">
                    <h5>All Patients</h5>
                    <p>View and manage patient records</p>
                </div>
            </a>
        </div>
    </div>

</div>

<!-- =================== TOGGLE SCRIPT =================== -->
<script>
const sidebar = document.getElementById("sidebar");
const topbar = document.getElementById("topbar");
const mainContent = document.getElementById("mainContent");
const toggleBtn = document.getElementById("toggleBtn");

toggleBtn.addEventListener("click", () => {
    sidebar.classList.toggle("collapsed");
    topbar.classList.toggle("collapsed");
    mainContent.classList.toggle("collapsed");
});
</script>

</body>
</html>