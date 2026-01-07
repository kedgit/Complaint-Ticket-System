<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f9f9f9;
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 40px;
            background-color: #87CEEB;
            color: black;
            width: 100%;
            height:7vh;
        }
        .header h2 {
            margin: 0;
            text-align: center;
            flex: 1;
        }
        
        .buttons {
        	display:flex;
        	margin:15px 15px 15px 15px;
        	align-items: center;
        	padding: 20px 40px;
        }
        
        .user-greeting {
            font-weight: bold;
        }
        
        .logout-container {
            display: flex;
            justify-content: flex-end;
            padding: 15px 40px;
        }

        
        
        .button {
            background-color: #228B22;
            color: white;
            padding: 10px 20px;
            margin:10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .button:hover {
            background-color: #87CEEB;
            color:black;
        }
        
        .logoutbutton {
            background-color: #dc3545;
            color: white;
            padding: 10px 20px;
            margin-right:10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .logoutbutton:hover {
            background-color: #c0392b;
        }
        
        /* Popup (Toast) Style */
        .toast {
            position: fixed;
            top: 100px;
            right: 80px;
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
    <div class="header">
    	<h1>Complaint</h1>
        <h2>Welcome to User DashBoard</h2>
        <div class="user-greeting">
            Hey <c:out value="${user.name}" />
        </div>
        <div class="logout-container">
        	<button class="logoutbutton" onclick="window.location.href='/logout'">Logout</button>
    	</div>
        
    </div>
    
    <div class="buttons">
	
		<div>
			<button class="button" onclick="location.href='/userdashboard/viewticketbyuser'" >View All Tickets</button>
		</div>
	
		<div>
			<button class="button" onclick="location.href='/userdashboard/complaintform'">Create Ticket</button>
		</div>

	
	</div>
	
    <div id="ticketToast" class="toast">
    	Ticket Created successfully !
	</div>
	
	<div id="update" class="toast">
    	Ticket Updated successfully !
	</div>
	
	<div id="delete" class="toast">
    	Ticket Deleted successfully !
	</div>
	<script>
	const urlParams = new URLSearchParams(window.location.search);
	if (urlParams.get('success') === '1') {

	    const toast = document.getElementById("ticketToast");

	    // Show popup
	    toast.classList.add("show");

	    // Hide after 15 seconds
	    setTimeout(() => {
	        toast.classList.remove("show");
	    }, 5000);
	}
	
	if (urlParams.get('update') === '1') {

	    const toast = document.getElementById("update");

	    // Show popup
	    toast.classList.add("show");

	    // Hide after 15 seconds
	    setTimeout(() => {
	        toast.classList.remove("show");
	    }, 5000);
	}
	
	if (urlParams.get('delete') === '1') {

	    const toast = document.getElementById("delete");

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
