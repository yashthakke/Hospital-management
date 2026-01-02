<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<html>
<head>
    <title>Edit Appointment</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { box-sizing:border-box; margin:0; padding:0; font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background:#f0f2f5; padding:20px; }

        .container { max-width:950px; margin:auto; background:#fff; border-radius:20px; padding:45px; box-shadow:0 15px 40px rgba(0,0,0,0.08); position:relative; overflow:hidden; }
        .container::before { content:''; position:absolute; top:-50%; right:-50%; width:300px; height:300px; background:linear-gradient(135deg, rgba(75,108,183,0.05), rgba(24,40,72,0.05)); border-radius:50%; z-index:0; }
        .container>* { position:relative; z-index:1; }
        
        h2 { text-align:center; color:#1f4e79; margin-bottom:35px; font-size:32px; font-weight:700; display:flex; align-items:center; justify-content:center; gap:12px; }
        h2 i { font-size:28px; }
        
        label { display:block; margin-top:20px; font-weight:600; color:#333; font-size:14px; display:flex; align-items:center; gap:8px; }
        label i { color:#4b6cb7; font-size:16px; }
        
        input, select, textarea { width:100%; padding:14px 16px; margin-top:8px; border-radius:12px; border:2px solid #e0e0e0; font-size:15px; transition:all 0.3s ease; background:#fafafa; }
        input:focus, select:focus, textarea:focus { border-color:#4b6cb7; box-shadow:0 0 0 3px rgba(75,108,183,0.1); outline:none; background:#fff; }
        input:disabled { background:#f5f5f5; color:#888; cursor:not-allowed; }
        textarea { resize:vertical; min-height:100px; font-family:inherit; }

        /* Button */
        .btn { display:inline-flex; align-items:center; justify-content:center; gap:8px; padding:14px 24px; margin-top:20px; margin-right:10px; background:linear-gradient(90deg,#4b6cb7,#182848); color:#fff; border:none; border-radius:12px; cursor:pointer; font-weight:600; font-size:15px; transition:all 0.3s ease; box-shadow:0 4px 12px rgba(75,108,183,0.3); }
        .btn:hover { opacity:0.9; transform:translateY(-2px); box-shadow:0 6px 16px rgba(75,108,183,0.4); }
        .btn:active { transform:translateY(0); }
        .btn i { font-size:16px; }

        /* Checkbox group */
        .checkbox-group { display:flex; flex-wrap:wrap; gap:14px; margin-top:12px; }
        .checkbox-item { background:#f8f9fa; padding:14px 18px; border-radius:14px; display:flex; align-items:center; cursor:pointer; transition:all 0.3s ease; box-shadow:0 2px 8px rgba(0,0,0,0.06); border:2px solid transparent; }
        .checkbox-item:hover { background:#e8f0fe; transform:translateY(-2px); box-shadow:0 4px 12px rgba(0,0,0,0.1); border-color:#4b6cb7; }
        .checkbox-item input { margin-right:10px; width:18px; height:18px; cursor:pointer; }
        .medicineQuantity { width:70px; margin-left:10px; padding:6px 8px; border-radius:8px; border:2px solid #e0e0e0; }

        /* Modals */
        .modal { display:none; position:fixed; z-index:1000; left:0; top:0; width:100%; height:100%; background:rgba(31,78,121,0.15); align-items:center; justify-content:center; padding:20px; backdrop-filter:blur(8px); }
        .modal.show { display:flex; animation:fadeIn 0.4s ease; }
        @keyframes fadeIn { from { opacity:0; } to { opacity:1; } }
        
        .modal-content { background:#ffffff; width:90%; max-width:950px; border-radius:24px; padding:0; position:relative; box-shadow:0 20px 60px rgba(31,78,121,0.15); max-height:90vh; overflow:hidden; animation:slideUp 0.4s ease; border:1px solid rgba(75,108,183,0.1); }
        @keyframes slideUp { from { transform:translateY(40px) scale(0.95); opacity:0; } to { transform:translateY(0) scale(1); opacity:1; } }
        
        .modal-header { background:linear-gradient(135deg, #4b6cb7 0%, #3a5898 100%); padding:25px 40px; border-radius:24px 24px 0 0; position:relative; }
        .modal-header h3 { color:#ffffff; margin:0; font-size:26px; font-weight:700; display:flex; align-items:center; gap:12px; text-shadow:0 2px 4px rgba(0,0,0,0.1); }
        .modal-header h3 i { font-size:24px; }
        
        .modal-body { padding:35px 40px; max-height:calc(90vh - 100px); overflow-y:auto; background:#fafbff; }
        
        .close { position:absolute; top:50%; right:30px; transform:translateY(-50%); font-size:24px; color:#ffffff; cursor:pointer; transition:all 0.3s ease; width:40px; height:40px; display:flex; align-items:center; justify-content:center; border-radius:50%; background:rgba(255,255,255,0.2); }
        .close:hover { background:rgba(255,255,255,0.3); transform:translateY(-50%) rotate(90deg); }

        /* Overview styling */
        .overview-section { background:#ffffff; border-radius:16px; padding:25px; margin-bottom:25px; box-shadow:0 2px 12px rgba(75,108,183,0.08); border:1px solid #e8f0fe; }
        .overview-section:last-child { margin-bottom:0; }
        
        h3 { color:#1f4e79; margin-bottom:25px; font-size:28px; text-align:center; font-weight:700; display:flex; align-items:center; justify-content:center; gap:10px; }
        h3 i { font-size:24px; }
        h4 { margin:0 0 18px 0; color:#2d4a6f; font-size:18px; font-weight:700; display:flex; align-items:center; gap:10px; padding-bottom:12px; border-bottom:3px solid #4b6cb7; letter-spacing:0.3px; }
        h4 i { font-size:18px; color:#4b6cb7; }
        
        .badges-container { margin:15px 0; padding:12px; background:#f8f9ff; border-radius:12px; min-height:50px; display:flex; flex-wrap:wrap; gap:8px; align-items:center; }
        .empty-state { color:#888; font-style:italic; font-size:14px; }
        
        table { width:100%; border-collapse:separate; border-spacing:0; margin-top:15px; background:#ffffff; border-radius:12px; overflow:hidden; box-shadow:0 2px 8px rgba(75,108,183,0.06); border:1px solid #e8f0fe; }
        th, td { padding:16px 18px; text-align:left; font-size:14px; border-bottom:1px solid #f0f0f0; }
        th { background:linear-gradient(135deg, #4b6cb7 0%, #3a5898 100%); color:#ffffff; font-weight:700; text-transform:uppercase; font-size:12px; letter-spacing:1px; }
        .overview-meds th { background:linear-gradient(135deg, #ff8c42 0%, #ff6b35 100%); }
        tbody tr { transition:all 0.2s ease; }
        tbody tr:last-child td { border-bottom:none; }
        tbody tr:hover { background:#f8f9ff; transform:scale(1.01); box-shadow:0 2px 8px rgba(75,108,183,0.1); }
        td:last-child { font-weight:700; color:#1f4e79; }
        
        .badge { display:inline-flex; align-items:center; gap:8px; padding:10px 16px; border-radius:24px; font-weight:600; font-size:13px; color:#ffffff; box-shadow:0 3px 8px rgba(0,0,0,0.15); transition:all 0.2s ease; }
        .badge:hover { transform:translateY(-2px); box-shadow:0 5px 12px rgba(0,0,0,0.2); }
        .badge i { font-size:13px; }
        .badge-test { background:linear-gradient(135deg, #667eea 0%, #4b6cb7 100%); }
        .badge-med { background:linear-gradient(135deg, #f093fb 0%, #f5576c 100%); }
        
        .total-summary { background:linear-gradient(135deg, #e8f5e9 0%, #f1f8f4 100%); padding:25px; border-radius:16px; margin-top:20px; border:2px solid #81c784; }
        .total-summary p { display:flex; align-items:center; gap:12px; margin:10px 0; font-size:16px; color:#2d4a6f; }
        .total-summary p i { color:#4b6cb7; font-size:18px; }
        .total-summary .grand-total { font-size:24px; font-weight:700; color:#1f4e79; padding:15px; background:#ffffff; border-radius:12px; margin-top:15px; box-shadow:0 2px 8px rgba(75,108,183,0.1); }
        .total-summary .grand-total i { font-size:22px; color:#4caf50; }
        
        .payment-section { margin-top:20px; }
        .payment-section label { margin-top:0; font-size:15px; }
        
        .total-cost { margin-top:20px; font-weight:700; font-size:22px; text-align:right; color:#1f4e79; display:flex; align-items:center; justify-content:flex-end; gap:10px; padding:15px; background:linear-gradient(135deg, #e8f0fe, #f0f7ff); border-radius:12px; }
        .total-cost i { font-size:20px; }

        /* Dropdown improvement */
        select { appearance:none; -webkit-appearance:none; -moz-appearance:none; background:#fafafa url('data:image/svg+xml;utf8,<svg fill="%23333" height="12" viewBox="0 0 24 24" width="12" xmlns="http://www.w3.org/2000/svg"><path d="M7 10l5 5 5-5z"/></svg>') no-repeat right 16px center; background-size:12px; padding-right:40px; }

        /* Loading animation */
        .loading-overlay { display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(255,255,255,0.95); z-index:9999; align-items:center; justify-content:center; }
        .loading-overlay.show { display:flex; }
        .spinner { width:60px; height:60px; border:5px solid #f0f2f5; border-top:5px solid #4b6cb7; border-radius:50%; animation:spin 0.8s linear infinite; }
        @keyframes spin { 0% { transform:rotate(0deg); } 100% { transform:rotate(360deg); } }
        
        .loading-text { position:absolute; margin-top:90px; color:#4b6cb7; font-weight:600; font-size:16px; }

        /* Section headers */
        .section-header { margin-top:30px; padding:12px 16px; background:linear-gradient(135deg, #e8f0fe, #f0f7ff); border-radius:12px; display:flex; align-items:center; gap:10px; color:#1f4e79; font-weight:600; font-size:16px; }
        .section-header i { font-size:18px; }

        /* Form section */
        .form-section { background:#fafafa; padding:20px; border-radius:12px; margin-top:15px; }

        @media(max-width:600px){
            .container { padding:25px; }
            .checkbox-group { flex-direction:column; }
            .modal-content { padding:25px; }
            h2 { font-size:26px; }
            .btn { width:100%; margin-right:0; }
        }
    </style>
</head>
<body>

<!-- Loading overlay -->
<div class="loading-overlay" id="loadingOverlay">
    <div>
        <div class="spinner"></div>
        <div class="loading-text">Processing...</div>
    </div>
</div>

<div class="container">
    <h2><i class="fas fa-calendar-edit"></i>Edit Appointment</h2>
    <form id="appointmentForm" action="updateAppointment" method="post">
        <input type="hidden" name="appointmentId" value="${appointment.appointmentId}">

        <label><i class="fas fa-user"></i>Patient Name:</label>
        <input type="text" value="${appointment.patient.fullName}" disabled>

        <label><i class="fas fa-calendar-day"></i>Appointment Date:</label>
        <input type="date" name="requestDate" value="${appointment.requestDate}" required>

        <label><i class="fas fa-clock"></i>Appointment Time:</label>
        <input type="time" name="requestTime" value="${appointment.requestTime}" required>

        <label><i class="fas fa-info-circle"></i>Status:</label>
        <select name="status">
            <option value="Pending" <c:if test="${appointment.status=='Pending'}">selected</c:if>>Pending</option>
            <option value="Completed" <c:if test="${appointment.status=='Completed'}">selected</c:if>>Completed</option>
            <option value="Cancelled" <c:if test="${appointment.status=='Cancelled'}">selected</c:if>>Cancelled</option>
        </select>

        <label><i class="fas fa-notes-medical"></i>Diagnosis Notes:</label>
        <textarea name="diagnosisNotes">${appointment.diagnosisNotes}</textarea>

        <!-- Tests -->
        <div class="section-header">
            <i class="fas fa-flask"></i>Medical Tests
        </div>
        <div style="margin-top:15px; background:#f8f9ff; padding:15px; border-radius:12px; border:2px solid #e8f0fe;">
            <label style="margin-top:0;"><input type="checkbox" id="toggleTests"> Select Tests</label>
            <div id="testsDiv" class="checkbox-group" style="display:none; margin-top:15px;">
                <c:forEach var="t" items="${tests}">
                    <div class="checkbox-item">
                        <input type="checkbox" class="testCheckbox" data-name="${t.name}" data-cost="${t.cost}" name="selectedTestIds" value="${t.testId}" 
                            <c:if test="${fn:contains(appointment.selectedTestIds, t.testId)}">checked</c:if>>
                        <i class="fas fa-vial" style="color:#4b6cb7;"></i>
                        <span style="flex:1;">${t.name}</span>
                        <span style="color:#1f4e79; font-weight:700;">₹${t.cost}</span>
                    </div>
                </c:forEach>
            </div>
        </div>

        <!-- Medicines -->
        <div class="section-header">
            <i class="fas fa-pills"></i>Medicines
        </div>
        <button type="button" class="btn" id="openMedsBtn"><i class="fas fa-capsules"></i>Select Medicines</button>
        <input type="hidden" name="selectedMedicinesData" id="selectedMedicinesData" value='${appointment.medicineQuantitiesJson}'>

        <div style="margin-top:30px; display:flex; gap:10px; flex-wrap:wrap;">
            <button type="button" class="btn" onclick="generateOverview()"><i class="fas fa-eye"></i>Show Overview</button>
            <button type="submit" class="btn"><i class="fas fa-save"></i>Update Appointment</button>
        </div>

        <p class="total-cost"><i class="fas fa-rupee-sign"></i>Live Total: ₹<span id="liveTotal">0.00</span></p>
    </form>
</div>

<!-- Medicines Modal -->
<div class="modal" id="medsModal">
    <div class="modal-content">
        <div class="modal-header">
            <h3><i class="fas fa-pills"></i>Select Medicines</h3>
            <span class="close" id="closeMeds">&times;</span>
        </div>
        <div class="modal-body">
            <div class="checkbox-group">
                <c:forEach var="m" items="${medicines}">
                    <div class="checkbox-item">
                        <input type="checkbox" class="medCheckbox" data-id="${m.medicineId}" data-name="${m.name}" data-price="${m.pricePerUnit}">
                        <i class="fas fa-tablets" style="color:#ff8c42;"></i>
                        <span style="flex:1;">${m.name}</span>
                        <span style="color:#1f4e79; font-weight:700; margin-right:10px;">₹${m.pricePerUnit}</span>
                        <div style="display:flex; align-items:center; gap:6px;">
                            <span style="font-size:13px; color:#666;">Qty:</span>
                            <input type="number" min="1" class="medicineQuantity" value="1">
                        </div>
                    </div>
                </c:forEach>
            </div>
            <button type="button" class="btn" id="saveMeds" style="margin-top:25px; width:100%;"><i class="fas fa-check-circle"></i>Save Medicines</button>
        </div>
    </div>
</div>

<!-- Overview Modal -->
<div class="modal" id="overviewModal">
    <div class="modal-content">
        <div class="modal-header">
            <h3><i class="fas fa-file-medical-alt"></i>Appointment Overview</h3>
            <span class="close" id="closeOverview">&times;</span>
        </div>
        <div class="modal-body">
            <div class="overview-section">
                <h4><i class="fas fa-flask"></i>Selected Tests</h4>
                <div class="badges-container" id="overviewTestsBadges">
                    <span class="empty-state">No tests selected</span>
                </div>
                <table>
                    <thead><tr><th>Test Name</th><th style="text-align:right;">Cost</th></tr></thead>
                    <tbody id="overviewTests"></tbody>
                </table>
            </div>

            <div class="overview-section">
                <h4><i class="fas fa-pills"></i>Selected Medicines</h4>
                <div class="badges-container" id="overviewMedsBadges">
                    <span class="empty-state">No medicines selected</span>
                </div>
                <table class="overview-meds">
                    <thead><tr><th>Medicine</th><th style="text-align:right;">Unit Price</th><th style="text-align:center;">Quantity</th><th style="text-align:right;">Subtotal</th></tr></thead>
                    <tbody id="overviewMeds"></tbody>
                </table>
            </div>

            <div class="overview-section">
                <h4><i class="fas fa-money-bill-wave"></i>Total Fee & Payment</h4>
                <div class="total-summary">
                    <p><i class="fas fa-user-md"></i><strong>Doctor Consultation Fee:</strong> <span style="margin-left:auto; font-weight:700;">₹<span id="doctorFee">${appointment.doctor.consultationFee}</span></span></p>
                    <p class="grand-total"><i class="fas fa-calculator"></i><strong>Total Amount:</strong> <span style="margin-left:auto;">₹<span id="finalTotal">0.00</span></span></p>
                    <div class="payment-section">
                        <label><i class="fas fa-credit-card"></i>Payment Type:</label>
                        <select name="paymentType" id="paymentTypeOverview" required>
                            <option value="Cash" <c:if test="${appointmentCost.paymentType=='Cash'}">selected</c:if>>Cash</option>
                            <option value="Card" <c:if test="${appointmentCost.paymentType=='Card'}">selected</c:if>>Card</option>
                        </select>
                    </div>
                </div>
                <input type="hidden" name="totalFee" id="totalFeeInput" value="0">
            </div>
        </div>
    </div>
</div>

<script>
const doctorFee = ${appointment.doctor.consultationFee != null ? appointment.doctor.consultationFee : 0};
const liveTotalEl = document.getElementById("liveTotal");
const loadingOverlay = document.getElementById("loadingOverlay");

/* Toggle tests */
const toggleTests = document.getElementById("toggleTests");
const testsDiv = document.getElementById("testsDiv");
toggleTests.onchange = () => testsDiv.style.display = toggleTests.checked ? "flex" : "none";
if(document.querySelectorAll(".testCheckbox:checked").length>0){ toggleTests.checked=true; testsDiv.style.display="flex"; }

/* Medicines modal */
const medsModal = document.getElementById("medsModal");
document.getElementById("openMedsBtn").onclick = () => {
    loadingOverlay.classList.add("show");
    setTimeout(()=>{
        loadingOverlay.classList.remove("show");
        medsModal.classList.add("show");
    }, 500);
};
document.getElementById("closeMeds").onclick = () => medsModal.classList.remove("show");

/* Load saved medicines */
const savedMeds = JSON.parse(document.getElementById("selectedMedicinesData").value || "[]");
savedMeds.forEach(m=>{
    const checkbox=document.querySelector(`.medCheckbox[data-id='${m.id}']`);
    if(checkbox){ checkbox.checked=true; checkbox.parentElement.querySelector(".medicineQuantity").value=m.qty; }
});

/* Save medicines */
document.getElementById("saveMeds").onclick = ()=>{
    const selected=[];
    document.querySelectorAll(".medCheckbox:checked").forEach(chk=>{
        const qty=chk.parentElement.querySelector(".medicineQuantity").value;
        selected.push({id:chk.dataset.id,name:chk.dataset.name,price:+chk.dataset.price,qty:+qty});
    });
    document.getElementById("selectedMedicinesData").value = JSON.stringify(selected);
    medsModal.classList.remove("show");
    calculateTotal();
};

/* Real-time total */
document.addEventListener("change", calculateTotal);
function calculateTotal(){
    let total=doctorFee;
    document.querySelectorAll(".testCheckbox:checked").forEach(t=> total += +t.dataset.cost);
    JSON.parse(document.getElementById("selectedMedicinesData").value||"[]").forEach(m=> total+=m.price*m.qty);
    liveTotalEl.innerText=total.toFixed(2);
    document.getElementById("totalFeeInput").value=total.toFixed(2);
}

/* Overview modal */
const overviewModal = document.getElementById("overviewModal");
document.getElementById("closeOverview").onclick = ()=>overviewModal.classList.remove("show");

function generateOverview(){
    loadingOverlay.classList.add("show");
    setTimeout(()=>{
        const overviewTests=document.getElementById("overviewTests");
        const overviewMeds=document.getElementById("overviewMeds");
        const overviewTestsBadges=document.getElementById("overviewTestsBadges");
        const overviewMedsBadges=document.getElementById("overviewMedsBadges");
        overviewTests.innerHTML=""; overviewMeds.innerHTML="";
        overviewTestsBadges.innerHTML=""; overviewMedsBadges.innerHTML="";

        let total=doctorFee;
        let testCount=0;

        document.querySelectorAll(".testCheckbox:checked").forEach(t=>{
            let cost=+t.dataset.cost;
            total+=cost;
            testCount++;
            overviewTests.innerHTML+=`<tr><td><i class="fas fa-vial" style="color:#4b6cb7; margin-right:8px;"></i>${t.dataset.name}</td><td style="text-align:right; font-weight:700; color:#1f4e79;">₹${cost.toFixed(2)}</td></tr>`;
            overviewTestsBadges.innerHTML+=`<span class="badge badge-test"><i class="fas fa-check-circle"></i>${t.dataset.name}</span>`;
        });

        if(testCount === 0){
            overviewTestsBadges.innerHTML='<span class="empty-state">No tests selected</span>';
            overviewTests.innerHTML='<tr><td colspan="2" style="text-align:center; color:#888; font-style:italic;">No tests selected</td></tr>';
        }

        const meds=JSON.parse(document.getElementById("selectedMedicinesData").value||"[]");
        if(meds.length > 0){
            meds.forEach(m=>{	
                let subtotal=m.price*m.qty;
                total+=subtotal;
                overviewMeds.innerHTML+=`<tr><td><i class="fas fa-tablets" style="color:#ff8c42; margin-right:8px;"></i>${m.name}</td><td style="text-align:right; font-weight:700; color:#1f4e79;">₹${m.price.toFixed(2)}</td><td style="text-align:center; font-weight:700;">${m.qty}</td><td style="text-align:right; font-weight:700; color:#1f4e79;">₹${subtotal.toFixed(2)}</td></tr>`;
                overviewMedsBadges.innerHTML+=`<span class="badge badge-med"><i class="fas fa-prescription-bottle"></i>${m.name} x${m.qty}</span>`;
            });
        } else {
            overviewMedsBadges.innerHTML='<span class="empty-state">No medicines selected</span>';
            overviewMeds.innerHTML='<tr><td colspan="4" style="text-align:center; color:#888; font-style:italic;">No medicines selected</td></tr>';
        }

        document.getElementById("finalTotal").innerText=total.toFixed(2);
        document.getElementById("totalFeeInput").value=total.toFixed(2);
        loadingOverlay.classList.remove("show");
        overviewModal.classList.add("show");
    }, 800);
}

/* Form submission with loading */
document.getElementById("appointmentForm").onsubmit = function(e){
    loadingOverlay.classList.add("show");
};

/* Initial total */
calculateTotal();

/* Close modals on outside click */
window.onclick = function(e){
    if(e.target === medsModal) medsModal.classList.remove("show");
    if(e.target === overviewModal) overviewModal.classList.remove("show");
};
</script>
</body>
</html>