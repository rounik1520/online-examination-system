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
<title>View Question Paper</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { font-family:'Segoe UI',sans-serif; background-color:#f8f9fa; }
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff; }
.navbar-custom .nav-link:hover { color:#ffcc00; }
.card { max-width: 900px; margin:50px auto; padding:20px; border-radius:10px; }
.table thead { background-color:#3E1E68; color:#fff; }
.table tbody tr:hover { background-color:#e6e6ff; }
.action-icons i { cursor:pointer; margin-right:10px; }
.action-icons i.edit { color:#0d6efd; }
.action-icons i.delete { color:red; }
</style>
</head>
<body>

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
                <li class="nav-item">
                    <a class="nav-link" href="teacherDashboard.jsp">
                        <i class="bi bi-speedometer2"></i> Dashboard
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="createExam.jsp">
                        <i class="bi bi-journal-plus"></i> Create Exam
                    </a>
                </li>
                   <li class="nav-item">
                    <a class="nav-link" href="teacherPreviousExam.jsp">
                        <i class="bi bi-journal-plus"></i> 
                        View Exam 
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="viewStudentsResult.jsp">
                        <i class="bi bi-people-fill"></i> Student Results
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="teacherChart.jsp">
                        <i class="bi bi-bar-chart-fill"></i> Charts
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="LogoutServlet">
                        <i class="bi bi-box-arrow-right"></i> Logout
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="card shadow">
    <div class="card-header text-center">
        <i class="bi bi-journal-text"></i> View Question Paper
    </div>
    <div class="card-body">
        <div class="mb-3">
            <label class="form-label">Select Exam</label>
            <select id="examSelect" class="form-select" onchange="loadQuestions()" required>
                <option value="">--Select Exam--</option>
                <%
                    Connection con = null;
                    PreparedStatement ps = null;
                    ResultSet rs = null;
                    try {
                        con = DBConnection.getConnection();
                        ps = con.prepareStatement("SELECT id, title FROM exams WHERE teacher_id=?");
                        ps.setInt(1, teacherId);
                        rs = ps.executeQuery();
                        while(rs.next()){
                %>
                            <option value="<%=rs.getInt("id")%>"><%=rs.getString("title")%></option>
                <%
                        }
                    } catch(Exception e){ e.printStackTrace(); }
                    finally { try{ if(rs!=null) rs.close(); if(ps!=null) ps.close(); if(con!=null) con.close(); } catch(Exception e){} }
                %>
            </select>
        </div>

        <div class="table-responsive">
            <table class="table table-hover align-middle" id="questionsTable">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Question</th>
                        <th>Option A</th>
                        <th>Option B</th>
                        <th>Option C</th>
                        <th>Option D</th>
                        <th>Correct</th>
                        <th>Marks</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td colspan="8" class="text-center">Select an exam to view questions</td></tr>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script>
function loadQuestions(){
    var examId = document.getElementById("examSelect").value;
    if(examId === "") {
        document.querySelector("#questionsTable tbody").innerHTML = "<tr><td colspan='8' class='text-center'>Select an exam to view questions</td></tr>";
        return;
    }

    fetch("GetQuestionsServlet?examId=" + examId)
    .then(response => response.json())
    .then(data => {
        var tbody = document.querySelector("#questionsTable tbody");
        tbody.innerHTML = "";
        if(data.length === 0){
            tbody.innerHTML = "<tr><td colspan='8' class='text-center'>No questions added yet</td></tr>";
            return;
        }

        data.forEach((q, index) => {
            var row = "<tr>";
            row += "<td>" + (index+1) + "</td>";
            row += "<td>" + q.question_text + "</td>";
            row += "<td>" + q.option_a + "</td>";
            row += "<td>" + q.option_b + "</td>";
            row += "<td>" + q.option_c + "</td>";
            row += "<td>" + q.option_d + "</td>";
            row += "<td>" + q.correct_option + "</td>";
            row += "<td>" + q.marks + "</td>";
            row += "</tr>";
            tbody.innerHTML += row;
        });
    });
}
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
