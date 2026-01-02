<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add Schedule | Smart Hospital</title>

<!-- Bootstrap & Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">

<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #6a11cb, #2575fc);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: flex-start;
    padding: 40px 20px;
}

.container-card {
    background: #fff;
    border-radius: 20px;
    max-width: 900px;
    width: 100%;
    padding: 40px;
    box-shadow: 0 20px 40px rgba(0,0,0,0.25);
}

h2 {
    color: #6a11cb;
    font-weight: 800;
    text-align: center;
    margin-bottom: 40px;
}

.schedule-row {
    border-radius: 15px;
    padding: 25px;
    background: #f8f9ff;
    margin-bottom: 20px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.08);
}

.form-select, .form-control {
    border-radius: 10px;
    padding: 12px 15px;
    border: 1px solid #ddd;
    font-size: 0.95rem;
    transition: all 0.3s ease;
}
.form-select:focus, .form-control:focus {
    outline: none;
    border-color: #6a11cb;
    box-shadow: 0 0 8px rgba(106, 17, 203, 0.2);
}

.add-btn, .submit-btn {
    width: 100%;
    font-weight: 600;
    border-radius: 12px;
    padding: 12px;
    font-size: 1rem;
    transition: all 0.3s ease;
    cursor: pointer;
}

.add-btn {
    background: linear-gradient(45deg, #6a11cb, #2575fc);
    color: white;
    margin-top: 15px;
}
.add-btn:hover { transform: scale(1.05); opacity: 0.9; }

.submit-btn {
    background: #28a745;
    color: white;
    margin-top: 15px;
}
.submit-btn:hover { transform: scale(1.05); opacity: 0.9; }

@media (max-width: 576px) {
    .col-md-4, .col-md-6 { flex: 0 0 100%; max-width: 100%; }
}
</style>
</head>
<body>

<div class="container-card">
    <h2>Manage Your Schedule</h2>

    <div id="scheduleContainer">

        <!-- Initial Schedule Row -->
        <div class="schedule-row" data-index="0">
            <form action="saveSchedule" method="post" class="scheduleForm">
                <div class="row g-3">

                    <div class="col-md-4">
                        <label class="form-label">Date</label>
                        <input type="text" class="form-control datepicker" name="scheduleDate" placeholder="Select Date" required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Start Time</label>
                        <input type="text" class="form-control timepicker" name="startTime" placeholder="Start Time" required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">End Time</label>
                        <input type="text" class="form-control timepicker" name="endTime" placeholder="End Time" required>
                    </div>

                    <div class="col-md-6 mt-3">
                        <label class="form-label">Max Patients</label>
                        <input type="number" class="form-control" name="maxPatients" min="1" placeholder="Max Patients" required>
                    </div>

                    <div class="col-md-6 mt-3">
                        <label class="form-label">Availability</label>
                        <select class="form-select" name="availableStatus" required>
                            <option value="" hidden>Select Status</option>
                            <option value="true">Available</option>
                            <option value="false">Not Available</option>
                        </select>
                    </div>

                    <div class="col-12">
                        <button type="submit" class="submit-btn">Save Schedule</button>
                    </div>

                </div>
            </form>
        </div>

    </div>

    <button type="button" id="addSchedule" class="add-btn">+ Add Another Time Slot</button>
</div>

<script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
<script>
function initFlatpickr(container) {
    flatpickr(container.querySelectorAll(".timepicker"), {
        enableTime: true,
        noCalendar: true,
        dateFormat: "H:i",
        time_24hr: true,
        minuteIncrement: 5
    });

    flatpickr(container.querySelectorAll(".datepicker"), {
        dateFormat: "Y-m-d",  // ISO format for Spring LocalDate
        minDate: "today"
    });
}

// Initialize Flatpickr for the first row
initFlatpickr(document.getElementById("scheduleContainer"));

// Add new schedule row dynamically
document.getElementById("addSchedule").addEventListener("click", function() {
    const container = document.getElementById("scheduleContainer");
    const template = container.children[0].cloneNode(true);

    // Clear input values
    template.querySelectorAll("input, select").forEach(el => el.value = "");

    container.appendChild(template);

    // Initialize Flatpickr for the new row
    initFlatpickr(template);
});
</script>

</body>
</html>
