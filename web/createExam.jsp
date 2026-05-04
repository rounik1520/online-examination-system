<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    Integer teacherId = (Integer) session.getAttribute("teacherId");
   
    if(teacherId == null){
        response.sendRedirect("teacherLogin.jsp");
        return;
    }

    // Fetch departments from DB
    Connection con = null;
    Statement st = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Create Exam</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { font-family: 'Segoe UI', sans-serif; background-color: #f8f9fa; }
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff; }
.navbar-custom .nav-link:hover { color:#ffcc00; }
.card { max-width: 700px; margin: 50px auto; border-radius: 10px; padding:20px; }
.btn-primary { background-color:#3E1E68; border:none; }
.btn-primary:hover { background-color:#5a3a99; }
</style>
<script>
function loadSubjects() {
    var deptId = document.getElementById("department").value;
    fetch('GetSubjectsServlet?departmentId=' + deptId)
    .then(response => response.json())
    .then(data => {
        var subjectSelect = document.getElementById("subject");
        subjectSelect.innerHTML = "";
        data.forEach(function(sub){
            var option = document.createElement("option");
            option.value = sub.id;
            option.text = sub.name;
            subjectSelect.add(option);
        });
    });
}
</script>
</head>
<body>

<%

    String teacherName = (String) session.getAttribute("teacherName");
    if(teacherId == null){
        response.sendRedirect("teacherLogin.jsp");
        return;
    }
%>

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
        <i class="bi bi-journal-plus"></i> Create Exam
    </div>
    <div class="card-body">
        <form action="CreateExamServlet" method="post">
            <div class="mb-3">
                <label class="form-label">Exam Title</label>
                <input type="text" name="title" class="form-control" placeholder="Enter exam title" required>
            </div>
            <div class="mb-3">
    <label class="form-label">Department</label>
    <select name="department_id" id="department" class="form-select" onchange="loadSubjects()" required>
        <option value="">--Select Department--</option>
        <%
            try{
                con = DBConnection.getConnection();
                String deptSql = "SELECT d.id, d.name FROM departments d " +
                                 "JOIN users u ON u.department_id = d.id " +
                                 "WHERE u.id = ? AND u.role = 'teacher'";
                PreparedStatement psDept = con.prepareStatement(deptSql);
                psDept.setInt(1, teacherId);
                ResultSet rsDept = psDept.executeQuery();
                while(rsDept.next()){
        %>
                    <option value="<%=rsDept.getInt("id")%>"><%=rsDept.getString("name")%></option>
        <%
                }
                rsDept.close();
                psDept.close();
            } catch(Exception e){ e.printStackTrace(); }
        %>
    </select>
</div>

            <div class="mb-3">
                <label class="form-label">Subject</label>
                <select name="subject_id" id="subject" class="form-select" required>
                    <option value="">--Select Subject--</option>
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
            <div class="mb-3">
                <label class="form-label">Exam Date</label>
                <input type="date" name="exam_date" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Duration (Minutes)</label>
                <input type="number" name="duration_minutes" class="form-control" placeholder="e.g. 60" required>
            </div>
            <div class="d-grid">
                <button type="submit" class="btn btn-primary"><i class="bi bi-check-circle-fill"></i> Create Exam</button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%
    try { if(rs!=null) rs.close(); if(st!=null) st.close(); if(con!=null) con.close(); } catch(Exception e){}
%>
