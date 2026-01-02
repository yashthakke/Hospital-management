<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add Medicine | Smart Hospital</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- SweetAlert2 -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>
/* PAGE GENERAL */
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #6a11cb, #2575fc);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: flex-start;
    padding: 40px 20px;
    animation: fadeInPage 0.6s ease-in-out;
}

@keyframes fadeInPage {
    from { opacity: 0; transform: translateY(20px); }
    to   { opacity: 1; transform: translateY(0); }
}

/* CARD */
.container-card {
    background: #ffffff;
    border-radius: 20px;
    max-width: 900px;
    width: 100%;
    padding: 45px;
    box-shadow: 0 25px 50px rgba(0,0,0,0.25);
    animation: slideUp 0.6s ease-out;
}

@keyframes slideUp {
    from { transform: translateY(40px); opacity: 0; }
    to   { transform: translateY(0); opacity: 1; }
}

h2 {
    color: #6a11cb;
    font-weight: 800;
    letter-spacing: 1px;
    text-align: center;
    margin-bottom: 40px;
}

/* INPUTS */
.form-control,
.form-select {
    border-radius: 12px;
    padding: 12px 15px;
    font-size: 0.95rem;
    border: 1px solid #ccc;
    background: #f8f9ff;
    transition: all 0.3s ease;
}

.form-control:focus,
.form-select:focus {
    border-color: #6a11cb;
    box-shadow: 0 0 10px rgba(106,17,203,0.3);
}

/* BUTTONS */
.next-btn, .prev-btn, .submit-btn {
    padding: 12px;
    font-weight: 600;
    border-radius: 12px;
    width: 100%;
    transition: transform 0.2s ease;
}

