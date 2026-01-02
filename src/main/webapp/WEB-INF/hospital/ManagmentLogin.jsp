<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Smart Hospital Staff Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        /* RESET */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Poppins", "Segoe UI", sans-serif;
        }

        /* BODY BACKGROUND (BETTER COLOR TONE) */
        body {
            min-height: 100vh;
            background:
                linear-gradient(
                    rgba(9, 30, 66, 0.65),
                    rgba(9, 30, 66, 0.65)
                ),
                url("https://images.unsplash.com/photo-1586773860418-d37222d8fce3?auto=format&fit=crop&w=1950&q=80")
                no-repeat center/cover;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* LOGIN CARD */
        .login-container {
            background: rgba(255, 255, 255, 0.94);
            width: 420px;
            padding: 40px;
            border-radius: 22px;
            box-shadow: 0 25px 60px rgba(0,0,0,0.35);
            animation: fadeIn 0.6s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(18px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .login-container h2 {
            text-align: center;
            color: #0d6efd;
            margin-bottom: 6px;
            font-weight: 700;
        }

        .subtitle {
            text-align: center;
            color: #6c757d;
            margin-bottom: 28px;
            font-size: 0.9rem;
        }

        /* FORM GROUP */
        .form-group {
            position: relative;
            margin-bottom: 20px;
        }

        .form-group i {
            position: absolute;
            top: 50%;
            left: 16px;
            transform: translateY(-50%);
            color: #0d6efd;
            font-size: 18px;
        }

        .form-control {
            width: 100%;
            height: 50px;
            padding-left: 46px;
            border-radius: 14px;
            border: 2px solid #dee2e6;
            font-size: 0.95rem;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: #0d6efd;
            outline: none;
            box-shadow: 0 0 0 4px rgba(13,110,253,0.15);
        }

        /* PASSWORD TOGGLE */
        .toggle-password {
            position: absolute;
            right: 16px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #0d6efd;
        }

        /* REMEMBER ME */
        .remember {
            display: flex;
            align-items: center;
            margin-bottom: 22px;
            font-size: 0.9rem;
            color: #495057;
        }

        .remember input {
            margin-right: 8px;
            accent-color: #0d6efd;
        }

        /* LOGIN BUTTON */
        .btn-login {
            width: 100%;
            height: 52px;
            background: linear-gradient(135deg, #0d6efd, #084298);
            border: none;
            color: #fff;
            font-size: 1rem;
            font-weight: 600;
            border-radius: 16px;
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .btn-login:hover:not(:disabled) {
            transform: translateY(-2px);
            box-shadow: 0 14px 30px rgba(13,110,253,0.45);
        }

        .btn-login:disabled {
            cursor: not-allowed;
        }

        /* PREMIUM LOADING STATE */
        .btn-login.loading span {
            opacity: 0;
        }

        .loader {
            position: absolute;
            inset: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            color: #fff;
            font-weight: 600;
        }

        .spinner {
            width: 22px;
            height: 22px;
            border: 3px solid rgba(255,255,255,0.35);
            border-top: 3px solid #fff;
            border-radius: 50%;
            animation: spin 0.8s linear infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        /* REGISTER */
        .register {
            text-align: center;
            margin-top: 22px;
            font-size: 0.9rem;
            color: #6c757d;
        }

        .register a {
            color: #0d6efd;
            font-weight: 600;
            text-decoration: none;
        }

        .register a:hover {
            text-decoration: underline;
        }

        /* RESPONSIVE */
        @media (max-width: 480px) {
            .login-container {
                width: 92%;
                padding: 30px;
            }
        }
    </style>
</head>
<body>

<div class="login-container">
    <h2><i class="fa-solid fa-hospital"></i> Smart Hospital</h2>
    <p class="subtitle">Staff Login Portal</p>

    <form action="Stafflogin" method="post" id="loginForm">

        <!-- EMAIL -->
        <div class="form-group">
            <i class="fa-solid fa-envelope"></i>
            <input type="email" name="email" class="form-control" placeholder="Email Address" required>
        </div>

        <!-- PASSWORD -->
        <div class="form-group">
            <i class="fa-solid fa-lock"></i>
            <input type="password" id="password" name="password" class="form-control" placeholder="Password" required>
            <span class="toggle-password" onclick="togglePassword()">
                <i class="fa-solid fa-eye" id="eyeIcon"></i>
            </span>
        </div>

        <!-- REMEMBER -->
        <div class="remember">
            <input type="checkbox" id="rememberMe" name="remember">
            <label for="rememberMe">Remember Me</label>
        </div>

        <!-- LOGIN BUTTON -->
        <button type="submit" class="btn-login" id="loginBtn">
            <span><i class="fa-solid fa-right-to-bracket"></i> Login</span>
            <div class="loader" style="display:none;">
                <div class="spinner"></div>
                Logging in...
            </div>
        </button>
    </form>

    <div class="register">
        Don't have an account? <a href="register.jsp">Register here</a>
    </div>
</div>

<script>
    function togglePassword() {
        const password = document.getElementById("password");
        const eye = document.getElementById("eyeIcon");

        if (password.type === "password") {
            password.type = "text";
            eye.classList.replace("fa-eye", "fa-eye-slash");
        } else {
            password.type = "password";
            eye.classList.replace("fa-eye-slash", "fa-eye");
        }
    }

    document.getElementById("loginForm").addEventListener("submit", function () {
        const btn = document.getElementById("loginBtn");
        btn.disabled = true;
        btn.classList.add("loading");
        btn.querySelector("span").style.display = "none";
        btn.querySelector(".loader").style.display = "flex";
    });
</script>

</body>
</html>
