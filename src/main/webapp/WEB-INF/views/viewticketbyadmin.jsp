<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Tickets Dashboard</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f5f6fa;
        }
        .dashboard-container {
            max-width: 1000px;
            margin: 50px auto;
            padding: 30px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        h2 {
            margin-bottom: 30px;
        }
        .table thead {
            background-color: #007bff;
            color: white;
        }
        .table tbody tr:hover {
            background-color: #f1f1f1;
        }
        .status-pending {
            color: #ffc107;
            font-weight: bold;
        }
        .status-resolved {
            color: #28a745;
            font-weight: bold;
        }
        
        /* ===== Action Buttons ===== */
.action-btn {
    padding: 7px 14px;
    border-radius: 6px;
    text-decoration: none;
    font-size: 14px;
    font-weight: 500;
    margin-right: 6px;
    transition: 0.3s ease;
    display: inline-block;
}

.edit-btn {
    background-color: #22c55e;
    color: white;
}

.edit-btn:hover {
    background-color: #16a34a;
}

.delete-btn {
    background-color: #ef4444;
    color: white;
}

.delete-btn:hover {
    background-color: #dc2626;
}
        
        
    </style>
</head>
<body>

<div class="dashboard-container">
    <h2>All Tickets</h2>
    <table class="table table-striped table-hover">
        <thead>
            <tr>
                <th>Ticket Number</th>
                <th>Title</th>
                <th>Status</th>
                <th>Date</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="t" items="${ticketsList}">
    <tr>
        <td>${t.ticketNumber}</td>
        <td>${t.title}</td>
        <td>
            <span class="${t.status == 'Pendding' ? 'status-pending' : 'status-resolved'}">
                ${t.status}
            </span>
        </td>
        <td>${t.createdate}</td>

        <!-- Action Buttons -->
        <td>
        	
            <a href="/admindashboard/viewticketbyadmin/editTicket?id=${t.ticketNumber}" class="action-btn edit-btn">
                Open
            </a>
			
			<a href="/admindashboard/assign/${t.ticketNumber}" class="action-btn edit-btn" style="background-color: blue">
    			Assign Staff
			</a>


            
            <form action="${pageContext.request.contextPath}/admindashboard/viewticketbyadmin/deleteTicket" method="post" class="action-btn" onsubmit="return confirm('Are you sure?')">
    
    			<input type="hidden" name="ticketNumber" value="${t.ticketNumber}" />
    
    			<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
    
    			<button type="submit" class="action-btn delete-btn">Delete</button>
			</form>

        </td>
    </tr>
</c:forEach>

        </tbody>
    </table>
     <a href="/admindashboard" class="btn btn-primary mt-3">Back to Dashboard</a>
</div>

<!-- Bootstrap JS (Optional for interactive components) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
