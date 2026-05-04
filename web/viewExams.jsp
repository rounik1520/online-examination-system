<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("admin")) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>View Exams</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { background-color:#f8f9fa; font-family:'Segoe UI',sans-serif; }
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff !important; font-weight:600; }
.navbar-custom .nav-link.active, .navbar-custom .nav-link:hover { color:#ffcc00 !important; transition:0.3s; }
.container { margin-top: 30px; }
.card-header { background-color:#3E1E68; color:#fff; font-weight:bold; font-size:1.2rem; display:flex; align-items:center; gap:8px; }
.table thead { background-color:#3E1E68; color:#fff; }
.table tbody tr:hover { background-color:#e6dfff; transition:0.3s; }
.collapse-row { background-color:#f1f1ff; }
.btn-sm { display:flex; align-items:center; gap:4px; }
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
                <li class="nav-item"><a class="nav-link" href="viewStudents.jsp"><i class="bi bi-people-fill"></i> Students</a></li>
                <li class="nav-item"><a class="nav-link active" href="viewExams.jsp"><i class="bi bi-journal-text"></i> Exams</a></li>
                <li class="nav-item"><a class="nav-link" href="adminChart.jsp"><i class="bi bi-bar-chart-line"></i> Chart</a></li>
                <li class="nav-item"><a class="nav-link" href="LogoutServlet"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container">
    <div class="card shadow-sm">
        <div class="card-header">
            <i class="bi bi-calendar2-event-fill"></i> View Exams
        </div>
        <div class="card-body">
            <table class="table table-bordered table-striped align-middle text-center">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Exam Title</th>
                        <th>Department</th>
                        <th>Subject</th>
                        <th>Exam Date</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    int count = 1;
                    try {
                        Connection con = DBConnection.getConnection();
                        String sql = "SELECT e.id, e.title, d.name AS dept_name, s.name AS subject_name, e.exam_date, e.status " +
                                     "FROM exams e " +
                                     "JOIN departments d ON e.department_id = d.id " +
                                     "JOIN subjects s ON e.subject_id = s.id";
                        PreparedStatement ps = con.prepareStatement(sql);
                        ResultSet rs = ps.executeQuery();
                        while (rs.next()) {
                            int examId = rs.getInt("id");
                            String status = rs.getString("status");
                %>
                    <tr>
                        <td><%= count++ %></td>
                        <td><%= rs.getString("title") %></td>
                        <td><%= rs.getString("dept_name") %></td>
                        <td><%= rs.getString("subject_name") %></td>
                        <td><%= rs.getDate("exam_date") %></td>
                        <td>
                            <span class="badge bg-<%= "approved".equals(status)?"success":"rejected".equals(status)?"danger":"secondary" %>">
                                <%= status == null ? "Pending" : status %>
                            </span>
                        </td>
                        <td>
                            <button class="btn btn-sm btn-info" type="button" data-bs-toggle="collapse" data-bs-target="#questions<%=examId%>">
                                <i class="bi bi-eye-fill"></i> View
                            </button>
                        </td>
                    </tr>

                  <tr class="collapse-row collapse" id="questions<%=examId%>">
    <td colspan="7">
        <table class="table table-bordered mb-2">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Question</th>
                    <th>Correct Option</th>
                </tr>
            </thead>
            <tbody>
            <%
                Connection con2 = DBConnection.getConnection();
                PreparedStatement psQ = con2.prepareStatement(
                    "SELECT question_text, correct_option FROM questions WHERE exam_id=?");
                psQ.setInt(1, examId);
                ResultSet rsQ = psQ.executeQuery();
                int qCount = 1;
                while(rsQ.next()){
            %>
                <tr>
                    <td><%= qCount++ %></td>
                    <td><%= rsQ.getString("question_text") %></td>
                    <td><%= rsQ.getString("correct_option") %></td>
                </tr>
            <%
                }
                rsQ.close(); psQ.close(); con2.close();
            %>
            </tbody>
        </table>

        <% if("pending".equalsIgnoreCase(status)) { %>
            <form action="UpdateExamStatusServlet" method="post" class="d-inline">
                <input type="hidden" name="examId" value="<%= examId %>">
                <input type="hidden" name="status" value="approved">
                <button type="submit" class="btn btn-success btn-sm">
                    <i class="bi bi-check-circle-fill"></i> Approve
                </button>
            </form>
            <form action="UpdateExamStatusServlet" method="post" class="d-inline">
                <input type="hidden" name="examId" value="<%= examId %>">
                <input type="hidden" name="status" value="rejected">
                <button type="submit" class="btn btn-danger btn-sm">
                    <i class="bi bi-x-circle-fill"></i> Reject
                </button>
            </form>
        <% } %>
    </td>
</tr>

                <%
                        }
                        rs.close(); ps.close(); con.close();
                    } catch(Exception e){ e.printStackTrace(); }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
