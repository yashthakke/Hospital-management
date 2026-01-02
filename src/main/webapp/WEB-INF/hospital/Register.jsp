<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Smart Hospital Registration</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
body {
    font-family: "Poppins", sans-serif;
    margin: 0;
    padding: 20px;
    min-height: 100vh;
    background: linear-gradient(135deg, #6a11cb, #2575fc);
    display: flex;
    justify-content: center;
    align-items: center;
    transition: all 0.5s ease;
}

@keyframes cardBackgroundShift {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
}

.container-card {
    width: 100%;
    max-width: 1000px;
    border-radius: 20px;
    padding: 40px 35px;
    background: linear-gradient(270deg, #ffffff, #f5f5f5, #f0f0f0);
    background-size: 600% 600%;
    animation: cardBackgroundShift 40s ease infinite;
    box-shadow: 0 8px 30px rgba(0,0,0,0.2);
    transition: transform 0.3s ease;
}

.container-card:hover {
    transform: translateY(-5px);
}

h2,h5 {
    font-weight: 700;
    margin-bottom: 25px;
    text-align: center;
    color: #1e1e2f;
}

.role-btn {
    border-radius: 15px;
    padding: 15px 0;
    text-align: center;
    cursor: pointer;
    font-weight: 600;
    color: #fff;
    transition: all 0.3s ease;
    font-size: 1.1rem;
    box-shadow: 0 3px 10px rgba(0,0,0,0.15);
}

.role-btn[data-role="DOCTOR"] { background: linear-gradient(135deg, #4facfe, #00f2fe); }
.role-btn[data-role="NURSE"] { background: linear-gradient(135deg, #43e97b, #38f9d7); }
.role-btn[data-role="STAFF"] { background: linear-gradient(135deg, #fbc2eb, #a6c1ee); }

.role-btn:hover, .role-btn.active {
    transform: scale(1.05);
    opacity: 0.9;
}

.step {
    display: none;
    border-radius: 15px;
    padding: 25px;
    margin-top: 20px;
    box-shadow: 0 6px 20px rgba(0,0,0,0.08);
    transition: all 0.4s ease, opacity 0.5s ease;
    opacity: 0;
    transform: translateY(20px);
}

@keyframes gradientShift {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
}

#doctorSection {
    background: linear-gradient(270deg, #d0eaff, #a5d8ff, #74c0fc);
    background-size: 600% 600%;
    animation: gradientShift 20s ease infinite;
}

#nurseSection {
    background: linear-gradient(270deg, #b2f2bb, #69db7c, #38c172);
    background-size: 600% 600%;
    animation: gradientShift 20s ease infinite;
}

#staffSection {
    background: linear-gradient(270deg, #ffd7e9, #fbc2eb, #e59be3);
    background-size: 600% 600%;
    animation: gradientShift 20s ease infinite;
}

.step.active {
    display: block;
    opacity: 1;
    transform: translateY(0);
}

.step h5 {
    color: #1e1e2f;
    margin-bottom: 20px;
}

.step .form-control {
    border-radius: 10px;
    padding: 12px;
    border: 1px solid #ddd;
    transition: 0.3s ease;
}
.step .form-control:focus {
    border-color: #4facfe;
    box-shadow: 0 0 8px rgba(79,172,254,0.2);
}

.submit-btn {
    width: 100%;
    background: #1e1e2f;
    color: #fff;
    border:none;
    border-radius: 12px;
    padding: 14px;
    font-size: 1rem;
    font-weight: 600;
    margin-top: 15px;
    transition: all 0.3s ease;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}
.submit-btn:hover {
    transform: scale(1.03);
    opacity: 0.9;
}

.common-user {
    margin-bottom: 25px;
    padding: 20px;
    border-radius: 15px;
    background: #f4f7fa;
    box-shadow: 0 4px 15px rgba(0,0,0,0.05);
}
</style>
</head>

<body>
<div class="container-card">

<h2>Smart Hospital | Registration</h2>

<!-- Role Selection -->
<div class="row g-3 text-center mb-4">
    <div class="col-4"><div class="role-btn" data-role="DOCTOR">Doctor</div></div>
    <div class="col-4"><div class="role-btn" data-role="NURSE">Nurse</div></div>
    <div class="col-4"><div class="role-btn" data-role="STAFF">Staff</div></div>
</div>

<div id="formContent" style="display:none;">
<form action="signup" method="post">

    <input type="hidden" name="role" id="roleField">

    <!-- Common User Fields -->
    <div class="common-user">
        <h5>User Information</h5>
        <div class="row g-2">
            <div class="col-md-6"><input type="text" name="username" class="form-control" placeholder="Username" required></div>
            <div class="col-md-6"><input type="password" name="password" class="form-control" placeholder="Password" required></div>
            <div class="col-md-6"><input type="email" name="email" class="form-control" placeholder="Email" required></div>
            <div class="col-md-6"><input type="text" name="number" class="form-control" placeholder="Phone" required></div>
            <div class="col-md-12"><input type="text" name="address" class="form-control" placeholder="Address" required></div>
        </div>
    </div>

    <!-- Doctor Section -->
    <div id="doctorSection" class="step">
        <h5>Doctor Details</h5>
        <div class="row g-2">
            <div class="col-md-6"><input type="text" name="fullName" class="form-control" placeholder="Full Name" required></div>
            <div class="col-md-6">
                <select name="gender" class="form-control" required>
                    <option value="" disabled selected>Select Gender</option>
                    <option>MALE</option>
                    <option>FEMALE</option>
                    <option>OTHER</option>
                </select>
            </div>
           <div class="mb-3">
                <label>Specialization</label>
                <select name="specialization" class="form-control" required>
                    <option value="">Select Specialization</option>
                    <option value="Cardiology">Cardiology</option>
                    <option value="Neurology">Neurology</option>
                    <option value="Orthopedics">Orthopedics</option>
                    <option value="Pediatrics">Pediatrics</option>
                    <option value="Dermatology">Dermatology</option>
                    <option value="ENT">ENT</option>
                    <option value="OB/GYN">OB/GYN</option>
                    <option value="General">General</option>
                    <option value="Other">Other</option>
                </select>
            </div>
            <div class="col-md-6"><input type="text" name="qualification" class="form-control" placeholder="Qualification" required></div>
            <div class="col-md-6"><input type="text" name="registrationId" class="form-control" placeholder="Registration ID"></div>
            <div class="col-md-6"><input type="date" name="dateOfBirth" class="form-control" placeholder="Date of Birth" required></div>
            <div class="col-md-6"><input type="text" name="shiftTiming" class="form-control" placeholder="Shift Timing"></div>
            <div class="col-md-6"><input type="number" name="experience" class="form-control" placeholder="Experience (years)"></div>
            <div class="col-md-6"><input type="text" name="department" class="form-control" placeholder="Department (optional)" disabled></div>
            <div class="col-md-6"><input type="text" name="availabilityStatus" class="form-control" placeholder="Availability Status"></div>
            <div class="col-md-6"><input type="number" step="0.01" name="consultationFee" class="form-control" placeholder="Consultation Fee"></div>
            <div class="col-md-12"><input type="text" name="languagesSpoken" class="form-control" placeholder="Languages Spoken"></div>
            <div class="col-md-12"><button class="submit-btn">Register Doctor</button></div>
        </div>
    </div>

    <!-- Nurse Section -->
    <div id="nurseSection" class="step">
        <h5>Nurse Details</h5>
        <div class="row g-2">
            <div class="col-md-6"><input type="text" name="fullName" class="form-control" placeholder="Full Name" required></div>
            <div class="col-md-6">
                <select name="gender" class="form-control" required>
                    <option value="" disabled selected>Select Gender</option>
                    <option>MALE</option>
                    <option>FEMALE</option>
                    <option>OTHER</option>
                </select>
            </div>
            <div class="col-md-6">
                <select name="specialization" class="form-control" required>
                    <option value="" disabled selected>Select Specialization</option>
                    <option>GENERAL_NURSE</option>
                    <option>ICU_NURSE</option>
                    <option>PEDIATRIC_NURSE</option>
                    <option>SURGICAL_NURSE</option>
                    <option>EMERGENCY_NURSE</option>
                    <option>PSYCHIATRIC_NURSE</option>
                    <option>OB_GYN_NURSE</option>
                    <option>CARDIAC_NURSE</option>
                    <option>NEPHROLOGY_NURSE</option>
                    <option>ORTHOPEDIC_NURSE</option>
                    <option>COMMUNITY_HEALTH_NURSE</option>
                    <option>ANESTHESIA_ASSISTANT</option>
                    <option>OTHER</option>
                </select>
            </div>
            <div class="col-md-6"><input type="text" name="department" class="form-control" placeholder="Department (optional)" disabled></div>
            <div class="col-md-6"><input type="text" name="shiftTiming" class="form-control" placeholder="Shift Timing" required></div>
            <div class="col-md-6"><input type="number" name="experience" class="form-control" placeholder="Experience (years)" required></div>
            <div class="col-md-6"><input type="text" name="qualification" class="form-control" placeholder="Qualification"></div>
            <div class="col-md-6"><input type="text" name="nurseId" class="form-control" placeholder="Nurse ID"></div>
            <div class="col-md-6"><input type="text" name="languagesSpoken" class="form-control" placeholder="Languages Spoken"></div>
            <div class="col-md-6"><input type="text" name="emergencyContact" class="form-control" placeholder="Emergency Contact"></div>
            <div class="col-md-12"><button class="submit-btn">Register Nurse</button></div>
        </div>
    </div>

    <!-- Staff Section -->
    <div id="staffSection" class="step">
        <h5>Staff Details</h5>
        <div class="row g-2">
            <div class="col-md-6"><input type="text" name="fullName" class="form-control" placeholder="Full Name" required></div>
            <div class="col-md-6"><input type="text" name="jobTitle" class="form-control" placeholder="Job Title" required></div>
            <div class="col-md-6"><input type="text" name="shiftTiming" class="form-control" placeholder="Shift Timing" required></div>
            <div class="col-md-12"><button class="submit-btn">Register Staff</button></div>
        </div>
    </div>

</form>
</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
document.querySelectorAll(".role-btn").forEach(btn => {
    btn.addEventListener("click", () => {
        document.getElementById("formContent").style.display = "block";
        const role = btn.getAttribute("data-role");
        document.getElementById("roleField").value = role;

        document.querySelectorAll(".role-btn").forEach(b => b.classList.remove("active"));
        btn.classList.add("active");

        document.querySelectorAll(".step").forEach(s => {
            s.classList.remove("active");
            s.querySelectorAll('input, select, textarea').forEach(el => el.setAttribute('disabled', true));
        });

        const section = document.getElementById(role.toLowerCase() + "Section");
        if(section) {
            section.classList.add("active");
            section.querySelectorAll('input, select, textarea').forEach(el => el.removeAttribute('disabled'));
        }
    });
});
</script>

</body>
</html>
