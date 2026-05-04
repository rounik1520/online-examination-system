<%@page import="java.sql.*, com.utils.DBConnection"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Teacher Registration - Online Exam System</title>

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
body {
    
    font-family: 'Segoe UI', Tahoma, sans-serif;
    margin: 0;
    padding-top: 70px; /* space for fixed navbar */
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

/* Card */
.card {
    max-width: 500px;
    margin: 30px auto;
    border-radius: 15px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.2);
    background-color: #ffffff;
}
.btn-primary {
    background-color: #3E1E68;
    border: none;
}
.btn-primary:hover {
    background-color: #5b3b95;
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

<!-- Registration Card -->
<div class="card shadow">
    <div class="card-header text-center text-white" style="background-color:#3E1E68;">
        <i class="bi bi-person-plus-fill"></i> Teacher Registration
    </div>
    <div class="card-body">
        <form action="TeacherRegistrationServlet" method="post">
            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="name" class="form-control" placeholder="Enter full name" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" placeholder="Enter email" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" placeholder="Enter password" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Department</label>
                <select name="department_id" class="form-select" required>
                    <option value="">--Select Department--</option>
                    <% 
                        Connection con = null;
                        Statement st = null;
                        ResultSet rs = null;
                        try {
                            con = DBConnection.getConnection();
                            st = con.createStatement();
                            rs = st.executeQuery("SELECT * FROM departments");
                            while(rs.next()){
                    %>
                                <option value="<%=rs.getInt("id")%>"><%=rs.getString("name")%></option>
                    <% 
                            }
                        } catch(Exception e){ e.printStackTrace(); } 
                        finally {
                            try { if(rs!=null) rs.close(); if(st!=null) st.close(); if(con!=null) con.close(); } catch(Exception e){}
                        }
                    %>
                </select>
            </div>
            <div class="d-grid">
                <button type="submit" class="btn btn-primary"><i class="bi bi-check-circle-fill"></i> Register</button>
            </div>
        </form>
        <p class="mt-3 text-center">Already have an account? <a href="teacherLogin.jsp">Login Here</a></p>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
