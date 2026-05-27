<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Staff/User</title>
    <style>
        /* Reset & base styles */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(120deg, #f0f4f8, #d9e2ec);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .container {
            background-color: #ffffff;
            padding: 40px 35px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 500px;
            transition: transform 0.3s;
        }

        .container:hover {
            transform: translateY(-5px);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
            font-size: 28px;
        }

        .form-group {
            margin-bottom: 20px;
            display: flex;
            flex-direction: column;
            
        }

        label, form:label {
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
        }

        input, select, form\:input, form\:password, form\:select {
    height: 50px; /* or any value you want */
    padding: 0 15px; /* horizontal padding only */
    font-size: 16px;
    border-radius: 8px;
    border: 1px solid #ccc;
    width: 100%;
}


        input:focus, select:focus, form\\:input:focus, form\\:password:focus, form\\:select:focus {
            border-color: #4CAF50;
            
            box-shadow: 0 0 8px rgba(76, 175, 80, 0.3);
            outline: none;
        }

        form:select {
            cursor: pointer;
        }
        
        button {
            background-color: #4CAF50;
            color: #fff;
            border: none;
            padding: 14px 25px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s, transform 0.2s;
            width: 100%;
        }

        button:hover {
            background-color: #45a049;
            transform: scale(1.02);
        }

        .form-footer {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
            color: #777;
        }

        /* Responsive */
        @media (max-width: 600px) {
            .container {
                padding: 30px 20px;
            }
            h2 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Add Staff/User</h2>

    <form:form modelAttribute="user" method="post" action="${pageContext.request.contextPath}/admindashboard/AddStaff">

        <div class="form-group">
            <form:label path="name">Name</form:label>
            <form:input path="name" placeholder="Enter full name" required="required" />
        </div>

        <div class="form-group">
            <form:label path="email">Email</form:label>
            <form:input path="email" placeholder="Enter email" required="required" />
        </div>

        <div class="form-group">
            <form:label path="password">Password</form:label>
            <form:password path="password" placeholder="Enter password" required="required" />
        </div>

        <div class="form-group">
            <form:label path="confirm_password">Confirm Password</form:label>
            <form:password path="confirm_password" placeholder="Confirm password" required="required" />
        </div>

        <div class="form-group">
            <form:label path="role">Role</form:label>
            <form:select path="role">
                <form:option value="" label="-- Select Role --"/>
                <form:option value="customer" label="customer"/>
                <form:option value="staff" label="staff"/>
                <form:option value="admin" label="admin"/>
            </form:select>
        </div>

        <div class="form-group">
            <button type="submit">Add Staff</button>
        </div>

    </form:form>

    <div class="form-footer">
        &copy; 2025 Company Name
    </div>
</div>

</body>
</html>
