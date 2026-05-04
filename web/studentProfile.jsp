<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    Integer studentId = (Integer) session.getAttribute("studentId");
    String studentName = (String) session.getAttribute("studentName");

    if(studentId == null){
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    String name="", email="", phone="", role="", department="", year="", status="", createdAt="";

    try(Connection con = DBConnection.getConnection()) {
        String sql = "SELECT u.name, u.email, u.phone, u.role, d.name AS department, u.year, u.status, u.created_at " +
                     "FROM users u LEFT JOIN departments d ON u.department_id = d.id WHERE u.id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, studentId);
        ResultSet rs = ps.executeQuery();
        if(rs.next()){
            name = rs.getString("name");
            email = rs.getString("email");
            phone = rs.getString("phone");
            role = rs.getString("role");
            department = rs.getString("department") != null ? rs.getString("department") : "-";
            year = rs.getString("year") != null ? rs.getString("year") : "-";
            status = rs.getString("status");
            createdAt = rs.getString("created_at");
        }
    } catch(Exception e){ e.printStackTrace(); }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Student Profile</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { font-family:'Segoe UI',sans-serif; background-color:#f8f9fa; padding-top:70px; }
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff; }
.navbar-custom .nav-link:hover { color:#ffcc00; }
.card-profile { border-radius:12px; box-shadow:0 5px 15px rgba(0,0,0,0.1); }
.card-header-profile { background-color:#3E1E68; color:#fff; font-weight:600; font-size:1.2rem; }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom fixed-top shadow-sm">
    <div class="container-fluid">
        <a class="navbar-brand" href="studentDashboard.jsp">
            <i class="bi bi-person-circle"></i> Welcome, <%=studentName%>
        </a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="studentDashboard.jsp"><i class="bi bi-speedometer2"></i> Dashboard</a></li>
               <li class="nav-item"><a class="nav-link " href="studentResult.jsp"><i class="bi bi-award"></i> Results</a></li>
                <li class="nav-item"><a class="nav-link " href="studentProfile.jsp"><i class="bi bi-person"></i> Profile</a></li>
               <li class="nav-item"><a class="nav-link" href="LogoutServlet"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card card-profile">
                <div class="card-header card-header-profile">
                    <i class="bi bi-person-lines-fill"></i> Student Profile
                </div>
                <div class="card-body">
                    <p><b>Name:</b> <%=name%></p>
                    <p><b>Email:</b> <%=email%></p>
                    <p><b>Phone:</b> <%=phone != null ? phone : "-" %></p>
                    <p><b>Role:</b> <%=role%></p>
                    <p><b>Department:</b> <%=department%></p>
                    <p><b>Year:</b> <%=year%></p>
                    
                    <p><b>Registered On:</b> <%=createdAt%></p>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
