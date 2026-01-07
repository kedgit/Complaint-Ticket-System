<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Assigned Tickets</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style type="text/css">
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
    	
    </style>
    
</head>
<body class="bg-light">

<div class="header">
    	<h1>Tickets</h1>
        <h2>Welcome to User StaffBoard</h2>
        <div class="user-greeting">
            Hey <c:out value="${loggedUser.name}" />
        </div>
        <div class="logout-container">
        	<button class="logoutbutton" onclick="window.location.href='/logout'">Logout</button>
    	</div>
        
</div>

<div class="container mt-5">
    <h3 class="mb-4 text-center">My Assigned Tickets</h3>

    <c:if test="${empty assignedTickets}">
        <div class="alert alert-info text-center">
            No tickets assigned to you.
        </div>
    </c:if>

    <c:if test="${not empty assignedTickets}">
        <table class="table table-bordered table-hover shadow-sm">
            <thead class="table-dark">
                <tr>
                    <th>Sr.No</th>
                    <th>Ticket Number</th>
                    <th>Created By</th>
                    <th>Title</th>
                    <th>Description</th>
                    <th>Assigned Date</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="at" items="${assignedTickets}" varStatus="loop">
                    <tr>
                        <td>${loop.index + 1}</td>
                        <td>${at.ticket.ticketNumber}</td>
                        <td>${at.createdBy.userId}</td>
                        <td>${at.ticket.title}</td>                     
                        <td>${at.ticket.description}</td>
                        <td>${at.assignDate}</td>
                        <td>
                            <form action="${pageContext.request.contextPath}/staff/update-status" method="post" class="d-flex">
                                <input type="hidden" name="assignId" value="${at.assignId}"/>
                                <select name="status" class="form-select me-2">
                                    <option value="Assigned" ${at.status == 'Assigned' ? 'selected' : ''}>Assigned</option>
                                    <option value="Pending" ${at.status == 'Pending' ? 'selected' : ''}>Pending</option>
                                    <option value="In Progress" ${at.status == 'In Progress' ? 'selected' : ''}>In Progress</option>
                                    <option value="Closed" ${at.status == 'Closed' ? 'selected' : ''}>Closed</option>
                                </select>
                                <button type="submit" class="btn btn-success btn-sm">Update</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>
</div>

</body>
</html>
