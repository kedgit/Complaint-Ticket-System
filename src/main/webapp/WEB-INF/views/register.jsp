<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Register</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #eef1f7;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .register-box {
        background: #fff;
        padding: 25px;
        width: 360px;
        border-radius: 8px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }

    .register-box h2 {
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
        color: #555;
        font-size: 18px;
    }

    .toggle-password {
        position: absolute;
        right: 10px;
        top: 50%;
        transform: translateY(-50%);
        cursor: pointer;
        font-size: 18px;
        color: #555;
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background: #28a745;
        border: none;
        color: white;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background: #1e7e34;
    }
</style>

</head>
<body>

<div class="register-box">
    <h2>Create Account</h2>

    <form action="/register" method="post" onsubmit="return validatePasswords()">

        <!-- Name -->
        <div class="input-group">
            <span class="icon">👤</span>
            <input type="text" name="name" placeholder="Full Name" required>
        </div>

        <!-- Email -->
        <div class="input-group">
            <span class="icon">📧</span>
            <input type="email" name="email" placeholder="Email Address" required>
        </div>

        <!-- Password -->
        <div class="input-group">
            <span class="icon">🔒</span>
            <input type="password" id="password" name="password" placeholder="Create Password" required>
            <span class="toggle-password" onclick="togglePassword('password', this)">👁️</span>
        </div>

        <!-- Confirm Password -->
        <div class="input-group">
            <span class="icon">🔒</span>
            <input type="password" id="confirm_password" name="confirm_password" placeholder="Confirm Password" required>
            <span class="toggle-password" onclick="togglePassword('confirm_password', this)">👁️</span>
        </div>

        <input type="submit" value="Register">
    </form>
</div>

<script>
function togglePassword(fieldId, icon) {
    const field = document.getElementById(fieldId);

    if (field.type === "password") {
        field.type = "text";
        icon.textContent = "🙈";  // changed icon for hide
    } else {
        field.type = "password";
        icon.textContent = "👁️"; // changed icon for show
    }
}

function validatePasswords() {
    let p1 = document.getElementById("password").value;
    let p2 = document.getElementById("confirm_password").value;

    if (p1 !== p2) {
        alert("Passwords do not match!");
        return false;   // ❌ Stop form submission (stay on same page)
    }

    // If matched → redirect to login page
    
    return true; 
}

</script>


</body>
</html>
