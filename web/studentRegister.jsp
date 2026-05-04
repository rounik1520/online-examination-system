<%@ page session="true" %>
<%@ page import="java.sql.*, com.utils.DBConnection" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Student Registration - Online Exam System</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f8f9fa;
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
    margin:50px auto;
    border-radius: 15px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.1);
    border: none;
}
.card-header {
    background-color: #3E1E68;
    color: #fff;
    font-weight: 600;
    font-size: 1.2rem;
    text-align: center;
    border-top-left-radius: 15px;
    border-top-right-radius: 15px;
}
.card-body {
    background-color: #ffffff;
    border-bottom-left-radius: 15px;
    border-bottom-right-radius: 15px;
}
.btn-primary {
    background-color: #3E1E68;
    border: none;
    border-radius: 50px;
    font-weight: 500;
    transition: 0.3s;
}
.btn-primary:hover {
    background-color: #5a3a99;
}
.form-select, .form-control {
    border-radius: 8px;
}
</style>

<script>
function validateForm() {
    var dept = document.forms["studentForm"]["department_id"].value;
    var year = document.forms["studentForm"]["year"].value;
    if (dept == "" || year == "") {
        alert("Please select Department and Year.");
        return false;
    }
    return true;
}
</script>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom shadow-sm">
  <div class="container">
    <a class="navbar-brand" href="#">
      <i class="bi bi-mortarboard-fill"></i> Online Exam System
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon text-white"></span>
    </button>
    <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
      <ul class="navbar-nav">
      
        <li class="nav-item"><a class="nav-link" href="LogoutServlet"><i class="bi bi-box-arrow-right"></i> Exit</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- Registration Card -->
<div class="card shadow">
    <div class="card-header">
        <i class="bi bi-person-plus-fill"></i> Student Registration
    </div>
    <div class="card-body">
        <form name="studentForm" action="StudentRegisterServlet" method="post" onsubmit="return validateForm();">
            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="name" class="form-control" placeholder="Enter full name" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" placeholder="Enter email" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Phone</label>
                <input type="text" name="phone" class="form-control" placeholder="Enter phone number" required>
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
                        try {
                            Connection con = DBConnection.getConnection();
                            Statement st = con.createStatement();
                            ResultSet rs = st.executeQuery("SELECT * FROM departments");
                            while(rs.next()){
                    %>
                        <option value="<%=rs.getInt("id")%>"><%=rs.getString("name")%></option>
                    <%  
                            }
                            rs.close(); st.close(); con.close();
                        } catch(Exception e){ e.printStackTrace(); }
                    %>
                </select>
            </div>
            <div class="mb-3">
                <label class="form-label">Year</label>
                <select name="year" class="form-select" required>
                    <option value="">--Select Year--</option>
                    <option value="1">1st Year</option>
                    <option value="2">2nd Year</option>
                    <option value="3">3rd Year</option>
                    <option value="4">4th Year</option>
                </select>
            </div>
            <div class="d-grid">
                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-check-circle-fill"></i> Register
                </button>
            </div>
        </form>
        <div class="mt-3 text-center">
            Already registered? <a href="studentLogin.jsp" class="text-decoration-none fw-semibold" style="color:#3E1E68;">Login here</a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
