<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Smart Hospital - Healthcare Excellence</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <style>
        :root {
            --primary: #0066ff;
            --primary-dark: #0052cc;
            --secondary: #00d4ff;
            --accent: #ff6b35;
            --success: #00b894;
            --bg: #f8fafc;
            --text-dark: #1a202c;
            --text-light: #64748b;
            --white: #ffffff;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        html { scroll-behavior: smooth; }
        
        body { 
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', sans-serif;
            background: var(--bg);
            color: var(--text-dark);
            overflow-x: hidden;
            line-height: 1.6;
        }

        /* NAVBAR */
        nav {
            background: var(--white);
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            padding: 18px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 1000;
            transition: all 0.3s ease;
        }

        nav:hover {
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
        }

        nav .logo {
            font-size: 28px;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        nav ul {
            list-style: none;
            display: flex;
            gap: 40px;
        }

        nav ul li a {
            text-decoration: none;
            color: var(--text-dark);
            font-weight: 600;
            font-size: 15px;
            position: relative;
            transition: color 0.3s ease;
        }

        nav ul li a::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0;
            height: 3px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            transition: width 0.3s ease;
        }

        nav ul li a:hover::after {
            width: 100%;
        }

        /* HERO */
        .hero {
            position: relative;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 140px 40px 100px;
            background: linear-gradient(135deg, #e0f2fe 0%, #f0f9ff 50%, #fff5ee 100%);
            overflow: hidden;
            min-height: 90vh;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -10%;
            width: 600px;
            height: 600px;
            background: radial-gradient(circle, rgba(0, 212, 255, 0.1) 0%, transparent 70%);
            border-radius: 50%;
            animation: float 6s ease-in-out infinite;
        }

        .hero::after {
            content: '';
            position: absolute;
            bottom: -30%;
            left: -5%;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(0, 102, 255, 0.08) 0%, transparent 70%);
            border-radius: 50%;
            animation: float 8s ease-in-out infinite reverse;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-30px); }
        }

        .hero-content {
            position: relative;
            z-index: 2;
            max-width: 900px;
            animation: slideUp 0.8s ease;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .hero h1 {
            font-size: 64px;
            font-weight: 900;
            color: var(--text-dark);
            margin-bottom: 25px;
            line-height: 1.2;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .hero p {
            font-size: 22px;
            color: var(--text-light);
            margin-bottom: 50px;
            max-width: 700px;
            margin-left: auto;
            margin-right: auto;
        }

        .hero-buttons {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
        }

        /* BUTTONS */
        .btn {
            border-radius: 50px;
            border: none;
            cursor: pointer;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            transition: all 0.3s ease;
            font-size: 16px;
            text-decoration: none;
        }

        .btn-primary {
            padding: 16px 40px;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: var(--white);
            box-shadow: 0 10px 30px rgba(0, 102, 255, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 40px rgba(0, 102, 255, 0.4);
        }

        .btn-secondary {
            padding: 16px 40px;
            background: var(--white);
            color: var(--primary);
            border: 2px solid var(--primary);
            box-shadow: 0 5px 15px rgba(0, 102, 255, 0.15);
        }

        .btn-secondary:hover {
            background: var(--primary);
            color: var(--white);
            transform: translateY(-3px);
        }

        /* LOADER */
        #loader {
            position: fixed;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            z-index: 3000;
            background: var(--white);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .spinner {
            width: 80px;
            height: 80px;
            border: 4px solid rgba(0, 102, 255, 0.1);
            border-top: 4px solid var(--primary);
            border-radius: 50%;
            animation: spin 1.2s cubic-bezier(0.68, -0.55, 0.265, 1.55) infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        /* MODAL */
        .modal {
            display: none;
            position: fixed;
            z-index: 2000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(5px);
            animation: fadeIn 0.3s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .modal-content {
            background: var(--white);
            margin: 10% auto;
            padding: 50px 40px;
            border-radius: 20px;
            width: 90%;
            max-width: 480px;
            text-align: center;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            animation: slideDown 0.4s cubic-bezier(0.68, -0.55, 0.265, 1.55);
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .modal h2 {
            margin-bottom: 15px;
            color: var(--text-dark);
            font-size: 28px;
            font-weight: 800;
        }

        .modal p {
            color: var(--text-light);
            margin-bottom: 35px;
            font-size: 16px;
        }

        .modal-buttons {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .modal-btn {
            padding: 14px 24px;
            font-size: 16px;
            width: 100%;
        }

        .btn-cancel {
            background: #ef4444;
            color: var(--white);
            box-shadow: 0 5px 15px rgba(239, 68, 68, 0.3);
        }

        .btn-cancel:hover {
            background: #dc2626;
            transform: translateY(-2px);
        }

        /* CARDS SECTION */
        .section-title {
            text-align: center;
            margin: 80px 0 60px;
            padding: 0 20px;
        }

        .section-title h2 {
            font-size: 48px;
            font-weight: 900;
            color: var(--text-dark);
            margin-bottom: 15px;
        }

        .section-title p {
            font-size: 18px;
            color: var(--text-light);
            max-width: 600px;
            margin: auto;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            padding: 0 40px;
            max-width: 1400px;
            margin: auto 40px;
        }

        .card {
            background: var(--white);
            border-radius: 20px;
            padding: 40px 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            transition: all 0.3s ease;
            border: 2px solid transparent;
            position: relative;
            overflow: hidden;
        }

        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            transform: scaleX(0);
            transform-origin: left;
            transition: transform 0.3s ease;
        }

        .card:hover::before {
            transform: scaleX(1);
        }

        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
            border-color: rgba(0, 102, 255, 0.1);
        }

        .card-icon {
            font-size: 48px;
            color: var(--primary);
            margin-bottom: 20px;
            display: inline-block;
            width: 70px;
            height: 70px;
            background: linear-gradient(135deg, rgba(0, 102, 255, 0.1), rgba(0, 212, 255, 0.05));
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .card h3 {
            color: var(--text-dark);
            margin-bottom: 15px;
            font-size: 22px;
            font-weight: 800;
        }

        .card p {
            color: var(--text-light);
            font-size: 15px;
            line-height: 1.8;
            margin-bottom: 10px;
        }

        .card .fee {
            color: var(--primary);
            font-weight: 700;
            font-size: 18px;
            margin: 15px 0;
        }

        .card .availability {
            background: rgba(0, 102, 255, 0.05);
            padding: 12px;
            border-radius: 10px;
            font-size: 14px;
            color: var(--primary);
            font-weight: 600;
            margin-top: 15px;
        }

        /* FOOTER */
        footer {
            background: linear-gradient(135deg, var(--text-dark), #0f172a);
            padding: 50px 40px;
            text-align: center;
            color: var(--white);
            margin-top: 80px;
        }

        footer p {
            font-size: 15px;
            opacity: 0.9;
            margin-bottom: 15px;
        }

        footer .contact-info {
            display: flex;
            justify-content: center;
            gap: 30px;
            flex-wrap: wrap;
            margin-top: 20px;
        }

        footer .contact-info a {
            color: var(--secondary);
            text-decoration: none;
            transition: color 0.3s;
        }

        footer .contact-info a:hover {
            color: var(--white);
        }

        /* RESPONSIVE */
        @media (max-width: 768px) {
            nav {
                flex-direction: column;
                padding: 15px 20px;
            }

            nav ul {
                flex-direction: column;
                gap: 15px;
                width: 100%;
                margin-top: 20px;
            }

            .hero {
                padding: 80px 20px 60px;
                min-height: auto;
            }

            .hero h1 {
                font-size: 42px;
            }

            .hero p {
                font-size: 18px;
            }

            .hero-buttons {
                flex-direction: column;
                align-items: center;
            }

            .btn {
                width: 100%;
                max-width: 300px;
            }

            .cards {
                grid-template-columns: 1fr;
                padding: 0 20px;
                margin: auto 20px;
            }

            .section-title h2 {
                font-size: 36px;
            }

            .modal-content {
                margin: 30% auto;
                padding: 35px 25px;
            }
        }
    </style>
</head>
<body>

<!-- LOADER -->
<div id="loader"><div class="spinner"></div></div>

<!-- NAVBAR -->
<nav>
    <div class="logo">
        <i class="fas fa-hospital"></i> Smart Hospital
    </div>
    <ul>
        <li><a href="#home">Home</a></li>
        <li><a href="#services">Services</a></li>
        <li><a href="#doctors">Doctors</a></li>
        <li><a href="#contact">Contact</a></li>
    </ul>
</nav>

<!-- HERO -->
<section class="hero" id="home">
    <div class="hero-content">
        <h1>Your Health is Our Priority</h1>
        <p>Book appointments, consult with expert doctors, and manage your health seamlessly with Smart Hospital's intelligent healthcare platform.</p>
        <div class="hero-buttons">
            <button class="btn btn-primary" onclick="openModal()">
                <i class="fas fa-calendar-check"></i> Book Appointment
            </button>
            <button class="btn btn-secondary" onclick="document.getElementById('services').scrollIntoView()">
                <i class="fas fa-stethoscope"></i> Learn More
            </button>
        </div>
    </div>
</section>

<!-- MODAL -->
<div id="appointmentModal" class="modal">
    <div class="modal-content">
        <h2>Welcome Back!</h2>
        <p>Are you a new patient or returning for a follow-up?</p>
        <div class="modal-buttons">
            <button class="btn btn-primary modal-btn" onclick="window.location.href='http://localhost:9993/patienRegis'">
                <i class="fas fa-user-plus"></i> New Patient
            </button>
            <button class="btn btn-primary modal-btn" onclick="window.location.href='http://localhost:9993/Patientlog'">
                <i class="fas fa-sign-in-alt"></i> Existing Patient
            </button>
            <button class="btn btn-cancel modal-btn" onclick="closeModal()">Cancel</button>
        </div>
    </div>
</div>

<!-- SERVICES SECTION -->
<section id="services">
    <div class="section-title">
        <h2>Our Services & Experts</h2>
        <p>Experience world-class healthcare with our dedicated team of specialists</p>
    </div>

    <div class="cards">
        <div class="card">
            <div class="card-icon">
                <i class="fas fa-hospital"></i>
            </div>
            <h3>About Hospital</h3>
            <p>Smart Hospital is a state-of-the-art healthcare facility with cutting-edge medical technology and a patient-first approach. Available 24/7 for emergency support.</p>
        </div>

        <div class="card">
            <div class="card-icon">
                <i class="fas fa-heart"></i>
            </div>
            <h3>Dr. Rahul Sharma</h3>
            <p><strong>Cardiology Specialist</strong></p>
            <p>Expert in cardiac care and heart disease treatment with 15+ years of experience.</p>
            <div class="fee">₹800 Consultation</div>
            <div class="availability">
                <i class="fas fa-clock"></i> Mon-Fri, 10AM - 4PM
            </div>
        </div>

        <div class="card">
            <div class="card-icon">
                <i class="fas fa-child"></i>
            </div>
            <h3>Dr. Ananya Verma</h3>
            <p><strong>Pediatrics Specialist</strong></p>
            <p>Specialized in child healthcare and developmental medicine. Compassionate care for your little ones.</p>
            <div class="fee">₹600 Consultation</div>
            <div class="availability">
                <i class="fas fa-clock"></i> Tue-Sat, 9AM - 3PM
            </div>
        </div>

        <div class="card">
            <div class="card-icon">
                <i class="fas fa-bone"></i>
            </div>
            <h3>Dr. Suresh Kumar</h3>
            <p><strong>Orthopedics Specialist</strong></p>
            <p>Expert in bone, joint, and muscle disorders. Get back on your feet with expert care.</p>
            <div class="fee">₹700 Consultation</div>
            <div class="availability">
                <i class="fas fa-clock"></i> Mon-Thu, 11AM - 5PM
            </div>
        </div>
    </div>
</section>

<!-- FOOTER -->
<footer id="contact">
    <p>&copy; 2025 Smart Hospital. All rights reserved.</p>
    <div class="contact-info">
        <span><i class="fas fa-envelope"></i> <a href="mailto:info@smarthospital.com">info@smarthospital.com</a></span>
        <span><i class="fas fa-phone"></i> <a href="tel:+919876543210">+91 9876543210</a></span>
        <span><i class="fas fa-map-marker-alt"></i> City Heart Hospital, Metro City</span>
    </div>
</footer>

<script>
    // LOADER
    window.addEventListener('load', () => {
        setTimeout(() => {
            document.getElementById('loader').style.display = 'none';
        }, 800);
    });

    // MODAL
    function openModal() {
        document.getElementById('appointmentModal').style.display = 'block';
    }

    function closeModal() {
        document.getElementById('appointmentModal').style.display = 'none';
    }

    window.onclick = function(event) {
        const modal = document.getElementById('appointmentModal');
        if (event.target === modal) {
            modal.style.display = 'none';
        }
    }

    // SMOOTH SCROLL CLOSE MODAL
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function() {
            closeModal();
        });
    });
</script>

</body>
</html>