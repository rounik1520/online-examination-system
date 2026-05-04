<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Teacher Login - Online Exam System</title>

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body {
  
    font-family: 'Segoe UI', Tahoma, sans-serif;
    margin: 0;
    padding-top: 70px; /* To prevent overlap with fixed navbar */
}

/* Navbar */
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
    margin: auto; /* Center horizontally */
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
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom fixed-top shadow-sm">
  <div class="container">
    <a class="navbar-brand" href="#">
      <i class="bi bi-mortarboard-fill"></i> Online Exam System
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon text-white"></span>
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

<!-- Centered Login Card -->
<div class="d-flex justify-content-center align-items-center" style="min-height: calc(100vh - 70px);">
    <div class="card">
        <h3><i class="fas fa-user-tie"></i> Teacher Login</h3>
        <form action="TeacherLoginServlet" method="post">
            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" placeholder="Enter email" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" placeholder="Enter password" required>
            </div>
            <button type="submit" class="btn btn-custom w-100"><i class="fas fa-sign-in-alt"></i> Login</button>
            <div class="mt-3 text-center">
                Don't have an account? <a href="teacherRegister.jsp">Register Here</a>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
