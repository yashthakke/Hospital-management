<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Medicine Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    font-family: 'Poppins', sans-serif;
    min-height: 100vh;
    padding: 40px 20px;
    background: linear-gradient(175deg, #e0eafc, #cfdef3);
    color: #333;
}

.back-btn {
    display: inline-block;
    margin-bottom: 20px;
    padding: 8px 16px;
    background: #6a11cb;
    color: #fff;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 600;
    transition: background 0.3s;
}
.back-btn:hover {
    background: #2575fc;
}

h2 {
    text-align: center;
    font-size: 2.5rem;
    margin-bottom: 50px;
    font-weight: 700;
}

/* Medicine container */
.medicine-container {
    display: flex;
    flex-direction: column;
    gap: 80px; /* space between rows */
}

/* Row wrapper for max 2 cards */
.medicine-row {
    display: flex;
    justify-content: center;
    gap: 60px; /* space between cards in a row */
}

/* Medicine card */
.medicine-card {
    position: relative;
    width: 280px;
    height: 280px;
    border-radius: 50%;
    background: #fff;
    box-shadow: 0 8px 25px rgba(0,0,0,0.15);
}

/* Circular image */
.medicine-card img {
    width: 120px;
    height: 120px;
    border-radius: 50%;
    object-fit: cover;
    border: 5px solid #6a11cb;
    box-shadow: 0 0 15px rgba(0,0,0,0.2);
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
}

/* Info badges */
.info-item {
    position: absolute;
    padding: 6px 12px;
    border-radius: 10px;
    font-weight: 600;
    font-size: 0.8rem;
    text-align: center;
    min-width: 90px;
    background: #6a11cb;
    color: #fff;
    box-shadow: 0 2px 8px rgba(0,0,0,0.2);
}

/* Different colors for each badge */
.info-type    { background: #2575fc; }
.info-generic { background: #ff9800; }
.info-qty     { background: #28a745; }
.info-stock   { background: #00acc1; }
.info-price   { background: #d32f2f; }
.info-expiry  { background: #ff5722; }

/* Responsive */
@media screen and (max-width: 768px) {
    .medicine-card { width: 220px; height: 220px; }
    .medicine-card img { width: 100px; height: 100px; }
    .info-item { font-size: 0.75rem; min-width: 70px; }
}
</style>
</head>
<body>

<a href="javascript:history.back()" class="back-btn">← Back</a>

<h2>Medicine Dashboard</h2>

<div class="medicine-container" id="medicineContainer">
    <c:forEach var="med" items="${medicines}">
        <div class="medicine-card">
            <img src="${med.imagePath}" alt="Medicine Image">

            <div class="info-item info-name">Name: ${med.name}</div>
            <div class="info-item info-type">Type: ${med.medicineType}</div>
            <div class="info-item info-generic">Generic: ${med.genericName}</div>
            <div class="info-item info-qty">Qty: ${med.quantity}</div>
            <div class="info-item info-stock">Stock: ${med.stockQuantity}</div>
            <div class="info-item info-price">Price: ₹${med.pricePerUnit}</div>
            <div class="info-item info-expiry">Expiry: ${med.expiry}</div>
        </div>
    </c:forEach>
</div>

<script>
// Arrange max 2 cards per row
window.addEventListener('load', function() {
    const container = document.getElementById('medicineContainer');
    const cards = Array.from(container.children);
    container.innerHTML = '';

    for(let i = 0; i < cards.length; i += 2){
        const row = document.createElement('div');
        row.classList.add('medicine-row');

        const rowCards = cards.slice(i, i + 2);
        rowCards.forEach(c => row.appendChild(c));
        container.appendChild(row);
    }

    // Arrange badges as wheel around image
    const allCards = document.querySelectorAll('.medicine-card');
    allCards.forEach(card => {
        const badges = card.querySelectorAll('.info-item');
        const radius = 120; // distance from center
        const centerX = card.offsetWidth/2;
        const centerY = card.offsetHeight/2;
        const total = badges.length;

        badges.forEach((badge, index) => {
            const angle = (index / total) * (2 * Math.PI) - Math.PI/2;
            const x = centerX + radius * Math.cos(angle) - badge.offsetWidth/2;
            const y = centerY + radius * Math.sin(angle) - badge.offsetHeight/2;
            badge.style.left = x + 'px';
            badge.style.top = y + 'px';
        });
    });
});
</script>

</body>
</html>
