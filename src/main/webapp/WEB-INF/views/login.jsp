<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Login Page</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f0f2f5;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .login-box {
        background: #fff;
        padding: 25px;
        width: 340px;
        border-radius: 8px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }

    .login-box h2 {
        text-align: center;
        margin-bottom: 20px;
    }

    .input-group {
        position: relative;
        margin-bottom: 15px;
    }

    .input-group input {
        width: 80%;
        padding: 12px 40px;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 15px;
    }

    .input-group .icon {
        position: absolute;
        top: 50%;
        left: 10px;
        transform: translateY(-50%);
        font-size: 18px;
        color: #555;
    }

    .input-group .toggle-password {
        position: absolute;
        right: 10px;
        top: 50%;
        transform: translateY(-50%);
        cursor: pointer;
        color: #555;
        font-size: 18px;
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background: #007bff;
        border: none;
        color: white;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
        margin-top: 10px;
    }

    input[type="submit"]:hover {
        background: #0056b3;
    }
    
        /* Popup (Toast) Style */
        .toast {
            position: fixed;
            top: 20px;
            right: 20px;
            background: #28a745; /* green */
            color: #fff;
            padding: 15px 20px;
            border-radius: 6px;
            font-size: 16px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
            z-index: 9999;
            opacity: 0;
            transform: translateY(-20px);
            transition: opacity 0.4s ease, transform 0.4s ease;
        }

        .toast.show {
            opacity: 1;
            transform: translateY(0);
        }

</style>
</head>
<body>

<div id="registerToast" class="toast">
    User successfully registered!
</div>

<div class="login-box">
    <h2>Login</h2>

    <form action="/login" method="post">

        <!-- Email field -->
        <div class="input-group">
            <span class="icon">📧</span>
            <input type="text" name="email" placeholder="Enter Email" required>
        </div>

        <!-- Password field -->
        <div class="input-group">
            <span class="icon">🔒</span>
            <input type="password" id="password" name="password" placeholder="Enter Password" required>
            <span class="toggle-password" onclick="togglePassword()">👁️</span>
        </div>

        <input type="submit" value="Login">
    </form>
</div>


<script>
function togglePassword() {
    const passField = document.getElementById("password");
    const toggleIcon = document.querySelector(".toggle-password");

    if (passField.type === "password") {
        passField.type = "text";
        toggleIcon.textContent = "🙈"; // Hide icon
    } else {
        passField.type = "password";
        toggleIcon.textContent = "👁️"; // Show icon
    }
}

const urlParams = new URLSearchParams(window.location.search);
if (urlParams.get('success') === '1') {

    const toast = document.getElementById("registerToast");

    // Show popup
    toast.classList.add("show");

    // Hide after 15 seconds
    setTimeout(() => {
        toast.classList.remove("show");
    }, 5000);
}

</script>

</body>
</html>
