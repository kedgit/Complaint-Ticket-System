<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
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
        
        /* ===== Left Side Panel ===== */
.sidebar {
    position: fixed;
    top: 14vh; /* below header */
    left: 0;
    width: 220px;
    height: calc(100vh - 10vh);
    background: #1f2937;
    padding: 20px 10px;
    box-shadow: 2px 0 8px rgba(0,0,0,0.2);
}

.sidebar button {
    width: 100%;
    padding: 12px;
    margin-bottom: 15px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 15px;
    cursor: pointer;
    transition: 0.3s;
}

.sidebar button:hover {
    background: #1d4ed8;
}

/* ===== Dashboard Cards ===== */
.dashboard-container {
    margin-left: 240px;
    padding: 30px;
}

.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 20px;
    margin-top: 20px;
     
}

.card {
    background:#87CEEB;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    text-align: center;
    transition: transform 0.3s ease, background-color 0.3s ease;
}

.card h3 {
    margin: 0;
    font-size: 18px;
    color: #555;
}

.card p {
    font-size: 32px;
    font-weight: bold;
    margin-top: 10px;
    font-color: #2563eb;
}
 
.card:hover{
 	transform: scale(1.08);
	background:black;
	
}  
.card:hover h3,p {
    color: white;
}
    
/* ===== Modern Responsive Table ===== */
.table-container {
    margin-left: 240px; /* matches sidebar */
    padding: 30px;
    overflow-x: auto;
}

.modern-table {
    width: 100%;
    border-collapse: collapse;
    background: #ffffff;
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
}

.modern-table thead {
    background: #1f2937;
    color: white;
}

.modern-table th,
.modern-table td {
    padding: 14px 16px;
    text-align: center;
    font-size: 15px;
}

.modern-table tbody tr {
    transition: background 0.3s ease;
}

.modern-table tbody tr:nth-child(even) {
    background: #f9fafb;
}

.modern-table tbody tr:hover {
    background: #e0f2fe;
}

/* ===== Status Badges ===== */
.status {
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 13px;
    font-weight: bold;
}

.status.pending {
    background: #fef3c7;
    color: #92400e;
}

.status.solved {
    background: #dcfce7;
    color: #166534;
}

.status.assigned {
    background: #dbeafe;
    color: #1e40af;
}

/* ===== Action Buttons ===== */
.action-btn {
    padding: 7px 14px;
    border-radius: 6px;
    border: none;
    font-size: 14px;
    cursor: pointer;
    transition: 0.3s;
    margin: 0 4px;
}

.edit-btn {
    background: #22c55e;
    color: white;
}

.edit-btn:hover {
    background: #16a34a;
}

.delete-btn {
    background: #ef4444;
    color: white;
}

.delete-btn:hover {
    background: #dc2626;
}

    
    </style>
</head>
<body>
    <div class="header">
    	<h1>ManageComplaints</h1>
        <h2>Welcome to Admin DashBoard</h2>
        <div class="user-greeting">
            Hey <c:out value="${user.name}" />
        </div>
        <div class="logout-container">
        	<button class="logoutbutton" onclick="window.location.href='/logout'">Logout</button>
    	</div>
        
    </div>
    
    <!-- ===== Left Sidebar ===== -->
<div class="sidebar">
    <button onclick="window.location.href='/admindashboard/allusers'">Users</button>
    <button onclick="window.location.href='/admindashboard/viewticketbyadmin'">View Tickets</button>
    <form action="/admindashboard/AddStaff" method="post">
    	<button type="submit" class="btn btn-delete"> Add Staff</button>
    </form>
    
    
</div>

<!-- ===== Dashboard Cards Section ===== -->
<div class="dashboard-container">
    <div class="cards">

        <div class="card">
            <h3>Total Tickets</h3>
            <p>${totalCount}</p>
        </div>

        <div class="card">
    		<h3>Pending Tickets</h3>
    		<p>${pendingCount}</p>
		</div>

        <div class="card">
            <h3>Closed Tickets</h3>
            <p>${solvedCount}</p>
        </div>

        <div class="card">
            <h3>Assigned Tickets</h3>
            <p>${assignedCount}</p>
        </div>

    </div>
</div>
    
    <div id="delticketToast" class="toast">
    	Ticket Deleted successfully !
	</div>
   
	
    <div id="ticketToast" class="toast">
    	User Deleted successfully !
	</div>



	<script>
	const urlParams = new URLSearchParams(window.location.search);
	if (urlParams.get('delete') === '1') {

	    const toast = document.getElementById("ticketToast");

	    // Show popup
	    toast.classList.add("show");

	    // Hide after 15 seconds
	    setTimeout(() => {
	        toast.classList.remove("show");
	    }, 5000);
	}
	
	if (urlParams.get('Ticketdelete') === '1') {

	    const toast = document.getElementById("delticketToast");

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
