<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Login - Smart Hospital</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        body {
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: "Poppins", sans-serif;
        }

        .login-card {
            background: #fff;
            border-radius: 15px;
            width: 400px;
            padding: 40px 30px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.25);
            position: relative;
        }

        .login-card h3 {
            color: #6a11cb;
            text-align: center;
            margin-bottom: 25px;
            font-weight: 700;
        }

        .input-group { position: relative; margin-bottom: 20px; }
        .input-icon {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #6a11cb;
        }

        .form-control {
            border-radius: 10px;
            height: 45px;
            padding-left: 45px;
            border: 1px solid #ccc;
        }

        .form-control:focus {
            border-color: #6a11cb;
            box-shadow: 0 0 8px rgba(106,17,203,0.5);
            outline: none;
        }

        .btn-gradient {
            width: 100%;
            background: linear-gradient(45deg, #6a11cb, #2575fc);
            color: #fff;
            font-weight: 600;
            border: none;
            border-radius: 10px;
            padding: 14px;
            transition: all 0.3s ease;
        }

        .btn-gradient:hover {
            transform: scale(1.05);
            box-shadow: 0 0 15px rgba(37,117,252,0.5);
        }

        .error-msg { color: #ff4b5c; font-size: 0.9rem; text-align: center; margin-bottom: 10px; }
        .success-msg { color: #28a745; font-size: 0.9rem; text-align: center; margin-bottom: 10px; }

        .form-check-label { font-size: 0.85rem; }
        .show-pass-btn {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: #6a11cb;
            cursor: pointer;
        }

        p.text-center a {
            color: #6a11cb;
            text-decoration: none;
        }

        p.text-center a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="login-card">
    <h3>Admin Login</h3>

    <c:if test="${not empty error}">
        <div class="error-msg">${error}</div>
    </c:if>

    <c:if test="${not empty message}">
        <div class="success-msg">${message}</div>
    </c:if>

    <form action="adminLogin" method="post">
        <!-- Email -->
        <div class="input-group">
            <i class="fa-solid fa-envelope input-icon"></i>
            <input type="email" name="email" class="form-control" placeholder="Admin Email" required>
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
            <input type="checkbox" class="form-check-input" name="remember" id="rememberMe">
            <label class="form-check-label" for="rememberMe">Remember Me</label>
        </div>

        <button type="submit" class="btn btn-gradient">Login</button>
    </form>

    <p class="text-center mt-3" style="font-size:0.85rem;">
        Back to <a href="index.jsp">Home</a>
    </p>
</div>

<script>
    function togglePassword() {
        const password = document.getElementById('password');
        const eyeIcon = document.getElementById('eyeIcon');
        if (password.type === 'password') {
            password.type = 'text';
            eyeIcon.classList.remove('fa-eye');
            eyeIcon.classList.add('fa-eye-slash');
        } else {
            password.type = 'password';
            eyeIcon.classList.remove('fa-eye-slash');
            eyeIcon.classList.add('fa-eye');
        }
    }
</script>
</body>
</html>
