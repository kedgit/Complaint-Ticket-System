<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Complaint / Support Ticket System</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

    <style>
        .hero-section {
            background: linear-gradient(135deg, #0d6efd, #6ea8fe);
            color: white;
            padding: 80px 0;
        }

        /* Feature card hover effect */
        .feature-card {
            transition: all 0.3s;
        }
        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            cursor: pointer;
        }

		.nav-link{
			color:white;
		}
        /* Nav link hover */
        .nav-link:hover {
            color: #0d6efd !important;
            text-decoration: none; /* Remove underline */
        }

        /* Navbar login/register buttons spacing */
        .navbar-buttons a {
            margin-left: 10px; /* spacing between buttons */
        }

        /* Make buttons look clickable */
        .feature-card a.btn {
            transition: all 0.3s;
        }
        .feature-card a.btn:hover {
            transform: translateY(-3px);
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-light bg-black shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">Complaint System</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navMenu">

            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link" href="#">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Create Ticket</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Track Ticket</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Contact</a></li>
            </ul>

            <div class="navbar-buttons d-flex align-items-center">
                <a href="/login" class="btn btn-outline-primary">Login</a>
				<a href="/register" class="btn btn-primary">Register</a>

            </div>

        </div>
    </div>
</nav>

<!-- HERO SECTION -->
<section class="hero-section text-center">
    <div class="container">
        <h1 class="display-4 fw-bold">Welcome to the Support Ticket System</h1>
        <p class="lead mt-3">Submit complaints, track ticket status, and get fast support.</p>

        <a href="#" class="btn btn-light btn-lg mt-3 me-2">Create New Ticket</a>
        <a href="#" class="btn btn-outline-light btn-lg mt-3">Track Ticket</a>
    </div>
</section>

<!-- FEATURES SECTION -->
<div class="container my-5">
    <div class="row text-center">

        <div class="col-md-4">
            <div class="card p-4 feature-card">
                <h4 class="fw-bold">Create Ticket</h4>
                <p style="text-decoration:none;">Submit your issue easily using our complaint form.</p>
                <a href="#" class="btn btn-primary">Submit Now</a>
            </div>
        </div>

        <div class="col-md-4 mt-4 mt-md-0">
            <div class="card p-4 feature-card">
                <h4 class="fw-bold">Track Status</h4>
                <p style="text-decoration:none;">Check the real-time progress of your complaint.</p>
                <a href="#" class="btn btn-primary">Track Ticket</a>
            </div>
        </div>

        <div class="col-md-4 mt-4 mt-md-0">
            <div class="card p-4 feature-card">
                <h4 class="fw-bold">Help & Support</h4>
                <p style="text-decoration:none;">Need assistance? Contact support anytime.</p>
                <a href="#" class="btn btn-primary">Contact Us</a>
            </div>
        </div>

    </div>
</div>

<!-- FOOTER -->
<footer class="bg-light text-center py-3 mt-5 shadow-sm">
    <p class="mb-0">© 2025 Complaint / Support Ticket System</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
