<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("role");
    if(role == null || !role.equals("admin")) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    Connection con = null;
    Statement st = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Manage Departments & Subjects</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { font-family:'Segoe UI',sans-serif; background-color:#f5f5f5; }

/* Navbar */
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff !important; font-weight:600; }
.navbar-custom .nav-link:hover { color:#ffcc00 !important; transition:0.3s; }

/* Card */
.card { border-radius:12px; margin-top:20px; transition:0.3s; }
.card:hover { transform: translateY(-5px); box-shadow:0 10px 30px rgba(0,0,0,0.15);}
.card-header { background-color:#3E1E68; color:#fff; font-weight:bold; font-size:1.1rem; display:flex; align-items:center; }
.card-header i { margin-right:10px; font-size:1.2rem; }

/* Buttons */
.btn-primary { background-color:#3E1E68; border:none; display:flex; align-items:center; }
.btn-primary i { margin-right:5px; }
.btn-primary:hover { background-color:#5a3a99; }

/* Table */
.table thead { background-color:#3E1E68; color:#fff; }
.table tbody tr:hover { background-color:#e6dfff; }

/* Input */
.form-control:focus { border-color:#3E1E68; box-shadow:0 0 0 0.2rem rgba(62,30,104,.25); }
</style>
<script>
function confirmAction(msg) { return confirm(msg); }
</script>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-custom shadow-sm">
    <div class="container-fluid">
        <a class="navbar-brand" href="#"><i class="bi bi-speedometer2"></i> Admin Dashboard</a>
        <div class="collapse navbar-collapse justify-content-end">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link active" href="adminDashboard.jsp"><i class="bi bi-house"></i> Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="manageDepartments.jsp"><i class="bi bi-diagram-3"></i> Departments</a></li>
                <li class="nav-item"><a class="nav-link" href="viewTeachers.jsp"><i class="bi bi-person-badge"></i> Teachers</a></li>
                <li class="nav-item"><a class="nav-link" href="viewStudents.jsp"><i class="bi bi-people"></i> Students</a></li>
                <li class="nav-item"><a class="nav-link" href="viewExams.jsp"><i class="bi bi-journal-text"></i> Exams</a></li>
                <li class="nav-item"><a class="nav-link" href="adminChart.jsp"><i class="bi bi-bar-chart-line"></i> Chart</a></li>
                <li class="nav-item"><a class="nav-link" href="LogoutServlet"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-4">

    <!-- Departments Section -->
    <div class="card shadow">
        <div class="card-header"><i class="bi bi-diagram-3"></i> Manage Departments</div>
        <div class="card-body">
            <!-- Add Department Form -->
            <form action="ManageDepartmentsServlet" method="post" class="mb-3" onsubmit="return this.department_name.value!='';">
                <div class="input-group">
                    <input type="text" name="department_name" class="form-control" placeholder="Enter Department Name" required>
                    <button class="btn btn-primary" type="submit"><i class="bi bi-plus-circle"></i> Add Department</button>
                </div>
            </form>

            <!-- Departments Table -->
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Department Name</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    try {
                        con = DBConnection.getConnection();
                        st = con.createStatement();
                        rs = st.executeQuery("SELECT * FROM departments ORDER BY id DESC");
                        int i = 1;
                        while(rs.next()){
                %>
                    <tr>
                        <td><%=i++%></td>
                        <td><%=rs.getString("name")%></td>
                        <td>
                            <a href="DeleteDepartmentServlet?id=<%=rs.getInt("id")%>" onclick="return confirmAction('Delete this department?');" class="text-danger">
                                <i class="bi bi-trash-fill"></i>
                            </a>
                        </td>
                    </tr>
                <%
                        }
                    } catch(Exception e){ e.printStackTrace(); }
                %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Subjects Section -->
    <div class="card shadow mt-4">
        <div class="card-header"><i class="bi bi-journal-bookmark-fill"></i> Manage Subjects</div>
        <div class="card-body">
            <!-- Add Subject Form -->
            <form action="ManageSubjectsServlet" method="post" class="mb-3" onsubmit="return this.subject_name.value!='' && this.department_id.value!='';">
                <div class="row g-2">
                    <div class="col-md-6">
                        <select name="department_id" class="form-select" required>
                            <option value="">--Select Department--</option>
                            <%
                                try {
                                    st = con.createStatement();
                                    rs = st.executeQuery("SELECT * FROM departments ORDER BY name");
                                    while(rs.next()){
                            %>
                                <option value="<%=rs.getInt("id")%>"><%=rs.getString("name")%></option>
                            <%
                                    }
                                } catch(Exception e){ e.printStackTrace(); }
                            %>
                        </select>
                    </div>
                    <div class="col-md-6 input-group">
                        <input type="text" name="subject_name" class="form-control" placeholder="Enter Subject Name" required>
                        <button class="btn btn-primary" type="submit"><i class="bi bi-plus-circle"></i> Add Subject</button>
                    </div>
                </div>
            </form>

            <!-- Subjects Table -->
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Subject Name</th>
                        <th>Department</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    try {
                        st = con.createStatement();
                        rs = st.executeQuery(
                            "SELECT s.id, s.name AS subject_name, d.name AS dept_name FROM subjects s JOIN departments d ON s.department_id=d.id ORDER BY s.id DESC"
                        );
                        int j = 1;
                        while(rs.next()){
                %>
                    <tr>
                        <td><%=j++%></td>
                        <td><%=rs.getString("subject_name")%></td>
                        <td><%=rs.getString("dept_name")%></td>
                        <td>
                            <a href="DeleteSubjectServlet?id=<%=rs.getInt("id")%>" onclick="return confirmAction('Delete this subject?');" class="text-danger">
                                <i class="bi bi-trash-fill"></i>
                            </a>
                        </td>
                    </tr>
                <%
                        }
                    } catch(Exception e){ e.printStackTrace(); }
                    finally { try { if(rs!=null) rs.close(); if(st!=null) st.close(); if(con!=null) con.close(); } catch(Exception e){} }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
