<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Patient Login | Smart Hospital</title>

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

    <style>
        body {
            min-height: 100vh;
            background: 
                linear-gradient(rgba(0, 70, 140, 0.65), rgba(0, 70, 140, 0.65)),
                url("https://images.unsplash.com/photo-1586773860418-d37222d8fce3") center/cover no-repeat;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: "Poppins", sans-serif;
        }

        .login-card {
            width: 420px;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 18px;
            padding: 35px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.3);
        }

        .login-card h3 {
            text-align: center;
            color: #0d6efd;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .login-card p {
            text-align: center;
            font-size: 0.9rem;
            color: #6c757d;
            margin-bottom: 25px;
        }

        .input-group {
            position: relative;
            margin-bottom: 18px;
        }

        .input-icon {
            position: absolute;
            top: 50%;
            left: 14px;
            transform: translateY(-50%);
            color: #0d6efd;
            font-size: 1rem;
        }

        .form-control {
            height: 45px;
            padding-left: 42px;
            border-radius: 12px;
        }

        .show-pass-btn {
            position: absolute;
            top: 50%;
            right: 12px;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: #0d6efd;
            cursor: pointer;
        }

        .btn-login {
            width: 100%;
            padding: 12px;
            border-radius: 12px;
            border: none;
            font-weight: 600;
            background: linear-gradient(45deg, #0d6efd, #198754);
            color: white;
            transition: 0.3s;
        }

        .btn-login:hover {
            transform: scale(1.03);
            box-shadow: 0 8px 20px rgba(13,110,253,0.4);
        }

        .error-msg {
            color: #dc3545;
            font-size: 0.9rem;
            text-align: center;
            margin-bottom: 10px;
        }

        .success-msg {
            color: #198754;
            font-size: 0.9rem;
            text-align: center;
            margin-bottom: 10px;
        }

        .form-check-label {
            font-size: 0.85rem;
        }

        .footer-text {
            text-align: center;
            font-size: 0.85rem;
            margin-top: 18px;
        }

        .footer-text a {
            color: #0d6efd;
            text-decoration: none;
            font-weight: 500;
        }
    </style>
</head>

<body>

<div class="login-card">
    <h3><i class="fa-solid fa-hospital-user"></i> Patient Login</h3>
    <p>Access your Smart Hospital account</p>

    <c:if test="${not empty error}">
        <div class="error-msg">${error}</div>
    </c:if>

    <c:if test="${not empty message}">
        <div class="success-msg">${message}</div>
    </c:if>

    <form action="Patientlogin" method="post">

        <!-- Email -->
        <div class="input-group">
            <i class="fa-solid fa-envelope input-icon"></i>
            <input type="email" name="email" class="form-control" placeholder="Patient Email" required>
        </div>

        <!-- Password -->
        <div class="input-group">
            <i class="fa-solid fa-lock input-icon"></i>
            <input type="password" id="password" name="password" class="form-control" placeholder="Password" required>
            <button type="button" class="show-pass-btn" onclick="togglePassword()">
                <i class="fa-solid fa-eye" id="eyeIcon"></i>
            </button>
        </div>

        <!-- Remember Me -->
        <div class="form-check mb-3">
            <input class="form-check-input" type="checkbox" id="rememberMe" name="remember">
            <label class="form-check-label" for="rememberMe">Remember Me</label>
        </div>

        <button type="submit" class="btn btn-login">Login</button>
    </form>

    <div class="footer-text">
        Don’t have an account? <a href="register.jsp">Register as Patient</a>
    </div>
</div>

<script>
    function togglePassword() {
        const pass = document.getElementById("password");
        const icon = document.getElementById("eyeIcon");

        if (pass.type === "password") {
            pass.type = "text";
            icon.classList.replace("fa-eye", "fa-eye-slash");
        } else {
            pass.type = "password";
            icon.classList.replace("fa-eye-slash", "fa-eye");
        }
    }
</script>

</body>
</html>
