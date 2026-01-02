<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Follow-Up Appointment</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

    <!-- ⚠️ STYLES UNCHANGED (TRIMMED FOR BREVITY IN EXPLANATION) -->
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
        }

        /* Header */
        .header {
            text-align: center;
            color: white;
            margin-bottom: 40px;
        }

        .header h1 {
            font-size: 40px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .header p {
            font-size: 15px;
            opacity: 0.9;
        }

        /* Main Card */
        .card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            overflow: hidden;
        }

        /* Section Container */
        .section {
            padding: 40px;
        }

        .section-title {
            font-size: 20px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 12px;
            padding-bottom: 15px;
            border-bottom: 2px solid #e5e7eb;
        }

        .section-title i {
            color: #667eea;
            font-size: 24px;
        }

        /* Info Grid */
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .info-item {
            background: linear-gradient(135deg, #f8f9fc 0%, #f1f5f9 100%);
            padding: 20px;
            border-radius: 12px;
            border-left: 4px solid #667eea;
        }

        .info-label {
            font-size: 12px;
            font-weight: 600;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 8px;
        }

        .info-value {
            font-size: 18px;
            font-weight: 600;
            color: #1e293b;
        }

        /* Divider */
        .divider {
            height: 1px;
            background: #e5e7eb;
            margin: 30px 0;
        }

        /* Form */
        label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 8px;
        }

        textarea {
            width: 100%;
            padding: 14px;
            border: 1.5px solid #e5e7eb;
            border-radius: 10px;
            font-family: 'Inter', sans-serif;
            font-size: 14px;
            resize: vertical;
            min-height: 120px;
            transition: all 0.3s ease;
            margin-bottom: 24px;
        }

        textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        /* Button Group */
        .button-group {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 12px;
            margin-bottom: 30px;
        }

        .btn {
            padding: 14px 20px;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            font-size: 14px;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-secondary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-secondary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.3);
        }

        .btn-primary {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            grid-column: 1 / -1;
            font-size: 15px;
            padding: 16px;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(16, 185, 129, 0.3);
        }

        /* Cost Box */
        .cost-box {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 12px;
            padding: 25px;
            color: white;
            margin-bottom: 20px;
        }

        .cost-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            font-size: 15px;
        }

        .cost-item-total {
            border-top: 2px solid rgba(255, 255, 255, 0.3);
            padding-top: 12px;
            font-size: 18px;
            font-weight: 700;
        }

        .cost-label {
            opacity: 0.9;
        }

        /* Modal */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.6);
            z-index: 1000;
            overflow-y: auto;
            padding: 20px;
        }

        .modal.active {
            display: flex;
            align-items: flex-start;
            justify-content: center;
            padding-top: 40px;
        }

        .modal-content {
            background: white;
            width: 100%;
            max-width: 900px;
            border-radius: 16px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.3);
            overflow: hidden;
        }

        .modal-header {
            padding: 25px 30px;
            font-size: 20px;
            font-weight: 700;
            color: white;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

     /* ===================== MEDICINE MODAL STYLING ===================== */
#medicineModal .modal-header {
    background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%);
    color: white;
    font-size: 20px;
    font-weight: 700;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px 30px;
}

#medicineModal .modal-body {
    max-height: 65vh;
    overflow-y: auto;
    padding: 20px 30px;
    background: #f8f9fc;
}

#medicineModal .modal-footer {
    padding: 15px 30px;
    background: white;
    border-top: 1px solid #e5e7eb;
    display: flex;
    justify-content: flex-end;
    gap: 10px;
}

.card-item {
    border: 1.5px solid #e5e7eb;
    border-radius: 12px;
    padding: 15px 20px;
    margin-bottom: 15px;
    transition: all 0.3s ease;
    background: white;
}

.card-item:hover {
    border-color: #8b5cf6;
    box-shadow: 0 4px 15px rgba(139, 92, 246, 0.2);
}

.card-item label {
    font-weight: 600;
    font-size: 14px;
    color: #1e293b;
    cursor: pointer;
}

.medicine-options {
    margin-top: 12px;
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 12px;
}

.field-group {
    display: flex;
    flex-direction: column;
}

.field-group label {
    font-size: 12px;
    color: #64748b;
    margin-bottom: 4px;
}

.field-group input, 
.field-group textarea {
    padding: 8px;
    border: 1px solid #e5e7eb;
    border-radius: 6px;
    font-size: 13px;
    transition: all 0.3s ease;
}