.next-btn {
    background: linear-gradient(45deg, #6a11cb, #2575fc);
    color: white;
}
.next-btn:hover { transform: translateY(-2px); }

.prev-btn {
    background: #e9e9e9;
}
.prev-btn:hover { transform: translateY(-2px); }

.submit-btn {
    background: #28a745;
    color: white;
}
.submit-btn:hover { transform: translateY(-2px); }

/* PRICE + TYPE BADGE */
.price-indicator {
    padding: 15px;
    border-radius: 12px;
    font-weight: 600;
    text-align: center;
    color: white;
    display: none;
}

.type-chip {
    padding: 8px 18px;
    font-weight: bold;
    border-radius: 20px;
    display: none;
    color: white;
}
</style>
</head>
<body>

<!-- ===================== SWEETALERT POPUP ===================== -->
<script>
window.onload = function () {

    const success = "${success}";
    const error   = "${error}";

    if (success && success.trim().length > 0) {
        Swal.fire({
            icon: 'success',
            title: 'Success',
            text: success,
            confirmButtonColor: '#28a745',
        });
    }

    if (error && error.trim().length > 0) {
        Swal.fire({
            icon: 'error',
            title: 'Error',
            text: error,
            confirmButtonColor: '#d33',
        });
    }
};
</script>

<!-- ===================== MAIN FORM CARD ===================== -->
<div class="container-card">
    <h2>Add Medicine</h2>

    <form id="medicineForm" action="saveMedicine" method="post" enctype="multipart/form-data">

        <!-- STEP 1 -->
        <div class="step active">
            <div class="row g-3">
                <div class="col-md-12">
                    <label class="form-label">Medicine Name</label>
                    <input type="text" class="form-control" name="name" required>
                </div>

                <div class="col-md-12">
                    <label class="form-label">Description</label>
                    <textarea class="form-control" name="description" rows="3"></textarea>
                </div>

                <div class="col-md-12">
                    <label class="form-label">Generic Name</label>
                    <input type="text" class="form-control" name="genericName">
                </div>

                <div class="col-12">
                    <button type="button" id="next1" class="next-btn">Next</button>
                </div>
            </div>
        </div>

        <!-- STEP 2 -->
        <div class="step">
            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label">Quantity</label>
                    <input type="number" id="quantity" class="form-control" name="quantity">
                </div>

                <div class="col-md-6">
                    <label class="form-label">Medicine Type</label>
                    <select class="form-select" name="medicineType" id="medicineType" required>
                        <option hidden value="">Select Type</option>
                        <option>Tablet</option>
                        <option>Capsule</option>
                        <option>Syrup</option>
                        <option>Injection</option>
                        <option>Ointment</option>
                        <option>Drops</option>
                    </select>
                    <div id="typeChip" class="type-chip"></div>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Price Per Unit</label>
                    <input type="number" step="0.01" id="price" class="form-control" name="pricePerUnit">
                    <div id="priceIndicator" class="price-indicator"></div>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Stock Quantity</label>
                    <input type="number" id="stock" class="form-control" name="stockQuantity">
                </div>

                <div class="col-md-12">
                    <label class="form-label">Total Value (Price × Quantity)</label>
                    <input type="text" id="totalValue" class="form-control" readonly style="background:#eef3ff; font-weight:600;">
                </div>

                <div class="col-12 d-flex gap-2">
                    <button type="button" id="prev2" class="prev-btn w-50">Previous</button>
                    <button type="button" id="next2" class="next-btn w-50">Next</button>
                </div>
            </div>
        </div>

        <!-- STEP 3 -->
        <div class="step">
            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label">Expiry Date</label>
                    <input type="date" class="form-control" name="expiry">
                </div>

                <div class="col-md-6">
                    <label class="form-label">Upload Image</label>
                    <input type="file" class="form-control" name="imageFile">
                </div>

                <div class="col-12 d-flex gap-2">
                    <button type="button" id="prev3" class="prev-btn w-50">Previous</button>
                    <button type="submit" class="submit-btn w-50">Submit</button>
                </div>
            </div>
        </div>

    </form>
</div>

<!-- ===================== JAVASCRIPT LOGIC ===================== -->
<script>
/* Step Switching */
const steps = document.querySelectorAll('.step');
let current = 0;
function showStep(i) { steps.forEach((s, idx) => s.classList.toggle('active', idx === i)); }

document.getElementById('next1').onclick = () => { current = 1; showStep(current); };
document.getElementById('prev2').onclick = () => { current = 0; showStep(current); };
document.getElementById('next2').onclick = () => { current = 2; showStep(current); };
document.getElementById('prev3').onclick = () => { current = 1; showStep(current); };

/* Medicine Type Chip */
const typeSelect = document.getElementById("medicineType");
const typeChip = document.getElementById("typeChip");

typeSelect.addEventListener("change", () => {
    typeChip.style.display = "inline-block";
    typeChip.textContent = typeSelect.value;

    const colors = {
        Tablet: "#6a11cb",
        Capsule: "#2575fc",
        Syrup: "#ff9800",
        Injection: "#e53935",
        Ointment: "#4caf50",
        Drops: "#00acc1"
    };

    typeChip.style.background = colors[typeSelect.value] || "#555";
});

/* Price Indicator */
const priceInput = document.getElementById("price");
const indicator = document.getElementById("priceIndicator");

priceInput.addEventListener("input", function () {
    const price = parseFloat(priceInput.value);
    indicator.style.display = price ? "block" : "none";
    indicator.className = "price-indicator";

    if (!price) return;

    if (price <= 50) {
        indicator.style.background = "#28a745";
        indicator.textContent = "Low Price - Affordable";
    } else if (price <= 200) {
        indicator.style.background = "#ffc107";
        indicator.style.color = "#333";
        indicator.textContent = "Medium Price";
    } else if (price <= 500) {
        indicator.style.background = "#ff9800";
        indicator.textContent = "High Price";
    } else {
        indicator.style.background = "#d32f2f";
        indicator.textContent = "Premium Price";
    }
});

/* Calculate Total */
const qtyInput = document.getElementById("quantity");
const totalValue = document.getElementById("totalValue");

function updateTotal() {
    const price = parseFloat(priceInput.value) || 0;
    const qty = parseFloat(qtyInput.value) || 0;
    totalValue.value = (price * qty).toFixed(2);
}

priceInput.addEventListener("input", updateTotal);
qtyInput.addEventListener("input", updateTotal);
</script>

</body>
</html>
