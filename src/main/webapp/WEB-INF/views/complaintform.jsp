<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Raise a Complaint</title>

    <!-- Bootstrap 5 CDN -->
    <link 
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" 
        rel="stylesheet">

    <style>
        body {
            background: #f4f6f9;
        }
        .form-section {
            background: #fff;
            border-radius: 10px;
            padding: 30px;
            margin-top: 40px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }
        .form-title {
            font-weight: 600;
            color: #333;
        }
    </style>
</head>

<body>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="form-section">

                <h3 class="form-title mb-4">
                    ${editMode ? 'Edit Complaint' : 'Raise a Complaint'}
                </h3>

                <form action="${editMode ? '/userdashboard/complaintform/update' : '/userdashboard/complaintform/save'}" method="post">

                    <!-- Hidden ticket number for edit -->
                    <c:if test="${editMode}">
                        <input type="hidden" name="ticketNumber" value="${tickets.ticketNumber}" />
                    </c:if>

                    <!-- Complaint Title -->
                    <div class="mb-3">
                        <label class="form-label">Complaint Title</label>
                        <input type="text" name="title" class="form-control" 
                               placeholder="Enter complaint title" required
                               value="${editMode ? tickets.title : ''}">
                    </div>

                    <!-- Description -->
                    <div class="mb-3">
                        <label class="form-label">Description</label>
                        <textarea name="description" class="form-control" rows="5" 
                                  placeholder="Describe your issue..." required>${editMode ? tickets.description : ''}</textarea>
                    </div>

                    

                    <!-- Submit -->
                    <button type="submit" class="btn btn-primary w-100">
                        ${editMode ? 'Update Complaint' : 'Submit Complaint'}
                    </button>

                </form>

            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