.field-group input:focus, 
.field-group textarea:focus {
    outline: none;
    border-color: #8b5cf6;
    box-shadow: 0 0 0 2px rgba(139, 92, 246, 0.1);
}

.field-group input:disabled, 
.field-group textarea:disabled {
    background: #f1f5f9;
    cursor: not-allowed;
}

.dosage-group {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
    margin-top: 4px;
}

.dosage-group label {
    display: flex;
    align-items: center;
    gap: 4px;
    font-size: 13px;
    font-weight: 500;
    cursor: pointer;
}

.dosage-count {
    font-size: 12px;
    color: #555;
    margin-left: 4px;
}

.qty-per-dose, .days-field {
    font-weight: 600;
    background: #f1f5f9;
    text-align: center;
}

.card-item input[type="checkbox"] {
    accent-color: #8b5cf6;
    cursor: pointer;
}

.stock-invalid {
    border: 2px solid #ef4444 !important;
    background: #fef2f2;
}

/* Responsive adjustments */
@media (max-width: 768px) {
    .medicine-options {
        grid-template-columns: 1fr;
    }
}
     

        #testModal .modal-header {
            background: linear-gradient(135deg, #06b6d4 0%, #0ea5e9 100%);
        }

        #paymentModal .modal-header {
            background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
        }

        .close-btn {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: white;
            font-size: 24px;
            cursor: pointer;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s ease;
        }

        .close-btn:hover {
            background: rgba(255, 255, 255, 0.4);
        }

        .modal-body {
            padding: 30px;
            background: #f8f9fc;
            max-height: 70vh;
            overflow-y: auto;
        }

        .modal-footer {
            padding: 20px 30px;
            background: white;
            text-align: right;
            border-top: 1px solid #e5e7eb;
            display: flex;
            gap: 10px;
            justify-content: flex-end;
        }

        /* Card List for Modals */
        .card-list {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 15px;
        }

        .card-item {
            background: white;
            border: 1.5px solid #e5e7eb;
            border-radius: 12px;
            padding: 20px;
            transition: all 0.3s ease;
        }

        .card-item:hover {
            border-color: #667eea;
            box-shadow: 0 4px 16px rgba(102, 126, 234, 0.1);
        }

        .card-item-header {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            margin-bottom: 12px;
        }

        .card-item input[type="checkbox"] {
            width: 20px;
            height: 20px;
            cursor: pointer;
            margin-top: 4px;
            accent-color: #667eea;
        }

        .card-item-title {
            font-weight: 600;
            color: #1e293b;
            font-size: 15px;
            flex: 1;
        }

        .card-item-price {
            background: #f1f5f9;
            padding: 4px 10px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            color: #667eea;
        }

        .card-item-fields {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-top: 12px;
        }

        .field-group {
            display: flex;
            flex-direction: column;
        }

        .field-group label {
            font-size: 12px;
            margin-bottom: 6px;
            color: #64748b;
        }

        .field-group input {
            padding: 8px;
            border: 1px solid #e5e7eb;
            border-radius: 6px;
            font-size: 13px;
            transition: all 0.3s ease;
        }

        .field-group input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.1);
        }

        .field-group input:disabled {
            background: #f1f5f9;
            cursor: not-allowed;
        }

        /* Dosage Checkboxes */
        .dosage-group {
            display: flex;
            gap: 10px;
            margin-top: 8px;
        }

        .dosage-group label {
            display: flex;
            align-items: center;
            gap: 6px;
            margin: 0;
            font-size: 13px;
            font-weight: 500;
        }

        .dosage-group input[type="checkbox"] {
            width: 16px;
            height: 16px;
            margin: 0;
        }

        /* Past Appointments */
        .past-section {
            background: #f8f9fc;
            padding: 40px;
        }

        .past-list {
            display: grid;
            gap: 16px;
        }

        .past-card {
            background: white;
            border: 1.5px solid #e5e7eb;
            border-radius: 12px;
            padding: 20px;
            transition: all 0.3s ease;
        }

        .past-card:hover {
            border-color: #667eea;
            box-shadow: 0 4px 16px rgba(102, 126, 234, 0.1);
        }

        .past-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 16px;
            padding-bottom: 12px;
            border-bottom: 1px solid #e5e7eb;
        }

        .past-date {
            font-weight: 700;
            color: #1e293b;
        }

        .past-doctor {
            color: #667eea;
            font-weight: 600;
            font-size: 14px;
        }

        .past-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px;
            font-size: 14px;
        }

        .past-item-label {
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 6px;
            font-size: 12px;
            text-transform: uppercase;
            color: #64748b;
        }

        .pill {
            display: inline-block;
            background: #dbeafe;
            color: #1e40af;
            padding: 6px 12px;
            border-radius: 16px;
            margin-right: 6px;
            margin-bottom: 6px;
            font-size: 12px;
            font-weight: 500;
        }

        .pill-test {
            background: #dcfce7;
            color: #15803d;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 40px;
            color: #94a3b8;
        }

        .empty-state i {
            font-size: 48px;
            display: block;
            margin-bottom: 12px;
            opacity: 0.5;
        }

        @media (max-width: 768px) {
            .section {
                padding: 25px;
            }

            .card-list {
                grid-template-columns: 1fr;
            }

            .past-content {
                grid-template-columns: 1fr;
            }
            
            .badge {
    padding: 3px 8px;
    border-radius: 12px;
    font-size: 11px;
    font-weight: 600;
    margin-left: 6px;
}

.badge-danger { background:#fee2e2; color:#b91c1c; }
.badge-warning { background:#fef3c7; color:#92400e; }
.badge-success { background:#dcfce7; color:#166534; }

.stock-invalid {
    border: 2px solid #ef4444 !important;
    background: #fef2f2;
}
            
        }
        
    </style>
    <!-- KEEP YOUR ORIGINAL <style> BLOCK HERE EXACTLY AS YOU POSTED -->
</head>

<body>
<div class="container">

    <!-- HEADER -->
    <div class="header">
        <h1><i class="fas fa-stethoscope"></i> Follow-Up Appointment</h1>
        <p>Complete your follow-up visit details and manage medicines & tests</p>
    </div>

    <div class="card">

        <!-- ===================== FORM START ===================== -->
        <form id="mainForm" action="saveFollowupAppointment" method="post">
            <input type="hidden" name="followupId" value="${followup.id}"/>

            <!-- ===================== APPOINTMENT INFO ===================== -->
            <div class="section">
                <div class="section-title">
                    <i class="fas fa-calendar-check"></i> Appointment Information
                </div>

                <div class="info-grid">
                    <div class="info-item"><div class="info-label">Doctor</div><div class="info-value">${followup.doctor.fullName}</div></div>
                    <div class="info-item"><div class="info-label">Patient</div><div class="info-value">${patient.fullName}</div></div>
                    <div class="info-item"><div class="info-label">Date</div><div class="info-value">${followup.followupDate}</div></div>
                    <div class="info-item"><div class="info-label">Time</div><div class="info-value">${followup.followupTime}</div></div>
                    <div class="info-item"><div class="info-label">Status</div><div class="info-value">${followup.status}</div></div>
                </div>

                <label>Diagnosis Notes</label>
                <textarea name="diagnosisNotes">${appointment.diagnosisNotes}</textarea>

                <div class="button-group">
                    <button type="button" class="btn btn-secondary" onclick="openMedicineModal()">Add Medicines</button>
                    <button type="button" class="btn btn-secondary" onclick="openTestModal()">Add Tests</button>
                </div>

                <div class="cost-box">
                    <div class="cost-item">Doctor Fee <span>₹ <span id="doctorFee">${doctorFee}</span></span></div>
                    <div class="cost-item">Medicines <span>₹ <span id="medicineTotal">0</span></span></div>
                    <div class="cost-item">Tests <span>₹ <span id="testTotal">0</span></span></div>
                    <div class="cost-item cost-item-total">Total <span>₹ <span id="grandTotal">${doctorFee}</span></span></div>
                </div>

                <button type="button" class="btn btn-primary" onclick="openPaymentModal()">Proceed to Payment</button>
 <!-- ===================== MEDICINE MODAL ===================== -->
<div class="modal" id="medicineModal">
    <div class="modal-content">
        <div class="modal-header">
            <i class="fas fa-pills"></i> Select Medicines
            <button type="button" class="close-btn" onclick="closeMedicineModal()">×</button>
        </div>

        <div class="modal-body">
            <!-- Example medicine card, repeat for each medicine -->
            <div class="card-item" data-medicine-id="1" data-stock="10" data-tablets-per-stock="1">
                <label>
                    <input type="checkbox" name="medicineIds" onchange="toggleMedicine(this)">
                    Paracetamol
                </label>
                <div class="medicine-options" style="margin-left:20px; display:none;">
                    <div>
                        <label>Stock Quantity:</label>
                        <input type="number" name="stockUsed_1" value="0" min="0" max="10" onchange="recalculateMedicine(this)">
                    </div>
                    <div>
                        <label>Dosage:</label><br>
                        <label><input type="checkbox" name="dosage_1" value="Morning" onchange="recalculateMedicine(this)"> Morning</label>
                        <label><input type="checkbox" name="dosage_1" value="Evening" onchange="recalculateMedicine(this)"> Evening</label>
                        <label><input type="checkbox" name="dosage_1" value="Night" onchange="recalculateMedicine(this)"> Night</label>
                    </div>
                    <div>
                        <label>Days:</label>
                        <input type="number" class="days-field" name="days_1" value="0" readonly>
                    </div>
                    <div>
                        <label>Total Tablets:</label>
                        <input type="number" class="qty-per-dose" name="qtyPerDose_1" value="0" readonly>
                    </div>
                    <div>
                        <label>Instructions:</label>
                        <textarea name="instructions_1"></textarea>
                    </div>
                </div>
            </div>
            <!-- Repeat card-item for each medicine -->
        </div>

        <div class="modal-footer">
            <button type="button" class="btn btn-secondary" onclick="submitMedicines(); closeMedicineModal();">Done</button>
        </div>
    </div>
</div>
 

 
<!-- ===================== TEST MODAL ===================== -->
<div class="modal" id="testModal">
    <div class="modal-content">
        <!-- Modal Header -->
        <div class="modal-header">
            <i class="fas fa-vials"></i> Select Tests
            <button type="button" class="close-btn" onclick="closeTestModal()">×</button>
        </div>

        <!-- Modal Body -->
        <div class="modal-body">
            <c:forEach var="t" items="${tests}">
                <div class="form-check">
                    <input type="checkbox" name="testIds" value="${t.testId}" data-cost="${t.cost}" id="test_${t.testId}">
                    <label for="test_${t.testId}">${t.name} - ₹${t.cost}</label>
                </div>
            </c:forEach>
        </div>

        <!-- Modal Footer -->
        <div class="modal-footer">
            <button type="button" class="btn btn-secondary" onclick="closeTestModal();">Done</button>
        </div>
    </div>
</div>



            <!-- ===================== PAYMENT MODAL ===================== -->
            <div class="modal" id="paymentModal">
                <div class="modal-content">
                    <div class="modal-header">
                        Payment
                        <button type="button" class="close-btn" onclick="closePaymentModal()">×</button>
                    </div>

                    <div class="modal-body">
                        <select name="payment.paymentType">
                            <option value="">Select Payment</option>
                            <option value="Cash">Cash</option>
                            <option value="Card">Card</option>
                            <option value="UPI">UPI</option>
                        </select>

                        <input type="number" id="amountPaid" name="payment.totalPaid" value="0" oninput="updateRemaining()">
                        <input type="text" id="remainingAmt" name="payment.remainingAmount" readonly>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-primary" onclick="submitPayment()">Confirm</button>
                    </div>
                </div>
            </div>

            <!-- ===================== PAST APPOINTMENTS (OUTSIDE MODALS) ===================== -->
            <div class="past-section">
                <h3>Past Appointments</h3>
                <c:forEach var="past" items="${pastAppointments}">
                    <div class="past-card">
                        <strong>${past.requestDate}</strong> – ${past.doctor.fullName}
                        <p>${past.diagnosisNotes}</p>
                    </div>
                </c:forEach>
            </div>

        </form>
        <!-- ===================== FORM END ===================== -->

    </div>
</div>
<!-- ===================== SCRIPT ===================== -->
<script>
function openMedicineModal(){ $("#medicineModal").addClass("active"); }
function closeMedicineModal(){ $("#medicineModal").removeClass("active"); }
function openTestModal(){ $("#testModal").addClass("active"); }
function closeTestModal(){ $("#testModal").removeClass("active"); }
function openPaymentModal(){ updateCosts(); $("#paymentModal").addClass("active"); }
function closePaymentModal(){ $("#paymentModal").removeClass("active"); }

//Toggle medicine fields when checkbox is clicked
function toggleMedicine(chk){
    let card = $(chk).closest(".card-item");
    let enabled = chk.checked;

    // Enable/disable inputs
    card.find("input, textarea").prop("disabled", !enabled);

    if(!enabled){
        // Uncheck dosage checkboxes
        card.find("input[type='checkbox']").prop("checked", false);
        card.find(".qty-per-dose").val(0);
        card.find("textarea").val('');
        card.find("input[name^='days_']").val(0);
        card.find(".dosage-count").remove();
    }

    // Show/hide medicine options
    card.find(".medicine-options").toggle(enabled);

    recalculateMedicine(card);
    updateCosts();
}

// Recalculate medicine tablets based on stock and selected dosages
function recalculateMedicine(el){
    let card = $(el).closest(".card-item");

    let stockUsed = parseInt(card.find("input[name^='stockUsed_']").val()) || 0;
    let tabletsPerStock = parseInt(card.data("tablets-per-stock")) || 1;

    // Checked dosage times
    let dosageChecks = card.find("input[name^='dosage_']:checked");
    let dosageCount = dosageChecks.length;

    // Total tablets available from stock
    let totalTablets = stockUsed * tabletsPerStock;

    // Auto-calculate days = totalTablets / dosageCount
    let days = dosageCount > 0 ? Math.floor(totalTablets / dosageCount) : 0;
    card.find(".days-field").val(days);

    // Divide tablets equally among selected dosage times
    let tabletsPerTime = dosageCount > 0 ? Math.floor(totalTablets / dosageCount) : 0;
    let remainder = dosageCount > 0 ? totalTablets % dosageCount : 0;

    // Distribute remainder starting from first selected (Morning first)
    dosageChecks.each(function(index){
        let tabletsForThisTime = tabletsPerTime + (index < remainder ? 1 : 0);
        $(this).data("tablets", tabletsForThisTime);

        // Show tablets next to checkbox
        $(this).next('span.dosage-count').remove();
        $(this).after(`<span class="dosage-count" style="margin-left:5px;font-size:12px;color:#555;">(${tabletsForThisTime})</span>`);
    });

    // Update total tablets field
    card.find(".qty-per-dose").val(totalTablets);

    // Stock validation
    let availableStock = parseInt(card.data("stock")) || 0;
    if(stockUsed > availableStock){
        card.addClass("stock-invalid");
        card.find("input[name^='stockUsed_']").css("border","1px solid red");
    } else {
        card.removeClass("stock-invalid");
        card.find("input[name^='stockUsed_']").css("border","");
    }

    updateCosts();
}


// Update total costs for medicines, tests, and grand total
function updateCosts(){
    let medTotal = 0, testTotal = 0;

    $("input[name='medicineIds']:checked").each(function(){
        let card = $(this).closest(".card-item");
        let days = parseInt(card.find("input[name^='days_']").val()) || 1;
        let qtyPerDay = parseInt(card.find(".qty-per-dose").val()) || 0;
        medTotal += qtyPerDay * days;
    });

    $("input[name='testIds']:checked").each(function(){
        testTotal += parseFloat($(this).data("cost")) || 0;
    });

    let docFee = parseFloat($("#doctorFee").text()) || 0;
    let grandTotal = docFee + medTotal + testTotal;

    $("#medicineTotal").text(medTotal);
    $("#testTotal").text(testTotal);
    $("#grandTotal").text(grandTotal);

    updateRemaining();
}

// Update remaining amount
function updateRemaining(){
    let total = parseFloat($("#grandTotal").text()) || 0;
    let paid = parseFloat($("#amountPaid").val()) || 0;
    $("#remainingAmt").val(total - paid);
}

// Form submission
function submitPayment(){
    $("#mainForm input:disabled").prop("disabled",false);
    $("#mainForm").submit();
}

// Collect medicine data before submitting via AJAX
function submitMedicines(){
    let selectedMedicines = [];
    $(".card-item").each(function(){
        let card = $(this);
        if(card.find("input[name='medicineIds']").is(":checked")){
            let medicineId = card.data("medicine-id");
            let days = parseInt(card.find("input[name^='days_']").val()) || 1;
            let dosage = [];
            card.find("input[name^='dosage_']:checked").each(function(){
                dosage.push($(this).val());
            });
            let qtyPerDose = parseInt(card.find(".qty-per-dose").val()) || 0;
            let instructions = card.find("textarea").val();

            selectedMedicines.push({
                medicineId: medicineId,
                days: days,
                dosage: dosage,
                quantityPerDose: qtyPerDose,
                instructions: instructions
            });
        }
    });

    // Submit via AJAX or normal form
    console.log(selectedMedicines);
    // Example AJAX POST:
    // $.post("/savePrescription", {data: selectedMedicines}, function(res){ ... });
}

// Recalculate whenever days or dosage changes
$(document).on("input change", "input[name^='days_'], input[name^='dosage_']", function(){
    recalculateMedicine(this);
    updateCosts();
});
</script>


</body>
</html>
