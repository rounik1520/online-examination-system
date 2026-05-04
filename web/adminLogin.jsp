<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Login - Online Exam System</title>

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<!-- Bootstrap Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
body {

    font-family: 'Segoe UI', Tahoma, sans-serif;
    margin: 0;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}
.navbar-custom {
    background-color: #3E1E68;
}
.navbar-custom .navbar-brand {
    color: #fff !important;
    font-weight: 600;
    font-size: 1.2rem;
}
.navbar-custom .nav-link {
    color: #fff !important;
    font-weight: 500;
}
.navbar-custom .nav-link:hover {
    color: #ffcc00 !important;
    transition: 0.3s;
}
.card {
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.2);
    background-color: #ffffff;
    width: 350px;
    margin: auto;
    margin-top: 100px; /* space below navbar */
}
.btn-custom {
    background-color: #3E1E68;
    color: #ffffff;
    border-radius: 50px;
}
.btn-custom:hover {
    background-color: #5b3b95;
}
h3 {
    color: #3E1E68;
    margin-bottom: 25px;
    text-align: center;
}
.navbar-toggler {
    border: none;
}
.navbar-toggler:focus {
    box-shadow: none;
}
</style>
</head>
<body>

<!-- ? Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom shadow-sm fixed-top">
  <div class="container">
    <a class="navbar-brand" href="#">
      <i class="bi bi-mortarboard-fill"></i> Online Exam System
    </a>
    <button class="navbar-toggler text-white" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <i class="fa fa-bars text-white"></i>
    </button>
    <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
      <ul class="navbar-nav">
        <li class="nav-item">
          <a class="nav-link" href="LogoutServlet">
            <i class="bi bi-box-arrow-right"></i> Exit
          </a>
        </li>
      </ul>
    </div>
  </div>
</nav>

<!-- ? Login Card -->
<div class="card">
    <h3><i class="fas fa-user-shield"></i> Admin Login</h3>
    <form action="AdminLoginServlet" method="post">
        <div class="mb-3">
            <label for="username" class="form-label">Admin Username</label>
            <input type="text" name="username" class="form-control" placeholder="Enter username" required>
        </div>
        <div class="mb-3">
            <label for="password" class="form-label">Password</label>
            <input type="password" name="password" class="form-control" placeholder="Enter password" required>
        </div>
        <button type="submit" class="btn btn-custom w-100">
            <i class="fas fa-sign-in-alt"></i> Login
        </button>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
