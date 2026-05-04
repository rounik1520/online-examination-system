<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    Integer teacherId = (Integer) session.getAttribute("teacherId");
    String teacherName = (String) session.getAttribute("teacherName");
    if(teacherId == null){
        response.sendRedirect("teacherLogin.jsp");
        return;
    }

    List<String> examTitles = new ArrayList<>();
    List<Integer> attendedCounts = new ArrayList<>();
    List<Integer> notAttendedCounts = new ArrayList<>();
    List<Integer> averageScores = new ArrayList<>();

    try(Connection con = DBConnection.getConnection()) {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM exams WHERE teacher_id=?");
        ps.setInt(1, teacherId);
        ResultSet rs = ps.executeQuery();
        while(rs.next()){
            int examId = rs.getInt("id");
            String title = rs.getString("title");
            examTitles.add(title);

            // Count attended students
            PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) FROM student_exams WHERE exam_id=? AND attended='yes'");
            ps1.setInt(1, examId);
            ResultSet rs1 = ps1.executeQuery();
            rs1.next();
            attendedCounts.add(rs1.getInt(1));
            rs1.close(); ps1.close();

            // Count not attended students
            PreparedStatement ps2 = con.prepareStatement("SELECT COUNT(*) FROM student_exams WHERE exam_id=? AND attended='no'");
            ps2.setInt(1, examId);
            ResultSet rs2 = ps2.executeQuery();
            rs2.next();
            notAttendedCounts.add(rs2.getInt(1));
            rs2.close(); ps2.close();

            // Average score
            PreparedStatement ps3 = con.prepareStatement("SELECT AVG(score) FROM student_exams WHERE exam_id=?");
            ps3.setInt(1, examId);
            ResultSet rs3 = ps3.executeQuery();
            rs3.next();
            averageScores.add(rs3.getInt(1));
            rs3.close(); ps3.close();
        }
        rs.close(); ps.close();
    } catch(Exception e){ e.printStackTrace(); }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Teacher Charts</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<style>
body {
    font-family:'Segoe UI',sans-serif;
    background-color:#f8f9fa;
    padding-top: 70px;
}

/* Navbar */
.navbar-custom {
    background-color:#3E1E68;
}
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff; }
.navbar-custom .nav-link:hover { color:#ffcc00; transition:0.3s; }

/* Card */
.card {
    margin: 30px auto;
    padding: 20px;
    border-radius: 10px;
}

/* Chart container */
.chart-container {
    width: 80%;
    height: 350px;
    margin: auto;
}
</style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-custom fixed-top shadow-sm">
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

<div class="container">
    <div class="card shadow">
        <div class="card-header text-center">
            <h4><i class="bi bi-bar-chart-fill"></i> Teacher Exam Charts</h4>
        </div>
        <div class="card-body">
            <div class="chart-container">
                <canvas id="attendanceChart"></canvas>
            </div>
            
        </div>
    </div>
</div>

<script>
const examLabels = <%= new com.google.gson.Gson().toJson(examTitles) %>;
const attendedData = <%= new com.google.gson.Gson().toJson(attendedCounts) %>;
const notAttendedData = <%= new com.google.gson.Gson().toJson(notAttendedCounts) %>;
const averageScoresData = <%= new com.google.gson.Gson().toJson(averageScores) %>;

// Attendance Chart
new Chart(document.getElementById('attendanceChart'), {
    type: 'bar',
    data: {
        labels: examLabels,
        datasets: [
            { label: 'Attended', data: attendedData, backgroundColor: '#198754' },
            { label: 'Not Attended', data: notAttendedData, backgroundColor: '#dc3545' }
        ]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins:{ legend:{ position:'top' } },
        scales:{ y:{ beginAtZero:true } }
    }
});


</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
