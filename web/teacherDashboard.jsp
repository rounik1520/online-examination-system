<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    Integer teacherId = (Integer) session.getAttribute("teacherId");
    String teacherName = (String) session.getAttribute("teacherName");
    if(teacherId == null){
        response.sendRedirect("teacherLogin.jsp");
        return;
    }

    int totalExamsCreated = 0;
    int totalPendingExams = 0;
    int totalStudentsAppeared = 0;
    int totalResultsPublished = 0;

    try (Connection con = DBConnection.getConnection()) {
        PreparedStatement ps;
        ResultSet rs;

        ps = con.prepareStatement("SELECT COUNT(*) AS total FROM exams WHERE teacher_id=?");
        ps.setInt(1, teacherId);
        rs = ps.executeQuery();
        if(rs.next()) totalExamsCreated = rs.getInt("total");
        rs.close(); ps.close();

        ps = con.prepareStatement("SELECT COUNT(*) AS total FROM exams WHERE teacher_id=? AND status='pending'");
        ps.setInt(1, teacherId);
        rs = ps.executeQuery();
        if(rs.next()) totalPendingExams = rs.getInt("total");
        rs.close(); ps.close();

        ps = con.prepareStatement(
            "SELECT COUNT(DISTINCT student_id) AS total FROM student_exams " +
            "WHERE exam_id IN (SELECT id FROM exams WHERE teacher_id=?) AND attended='yes'"
        );
        ps.setInt(1, teacherId);
        rs = ps.executeQuery();
        if(rs.next()) totalStudentsAppeared = rs.getInt("total");
        rs.close(); ps.close();

        ps = con.prepareStatement(
            "SELECT COUNT(*) AS total FROM exam_results " +
            "WHERE exam_id IN (SELECT id FROM exams WHERE teacher_id=?)"
        );
        ps.setInt(1, teacherId);
        rs = ps.executeQuery();
        if(rs.next()) totalResultsPublished = rs.getInt("total");
        rs.close(); ps.close();

    } catch(Exception e){ e.printStackTrace(); }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Teacher Dashboard - Online Exam System</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f4f4f9;
    margin: 0;
    padding-top: 70px;
}

/* Navbar */
.navbar-custom {
    background-color: #3E1E68;
}
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color: #fff; }
.navbar-custom .nav-link:hover { color: #ffcc00; transition: 0.3s; }

/* Cards */
.card-dashboard {
    border-radius: 15px;
    background-color: #fff; /* Card background white */
    padding: 0;
    overflow: hidden;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
    transition: transform 0.3s, box-shadow 0.3s;
}
.card-dashboard:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 25px rgba(0,0,0,0.25);
}
.card-header-dashboard {
    background-color: #fff; /* Keep inside background white */
    color: #6f42c1; /* Deep purple text */
    padding: 25px;
    text-align: center;
}
.card-header-dashboard i {
    font-size: 3rem;
    margin-bottom: 10px;
    color: #3E1E68; /* Purple icon */
}
.card-header-dashboard h5 {
    font-weight: 600;
    margin-bottom: 5px;
    color: #3E1E68; /* Purple text */
}
.card-header-dashboard h3 {
    font-weight: bold;
    margin: 0;
    color: #3E1E68; /* Purple number */
}
.container{
    margin-top:150px;
}
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom fixed-top shadow-sm">
    <div class="container-fluid">
        <a class="navbar-brand" href="teacherDashboard.jsp">
            <i class="bi bi-person-badge-fill"></i> Welcome, <%=teacherName%>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon text-white"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link" href="teacherDashboard.jsp"><i class="bi bi-speedometer2"></i> Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="createExam.jsp"><i class="bi bi-journal-plus"></i> Create Exam</a></li>
                <li class="nav-item"><a class="nav-link" href="teacherPreviousExam.jsp"><i class="bi bi-journal-text"></i> View Exam</a></li>
                <li class="nav-item"><a class="nav-link" href="viewStudentsResult.jsp"><i class="bi bi-people-fill"></i> Student Results</a></li>
                <li class="nav-item"><a class="nav-link" href="teacherChart.jsp"><i class="bi bi-bar-chart-fill"></i> Charts</a></li>
                <li class="nav-item"><a class="nav-link" href="LogoutServlet"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Dashboard Cards -->
<div class="container">
    <div class="row g-4">
        <div class="col-md-3">
            <div class="card-dashboard shadow-sm">
                <div class="card-header-dashboard">
                    <i class="bi bi-journal-plus"></i>
                    <h5>Total Exams Created</h5>
                    <h3><%= totalExamsCreated %></h3>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card-dashboard shadow-sm">
                <div class="card-header-dashboard">
                    <i class="bi bi-hourglass-split"></i>
                    <h5>Pending Approval</h5>
                    <h3><%= totalPendingExams %></h3>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card-dashboard shadow-sm">
                <div class="card-header-dashboard">
                    <i class="bi bi-people"></i>
                    <h5>Students Appeared</h5>
                    <h3><%= totalStudentsAppeared %></h3>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card-dashboard shadow-sm">
                <div class="card-header-dashboard">
                    <i class="bi bi-file-check-fill"></i>
                    <h5>Results Published</h5>
                    <h3><%= totalResultsPublished %></h3>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
