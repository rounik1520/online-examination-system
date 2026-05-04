<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    Integer teacherId = (Integer) session.getAttribute("teacherId");
    String teacherName = (String) session.getAttribute("teacherName");
    if(teacherId == null){
        response.sendRedirect("teacherLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>My Exams</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { font-family:'Segoe UI',sans-serif; background-color:#f8f9fa; }
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff; }
.navbar-custom .nav-link:hover { color:#ffcc00; }
.card { margin-bottom:20px; border-radius:10px; }
.table th, .table td { vertical-align: middle; }
.btn-primary { background-color:#3E1E68; border:none; }
.btn-primary:hover { background-color:#5a3a99; }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom">
    <div class="container-fluid">
        <a class="navbar-brand" href="teacherDashboard.jsp">
            <i class="bi bi-person-badge"></i> Welcome, <%=teacherName%>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#teacherNavbar">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="teacherNavbar">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="teacherDashboard.jsp"><i class="bi bi-speedometer2"></i> Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="createExam.jsp"><i class="bi bi-journal-plus"></i> Create Exam</a></li>
                <li class="nav-item"><a class="nav-link" href="teacherPreviousExam.jsp"><i class="bi bi-journal-plus"></i> View Exam</a></li>
                <li class="nav-item"><a class="nav-link" href="viewStudentsResult.jsp"><i class="bi bi-people-fill"></i> Student Results</a></li>
                <li class="nav-item"><a class="nav-link" href="teacherChart.jsp"><i class="bi bi-bar-chart-fill"></i> Charts</a></li>
                <li class="nav-item"><a class="nav-link" href="LogoutServlet"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Main Content -->
<div class="container mt-4">
    <div class="card shadow">
        <div class="card-body">
            <h4 class="mb-3"><i class="bi bi-journal-text"></i> My Created Exams</h4>
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-darks">
                        <tr>
                            <th>#</th>
                            <th>Title</th>
                            <th>Department</th>
                            <th>Subject</th>
                            <th>Year</th>
                            <th>Date</th>
                            <th>Status</th>
                            <th>View Questions</th>
                            <th>Create Questions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            try(Connection con = DBConnection.getConnection()){
                                PreparedStatement ps = con.prepareStatement(
                                    "SELECT e.id, e.title, d.name AS department, s.name AS subject, e.year, e.exam_date, e.status " +
                                    "FROM exams e " +
                                    "JOIN departments d ON e.department_id=d.id " +
                                    "JOIN subjects s ON e.subject_id=s.id " +
                                    "WHERE e.teacher_id=?"
                                );
                                ps.setInt(1, teacherId);
                                ResultSet rs = ps.executeQuery();
                                int i = 1;
                                while(rs.next()){
                                    int examId = rs.getInt("id");
                        %>
                        <tr>
                            <td><%=i++%></td>
                            <td><%=rs.getString("title")%></td>
                            <td><%=rs.getString("department")%></td>
                            <td><%=rs.getString("subject")%></td>
                            <td><%=rs.getInt("year")%></td>
                            <td><%=rs.getDate("exam_date")%></td>
                            <td><%=rs.getString("status")%></td>
                            <td>
                                <!-- Toggle button -->
                                <button class="btn btn-sm btn-primary" type="button" data-bs-toggle="collapse" data-bs-target="#questions<%=examId%>">
                                    <i class="bi bi-eye-fill"></i> View
                                </button>
                            </td>
                            <td>
                                <% if("pending".equalsIgnoreCase(rs.getString("status"))) { %>
                                    <a href="addQuestions.jsp?examId=<%=examId%>" class="btn btn-sm btn-success">
                                        <i class="bi bi-plus-circle"></i> Add
                                    </a>
                                <% } %>
                            </td>
                        </tr>

                        <!-- Collapsible row for questions -->
                        <tr class="collapse" id="questions<%=examId%>">
                            <td colspan="9">
                                <div class="card card-body">
                                    <table class="table table-bordered table-striped">
                                        <thead>
                                            <tr>
                                                <th>#</th>
                                                <th>Question</th>
                                                <th>Option A</th>
                                                <th>Option B</th>
                                                <th>Option C</th>
                                                <th>Option D</th>
                                                <th>Correct Answer</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                                PreparedStatement qps = con.prepareStatement(
                                                    "SELECT question_text, option_a, option_b, option_c, option_d, correct_option FROM questions WHERE exam_id=?"
                                                );
                                                qps.setInt(1, examId);
                                                ResultSet qrs = qps.executeQuery();
                                                int qCount = 1;
                                                while(qrs.next()){
                                            %>
                                            <tr>
                                                <td><%=qCount++%></td>
                                                <td><%=qrs.getString("question_text")%></td>
                                                <td><%=qrs.getString("option_a")%></td>
                                                <td><%=qrs.getString("option_b")%></td>
                                                <td><%=qrs.getString("option_c")%></td>
                                                <td><%=qrs.getString("option_d")%></td>
                                                <td><%=qrs.getString("correct_option")%></td>
                                            </tr>
                                            <%
                                                }
                                                qrs.close();
                                                qps.close();
                                            %>
                                        </tbody>
                                    </table>
                                </div>
                            </td>
                        </tr>

                        <%
                                }
                                rs.close();
                                ps.close();
                            } catch(Exception e){ e.printStackTrace(); }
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
