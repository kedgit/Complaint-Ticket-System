<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Users</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
    	/* General button styles */
.btn {
    padding: 5px 12px;
    font-size: 14px;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    margin-right: 5px;
}

/* Edit button */
.btn-edit {
    background-color: #4CAF50; /* green */
    color: white;
}

.btn-edit:hover {
    background-color: #45a049;
}

/* Delete button */
.btn-delete {
    background-color: #f44336; /* red */
    color: white;
}

.btn-delete:hover {
    background-color: #d32f2f;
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
<div class="container mt-5">
    <h2 class="mb-4">All Users</h2>

    <table class="table table-striped table-hover table-bordered">
        <thead class="table-dark">
            <tr>
                <th>User ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Password</th>
                <th>Role</th>
                <th>Actions</th>
                
            </tr>
        </thead>
        <tbody>
            <c:forEach var="user" items="${users}">
                <tr>
                    <td>${user.userId}</td>
                    <td>${user.name}</td>
                    <td>${user.email}</td>
                    <td>${user.password}</td>
                    <td>${user.role}</td>
                    <td>
    <!-- Edit button -->
    <button type="button" class="btn btn-edit"
            onclick="window.location.href='/admindashboard/editUser/${user.userId}'">
        Edit
    </button>

    <!-- Delete button (POST) -->
    <form action="/admindashboard/deleteUser/${user.userId}" method="post" style="display:inline">
    	<button type="submit" class="btn btn-delete">Delete</button>
	</form>

</td>

                </tr>
            </c:forEach>
        </tbody>
    </table>

	
    <a href="/admindashboard" class="btn btn-primary mt-3">Back to Dashboard</a>
    
</div>

<div id="ticketToast" class="toast">
    	User Added successfully !
	</div>
<script>
	const urlParams = new URLSearchParams(window.location.search);
	if (urlParams.get('added') === '1') {

	    const toast = document.getElementById("ticketToast");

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
