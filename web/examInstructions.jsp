<%@ page session="true" %>
<%
    Integer studentId = (Integer) session.getAttribute("studentId");
          String studentName = (String) session.getAttribute("studentName");
    if(studentId == null){
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    Integer examId = (Integer) session.getAttribute("examId");
    String examTitle = (String) session.getAttribute("examTitle");
    String examDept = (String) session.getAttribute("examDepartment");
    String examSub = (String) session.getAttribute("examSubject");
    Integer duration = (Integer) session.getAttribute("examDuration");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Exam Instructions</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { font-family:'Segoe UI',sans-serif; background-color:#f8f9fa; }
.card { max-width:700px; margin:100px auto; border-radius:10px; padding:20px; }
.btn-primary { background-color:#3E1E68; border:none; }
.btn-primary:hover { background-color:#5a3a99; }
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff; }
.navbar-custom .nav-link:hover { color:#ffcc00; }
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
<div class="card shadow">
    <h3 class="text-center mb-3"><i class="bi bi-exclamation-triangle-fill"></i> Exam Instructions</h3>
    <p><b>Exam Title:</b> <%=examTitle%></p>
    <p><b>Department:</b> <%=examDept%></p>
    <p><b>Subject:</b> <%=examSub%></p>
    <p><b>Duration:</b> <%=duration%> minutes</p>
    <p>1. Read each question carefully.<br>
       2. You can select only one option per question.<br>
       3. Exam will auto-submit after time is over.<br>
       4. You can attend the exam only once.</p>
    <form action="StartExamServlet" method="post">
        <div class="d-grid">
            <button type="submit" class="btn btn-primary btn-lg">Start Exam</button>
        </div>
    </form>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
