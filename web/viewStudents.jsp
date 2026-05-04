<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("role");
    if(role == null || !role.equals("admin")) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        con = DBConnection.getConnection();
        String sql = "SELECT u.id, u.name, u.email, u.status, d.name AS department, u.year " +
                     "FROM users u LEFT JOIN departments d ON u.department_id = d.id " +
                     "WHERE u.role = 'student'";
        ps = con.prepareStatement(sql);
        rs = ps.executeQuery();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin - View Students</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { background-color:#f8f9fa; font-family:'Segoe UI',sans-serif; }

/* Navbar */
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff !important; font-weight:600; }
.navbar-custom .nav-link.active, .navbar-custom .nav-link:hover { color:#ffcc00 !important; transition:0.3s; }

/* Page Header */
.page-header { background-color:#3E1E68; color:#fff; padding:20px; border-radius:8px; margin-bottom:20px; font-size:1.3rem; display:flex; align-items:center; }
.page-header i { margin-right:10px; font-size:1.4rem; }

/* Card */
.card { border-radius:12px; transition:0.3s; }
.card:hover { transform: translateY(-5px); box-shadow:0 10px 30px rgba(0,0,0,0.15); }

/* Table */
.table thead { background-color:#3E1E68; color:#fff; }
.table tbody tr:hover { background-color:#e6dfff; transition:0.3s; }

/* Buttons */
form { display:inline; }
.btn-sm { font-size:0.85rem; display:flex; align-items:center; gap:4px; }
.btn-success:hover { background-color:#5a3a99; border-color:#5a3a99; color:#fff; }
.btn-danger:hover { background-color:#b02a37; border-color:#b02a37; color:#fff; }
</style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-custom shadow-sm">
    <div class="container-fluid">
        <a class="navbar-brand" href="#"><i class="bi bi-speedometer2"></i> Admin Dashboard</a>
        <div class="collapse navbar-collapse justify-content-end">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link" href="adminDashboard.jsp"><i class="bi bi-house"></i> Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="manageDepartments.jsp"><i class="bi bi-diagram-3"></i> Departments</a></li>
                <li class="nav-item"><a class="nav-link" href="viewTeachers.jsp"><i class="bi bi-person-badge"></i> Teachers</a></li>
                <li class="nav-item"><a class="nav-link active" href="viewStudents.jsp"><i class="bi bi-people-fill"></i> Students</a></li>
                <li class="nav-item"><a class="nav-link" href="viewExams.jsp"><i class="bi bi-journal-text"></i> Exams</a></li>
                <li class="nav-item"><a class="nav-link" href="adminChart.jsp"><i class="bi bi-bar-chart-line"></i> Chart</a></li>
                <li class="nav-item"><a class="nav-link" href="LogoutServlet"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="page-header">
        <i class="bi bi-people-fill"></i> View Students
    </div>

    <div class="card shadow-sm">
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover align-middle text-center">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Department</th>
                            <th>Year</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        int count = 1;
                        while(rs.next()){
                            String status = rs.getString("status");
                    %>
                        <tr>
                            <td><%=count++%></td>
                            <td><%=rs.getString("name")%></td>
                            <td><%=rs.getString("email")%></td>
                            <td><%=rs.getString("department")%></td>
                            <td><%=rs.getInt("year")%></td>
                            <td>
                                <span class="badge <%= status.equals("approved")?"bg-success":status.equals("pending")?"bg-warning text-dark":"bg-danger" %>">
                                    <%= status.substring(0,1).toUpperCase() + status.substring(1) %>
                                </span>
                            </td>
                            <td>
                                <% if(status.equals("pending")){ %>
                                    <form action="UpdateStudentStatusServlet" method="post">
                                        <input type="hidden" name="studentId" value="<%=rs.getInt("id")%>">
                                        <input type="hidden" name="action" value="approve">
                                        <button type="submit" class="btn btn-success btn-sm"><i class="bi bi-check-circle-fill"></i> Approve</button>
                                    </form>
                                    <form action="UpdateStudentStatusServlet" method="post">
                                        <input type="hidden" name="studentId" value="<%=rs.getInt("id")%>">
                                        <input type="hidden" name="action" value="reject">
                                        <button type="submit" class="btn btn-danger btn-sm"><i class="bi bi-x-circle-fill"></i> Reject</button>
                                    </form>
                             
                                <% } %>
                            </td>
                        </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%
    } catch(Exception e){
        e.printStackTrace();
    } finally {
        if(rs!=null) try{ rs.close(); }catch(Exception ex){}
        if(ps!=null) try{ ps.close(); }catch(Exception ex){}
        if(con!=null) try{ con.close(); }catch(Exception ex){}
    }
%>
