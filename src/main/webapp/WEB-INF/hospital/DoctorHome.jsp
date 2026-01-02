<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Doctor Dashboard | Smart Hospital</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
/* =====================================================
   BASE
===================================================== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: "Poppins", sans-serif;
    background: #f4f6fb;
    transition: background 0.4s, color 0.4s;
}

/* =====================================================
   SIDEBAR
===================================================== */
.sidebar {
    position: fixed;
    top: 0;
    left: 0;
    width: 260px;
    height: 100vh;
    background: linear-gradient(180deg, #4f46e5 0%, #2563eb 100%);
    color: white;
    padding-top: 25px;
    display: flex;
    flex-direction: column;
    gap: 10px;
    box-shadow: 4px 0 20px rgba(0,0,0,0.15);
    overflow-y: auto;
    z-index: 20;
}

.sidebar-logo {
    padding: 20px 24px;
    text-align: center;
    border-bottom: 1px solid rgba(255,255,255,0.2);
    margin-bottom: 20px;
    font-weight: 700;
    font-size: 1.3rem;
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
    font-weight: 500;
    transition: all 0.3s ease;
    margin: 0 12px;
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

/* =====================================================
   TOPBAR
===================================================== */
.topbar {
    position: fixed;
    top: 0;
    left: 260px;
    right: 0;
    height: 70px;
    background: #ffffff;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0 30px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    z-index: 15;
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

/* =====================================================
   THEME TOGGLE
===================================================== */
.theme-toggle {
    display: flex;
    align-items: center;
    gap: 10px;
    background: #f0f2ff;
    padding: 8px 16px;
    border-radius: 12px;
    font-weight: 600;
    color: #4f46e5;
}

.theme-toggle select {
    border: none;
    background: transparent;
    font-weight: 600;
    outline: none;
    cursor: pointer;
    color: #4f46e5;
}

.theme-toggle i {
    font-size: 1.1rem;
}

/* =====================================================
   LOGOUT
===================================================== */
.logout-btn {
    background: linear-gradient(45deg, #ef4444, #dc2626);
    color: white;
    border: none;
    border-radius: 12px;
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
    box-shadow: 0 5px 15px rgba(239, 68, 68, 0.3);
}

.logout-btn i {
    font-size: 1rem;
}

/* =====================================================
   MAIN CONTENT
===================================================== */
.main-content {
    margin-left: 260px;
    padding: 100px 40px 40px;
}

/* =====================================================
   PROFILE CARD
===================================================== */
.profile-card {
    display: flex;
    align-items: center;
    gap: 25px;
    background: linear-gradient(135deg, #4f46e5 0%, #2563eb 100%);
    color: white;
    border-radius: 20px;
    padding: 30px 35px;
    box-shadow: 0 20px 40px rgba(79, 70, 229, 0.25);
    margin-bottom: 50px;
    animation: slideDown 0.6s ease;
}

.profile-card img {
    width: 95px;
    height: 95px;
    border-radius: 50%;
    border: 4px solid white;
    object-fit: cover;
}

.profile-info h2 {
    font-size: 1.8rem;
    font-weight: 700;
    margin-bottom: 5px;
}

.profile-info p {
    font-size: 1rem;
    opacity: 0.95;
    margin: 0;
}

/* =====================================================
   DASHBOARD CARDS
===================================================== */
.card-section-title {
    font-size: 1.5rem;
    font-weight: 700;
    color: #111827;
    margin-bottom: 30px;
    display: flex;
    align-items: center;
    gap: 12px;
}

.card-section-title i {
    color: #4f46e5;
    font-size: 1.8rem;
}

.card-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 25px;
    margin-bottom: 40px;
}

.feature-card {
    background: white;
    border-radius: 18px;
    padding: 32px 28px;
    text-align: center;
    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
    transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
    text-decoration: none;
    color: #111827;
    border: 2px solid transparent;
    position: relative;
    overflow: hidden;
}

.feature-card::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 4px;
    background: linear-gradient(90deg, #4f46e5, #2563eb);
    transform: scaleX(0);
    transform-origin: left;
    transition: transform 0.4s ease;
}

.feature-card:hover::before {
    transform: scaleX(1);
}

.feature-card i {
    font-size: 3.5rem;
    margin-bottom: 18px;
    display: block;
    transition: transform 0.4s ease;
}

.feature-card h5 {
    font-size: 1.25rem;
    font-weight: 700;
    margin-bottom: 10px;
    color: #111827;
}

.feature-card p {
    font-size: 0.95rem;
    color: #6b7280;
    margin: 0;
}

.feature-card:hover {
    transform: translateY(-12px);
    box-shadow: 0 20px 40px rgba(0,0,0,0.12);
}

.feature-card:hover i {
    transform: scale(1.1) rotate(5deg);
}

/* Card Colors */
.card-schedule {
    --color: #facc15;
    --color-light: #fef3c7;
}

.card-schedule i {
    color: #facc15;
}

.card-schedule:hover {
    background: linear-gradient(135deg, #fef3c7, #fde68a);
    color: #92400e;
}

.card-view-schedule {
    --color: #6366f1;
    --color-light: #e0e7ff;
}

.card-view-schedule i {
    color: #6366f1;
}

.card-view-schedule:hover {
    background: linear-gradient(135deg, #e0e7ff, #c7d2fe);
    color: #3730a3;
}

.card-appointments {
    --color: #22c55e;
    --color-light: #dcfce7;
}

.card-appointments i {
    color: #22c55e;
}

.card-appointments:hover {
    background: linear-gradient(135deg, #dcfce7, #bbf7d0);
    color: #166534;
}

.card-reports {
    --color: #06b6d4;
    --color-light: #cffafe;
}

.card-reports i {
    color: #06b6d4;
}

.card-reports:hover {
    background: linear-gradient(135deg, #cffafe, #a5f3fc);
    color: #164e63;
}

.card-followup {
    --color: #ec4899;
    --color-light: #fce7f3;
}

.card-followup i {
    color: #ec4899;
}

.card-followup:hover {
    background: linear-gradient(135deg, #fce7f3, #fbcfe8);
    color: #831843;
}

/* =====================================================
   DARK MODE
===================================================== */
body.dark {
    background: linear-gradient(135deg, #020617, #0f172a);
    color: #e5e7eb;
}

body.dark .topbar,
body.dark .feature-card {
    background: #1e293b;
    color: #e5e7eb;
}

body.dark .feature-card h5 {
    color: #e5e7eb;
}

body.dark .feature-card p {
    color: #cbd5e1;
}

body.dark .sidebar {
    background: linear-gradient(180deg, #020617, #0f172a);
}

body.dark .card-section-title {
    color: #e5e7eb;
}

/* =====================================================
   RESPONSIVE
===================================================== */
@media(max-width: 1024px) {
    .main-content {
        padding: 100px 25px 40px;
    }

    .card-grid {
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 20px;
    }
}

@media(max-width: 768px) {
    .sidebar {
        width: 70px;
        padding-top: 15px;
        gap: 5px;
    }

    .sidebar-logo {
        flex-direction: column;
        padding: 15px 0;
        margin-bottom: 15px;
        font-size: 0.8rem;
        gap: 5px;
    }

    .sidebar span {
        display: none;
    }

    .sidebar a {
        padding: 14px 0;
        justify-content: center;
        margin: 0;
    }

    .topbar {
        left: 70px;
        padding: 0 15px;
    }

    .main-content {
        margin-left: 70px;
        padding: 100px 15px 40px;
    }

    .profile-card {
        flex-direction: column;
        text-align: center;
        padding: 25px 20px;
    }

    .profile-card img {
        width: 80px;
        height: 80px;
    }

    .card-grid {
        grid-template-columns: 1fr;
    }

    .card-section-title {
        font-size: 1.2rem;
    }
}

@media(max-width: 480px) {
    .topbar-right {
        gap: 10px;
    }

    .theme-toggle {
        padding: 6px 12px;
        font-size: 0.85rem;
    }

    .logout-btn {
        padding: 8px 16px;
        font-size: 0.85rem;
    }

    .feature-card {
        padding: 24px 20px;
    }

    .feature-card i {
        font-size: 2.5rem;
    }

    .feature-card h5 {
        font-size: 1.1rem;
    }
}

/* =====================================================
   ANIMATIONS
===================================================== */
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

</style>
</head>

<body>

<!-- =================== SIDEBAR =================== -->
<div class="sidebar">
    <div class="sidebar-logo">
        <i class="bi bi-hospital"></i>
        <span>Smart Hospital</span>
    </div>
    
    <a href="#" title="Dashboard">
        <i class="bi bi-speedometer2"></i>
        <span>Dashboard</span>
    </a>
    
    <a href="Scedules" title="Manage your schedule">
        <i class="bi bi-calendar-plus"></i>
        <span>Manage Schedule</span>
    </a>
    
    <a href="doctorSchedule" title="View your calendar">
        <i class="bi bi-calendar3"></i>
        <span>View Schedule</span>
    </a>
    
    <a href="doctorviewreport" title="View reports">
        <i class="bi bi-file-earmark-medical"></i>
        <span>Reports</span>
    </a>
    
    <a href="viewpatient" title="View appointments">
        <i class="bi bi-calendar-event"></i>
        <span>Appointments</span>
    </a>
    
    <a href="viewfollow" title="Follow-up history">
        <i class="bi bi-hourglass-bottom"></i>
        <span>Follow-Ups</span>
    </a>
</div>

<!-- =================== TOPBAR =================== -->
<div class="topbar">
    <div class="topbar-left">
        <h5 class="mb-0" style="color: #4f46e5; font-weight: 700;">Smart Hospital</h5>
    </div>
    
    <div class="topbar-right">
        <div class="theme-toggle">
            <i class="bi bi-moon-stars-fill"></i>
            <select id="themeMode">
                <option value="auto">Auto</option>
                <option value="light">Light</option>
                <option value="dark">Dark</option>
            </select>
        </div>

        <form action="/logout" method="post" class="mb-0">
            <button type="submit" class="logout-btn">
                <i class="bi bi-box-arrow-right"></i> 
                <span>Logout</span>
            </button>
        </form>
    </div>
</div>

<!-- =================== MAIN =================== -->
<div class="main-content">

    <div class="profile-card">
        <img src="https://via.placeholder.com/95" alt="Doctor Profile">
        <div class="profile-info">
            <h2>Dr. ${fullName}</h2>
            <p>Welcome back to your dashboard</p>
        </div>
    </div>

    <div class="card-section-title">
        <i class="bi bi-lightning-fill"></i>
        Quick Actions
    </div>

    <div class="card-grid">

        <a href="Scedules" class="feature-card card-schedule">
            <i class="bi bi-calendar-plus"></i>
            <h5>Manage Schedule</h5>
            <p>Create & update availability</p>
        </a>

        <a href="doctorSchedule" class="feature-card card-view-schedule">
            <i class="bi bi-calendar3"></i>
            <h5>View Schedule</h5>
            <p>Weekly calendar view</p>
        </a>

        <a href="doctorAppointment" class="feature-card card-appointments">
            <i class="bi bi-calendar-event"></i>
            <h5>Appointments</h5>
            <p>Upcoming patient visits</p>
        </a>

        <a href="viewpatient" class="feature-card card-reports">
            <i class="bi bi-file-earmark-medical"></i>
            <h5>Patient Reports</h5>
            <p>Patient history & notes</p>
        </a>

        <a href="upcomingFollowup" class="feature-card card-followup">
            <i class="bi bi-hourglass-bottom"></i>
            <h5>Follow-Ups</h5>
            <p>Scheduled follow-ups</p>
        </a>

    </div>

</div>

<!-- =================== THEME SCRIPT =================== -->
<script>
const modeSelect = document.getElementById("themeMode");

function applyTheme(mode) {
    document.body.classList.remove("dark");
    if (mode === "dark") document.body.classList.add("dark");
    if (mode === "auto") {
        const hour = new Date().getHours();
        if (hour >= 19 || hour < 6) document.body.classList.add("dark");
    }
}

const savedMode = localStorage.getItem("themeMode") || "auto";
modeSelect.value = savedMode;
applyTheme(savedMode);

modeSelect.addEventListener("change", () => {
    localStorage.setItem("themeMode", modeSelect.value);
    applyTheme(modeSelect.value);
});
</script>

</body>
</html>