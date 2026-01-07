<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Assign Ticket</title>

    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-sm">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0">Assign Ticket To Staff</h4>
        </div>

        <div class="card-body">
            <form action="${pageContext.request.contextPath}/tickets/assign" method="post">

                <!-- Hidden Ticket ID -->
                <input type="hidden" name="ticketId" value="${ticket.ticketNumber}" />
                
                 <!-- Ticket ID Display -->
                <div class="mb-3">
                    <label class="form-label">Ticket ID</label>
                    <input type="text"
                    		name="ticketNumber"
                           class="form-control"
                           value="${ticket.ticketNumber}"
                           readonly>
                </div>

                <!-- Created By -->
                <div class="mb-3">
                    <label class="form-label">Created By</label>
                    <input type="text"
                    		name="createdBy"
                           class="form-control"
                           value="${ticket.createdBy.userId}"
                           readonly>
                </div>

                <!-- Assign Date -->
                <div class="mb-3">
                    <label class="form-label">Assign Date</label>
                    <input type="text"
                    		name="date"
                           class="form-control"
                           value="${currentDate}"
                           readonly>
                </div>

                <!-- Status -->
                <div class="mb-3">
                    <label class="form-label">Status</label>
                    <select name="status" class="form-select">
                        <option value="Open" ${ticket.status == 'Open' ? 'selected' : ''}>Open</option>
                        <option value="Assigned" ${ticket.status == 'Assigned' ? 'selected' : ''}>Assigned</option>
                        <option value="Closed" ${ticket.status == 'Closed' ? 'selected' : ''}>Closed</option>
                    </select>
                </div>

                <!-- Assign To Staff -->
                <div class="mb-3">
                    <label class="form-label">Assign To</label>
                    <select name="staffId" class="form-select" required>
                        <option value="">-- Select Staff --</option>
                        <c:forEach var="staff" items="${staffList}">
                            <option value="${staff.userId}">${staff.name}</option>
                        </c:forEach>
                    </select>
                </div>

                <!-- Submit -->
                <div class="d-grid">
                    <button type="submit" class="btn btn-success">
                        Assign Ticket
                    </button>
                </div>

            </form>
        </div>
    </div>
</div>

</body>
</html>
