<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    java.time.LocalDate today = java.time.LocalDate.now();
    request.setAttribute("today", today);
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Schedule Follow-Up</title>

<!-- Fonts & Icons -->
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

/* ===== Loader Animation ===== */
#loader {
    position: fixed;
    inset: 0;
    background: #e1f5fe;
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 9999;
}
.wave-container {
    width: 200px;
    height: 200px;
    position: relative;
}
.wave {
    position: absolute;
    inset: 0;
    border-radius: 50%;
    background: #03a9f4;
    opacity: 0.4;
    animation: wave 1.8s infinite ease-in-out;
}
.wave:nth-child(2){ animation-delay: .4s; background:#0288d1; }
.wave:nth-child(3){ animation-delay: .8s; background:#4fc3f7; }

@keyframes wave {
    0%,100% { transform: scale(1); }
    50% { transform: scale(1.15); }
}

/* ===== Base ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Roboto', sans-serif;
}
body {
    background: linear-gradient(135deg,#e0f7fa,#e1f5fe);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* ===== Card Animation ===== */
.card {
    background: #fff;
    padding: 45px 40px;
    border-radius: 20px;
    box-shadow: 0 20px 60px rgba(0,0,0,.1);
    width: 620px;
    max-width: 100%;
    display: none;
    animation: fadeSlide .8s ease forwards;
    position: relative;
}
@keyframes fadeSlide {
    from { opacity: 0; transform: translateY(50px); }
    to { opacity: 1; transform: translateY(0); }
}

/* ===== Headings ===== */
h1 {
    text-align: center;
    color: #0288d1;
    margin-bottom: 30px;
}

/* ===== Patient Info ===== */
.patient-info {
    background: #e3f2fd;
    border-radius: 14px;
    padding: 20px 25px;
    margin-bottom: 30px;
    box-shadow: 0 8px 20px rgba(0,0,0,.08);
}
.patient-info h3 {
    color: #0d47a1;
    margin-bottom: 15px;
}
.info-row {
    display: flex;
    justify-content: space-between;
    padding: 6px 0;
}
.label { font-weight: 600; color:#37474f; }
.value { font-weight: 500; color:#01579b; }

/* ===== Form ===== */
.form-group {
    position: relative;
    margin-bottom: 26px;
}
.form-group input,
.form-group textarea,
.form-group select {
    width: 100%;
    padding: 18px 18px 18px 50px;
    border-radius: 12px;
    border: 1px solid #ccc;
    font-size: 15px;
    transition: .4s;
}
.form-group label {
    position: absolute;
    top: -12px;
    left: 45px;
    background: #fff;
    padding: 0 6px;
    font-size: 12px;
    color: #0288d1;
}
.form-group i {
    position: absolute;
    left: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: #0288d1;
    transition: .3s;
}
.form-group input:focus ~ i,
.form-group textarea:focus ~ i,
.form-group select:focus ~ i {
    transform: translateY(-50%) scale(1.25) rotate(-10deg);
}
.form-group input:focus,
.form-group textarea:focus,
.form-group select:focus {
    outline: none;
    border-image: linear-gradient(45deg,#03a9f4,#0288d1) 1;
    box-shadow: 0 0 12px rgba(2,136,209,.35);
}

/* ===== Button ===== */
button {
    width: 100%;
    padding: 18px;
    background: linear-gradient(135deg,#0288d1,#03a9f4);
    border: none;
    border-radius: 12px;
    color: #fff;
    font-size: 17px;
    cursor: pointer;
    transition: .4s;
}
button:hover {
    transform: translateY(-3px) scale(1.02);
    box-shadow: 0 10px 25px rgba(2,136,209,.4);
}

</style>
</head>

<body>

<!-- ===== Loader ===== -->
<div id="loader">
    <div class="wave-container">
        <div class="wave"></div>
        <div class="wave"></div>
        <div class="wave"></div>
    </div>
</div>

<!-- ===== Card ===== -->
<div class="card">

<h1>Schedule Follow-Up</h1>

<!-- Patient Details -->
<div class="patient-info">
    <h3><i class="fa-solid fa-user"></i> Patient Details</h3>
    <div class="info-row">
        <span class="label">Name</span>
        <span class="value">${appointment.patient.fullName}</span>
    </div>
    <div class="info-row">
        <span class="label">Email</span>
        <span class="value">${appointment.patient.email}</span>
    </div>
    <div class="info-row">
        <span class="label">Last Visit</span>
        <span class="value">${appointment.requestDate}</span>
    </div>
</div>

<form action="saveFollowUp" method="post">

    <!-- Hidden IDs -->
    <input type="hidden" name="appointmentId" value="${appointment.appointmentId}">
    <input type="hidden" name="patientId" value="${appointment.patient.patientId}">
    <input type="hidden" name="doctorId" value="${appointment.doctor.doctorId}">

    <div class="form-group">
        <input type="date" name="followupDate" min="${today}" required>
        <label>Follow-up Date</label>
        <i class="fa-solid fa-calendar-days"></i>
    </div>

    <div class="form-group">
        <input type="time" name="followupTime" required>
        <label>Follow-up Time</label>
        <i class="fa-solid fa-clock"></i>
    </div>

    <div class="form-group">
        <input type="text" name="reason" required>
        <label>Reason</label>
        <i class="fa-solid fa-clipboard"></i>
    </div>

    <div class="form-group">
        <textarea name="notes" rows="4"></textarea>
        <label>Notes</label>
        <i class="fa-solid fa-note-sticky"></i>
    </div>

    <div class="form-group">
        <select name="status">
            <option value="Scheduled" selected>Scheduled</option>
            <option value="Completed">Completed</option>
            <option value="Cancelled">Cancelled</option>
        </select>
        <label>Status</label>
        <i class="fa-solid fa-circle-check"></i>
    </div>

    <button type="submit">
        <i class="fa-solid fa-save"></i> Save Follow-Up
    </button>

</form>
</div>

<script>
window.addEventListener("load", () => {
    setTimeout(() => {
        document.getElementById("loader").style.display = "none";
        document.querySelector(".card").style.display = "block";
    }, 1200);
});
</script>

</body>
</html>
