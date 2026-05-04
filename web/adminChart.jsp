<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("role");
    if(role == null || !role.equals("admin")) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    int totalTeachers = 0, totalStudents = 0, totalExams = 0, totalDepartments = 0;

    try {
        Connection con = DBConnection.getConnection();
        Statement st = con.createStatement();

        ResultSet rs = st.executeQuery("SELECT COUNT(*) AS total FROM users WHERE role='teacher'");
        if(rs.next()) totalTeachers = rs.getInt("total");

        rs = st.executeQuery("SELECT COUNT(*) AS total FROM users WHERE role='student'");
        if(rs.next()) totalStudents = rs.getInt("total");

        rs = st.executeQuery("SELECT COUNT(*) AS total FROM exams");
        if(rs.next()) totalExams = rs.getInt("total");

        rs = st.executeQuery("SELECT COUNT(*) AS total FROM departments");
        if(rs.next()) totalDepartments = rs.getInt("total");

        rs.close();
        st.close();
        con.close();
    } catch(Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Dashboard - Donut Chart</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>

<style>
body { font-family:'Segoe UI', sans-serif; background-color:#f8f9fa; }

/* Navbar */
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff !important; font-weight:600; }
.navbar-custom .nav-link:hover { color:#ffcc00 !important; transition:0.3s; }

/* Chart Card */
.chart-card {
    background-color:#fff;
    border-radius:12px;
    padding:25px;
    margin-top:40px;
    max-width:650px;
    margin-left:auto;
    margin-right:auto;
    box-shadow:0 4px 10px rgba(0,0,0,0.1);
}
.chart-card h5 {
    color:#3E1E68;
    font-weight:600;
    margin-bottom:20px;
    text-align:center;
}
</style>
</head>

<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom shadow-sm">
  <div class="container-fluid">
      <a class="navbar-brand" href="#"><i class="bi bi-speedometer2"></i> Admin Dashboard</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
          <ul class="navbar-nav">
              <li class="nav-item"><a class="nav-link" href="adminDashboard.jsp"><i class="bi bi-house"></i> Dashboard</a></li>
              <li class="nav-item"><a class="nav-link" href="manageDepartments.jsp"><i class="bi bi-diagram-3"></i> Departments</a></li>
              <li class="nav-item"><a class="nav-link" href="viewTeachers.jsp"><i class="bi bi-person-badge"></i> Teachers</a></li>
              <li class="nav-item"><a class="nav-link" href="viewStudents.jsp"><i class="bi bi-people"></i> Students</a></li>
              <li class="nav-item"><a class="nav-link" href="viewExams.jsp"><i class="bi bi-journal-text"></i> Exams</a></li>
              <li class="nav-item"><a class="nav-link active" href="adminChart.jsp"><i class="bi bi-bar-chart-line"></i> Chart</a></li>
              <li class="nav-item"><a class="nav-link" href="LogoutServlet"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
          </ul>
      </div>
  </div>
</nav>

<!-- Donut Chart -->
<div class="container">
    <div class="chart-card">
        <h5><i class="bi bi-pie-chart-fill"></i> System Overview (Donut Chart)</h5>
        <canvas id="donutChart" height="250"></canvas>
    </div>
</div>

<script>
const ctx = document.getElementById('donutChart').getContext('2d');

new Chart(ctx, {
    type: 'doughnut',
    data: {
        labels: ['Departments', 'Teachers', 'Students', 'Exams'],
        datasets: [{
            label: 'Total Count',
            data: [
                <%= totalDepartments %>,
                <%= totalTeachers %>,
                <%= totalStudents %>,
                <%= totalExams %>
            ],
            backgroundColor: [
                '#3E1E68',
                '#6f42c1',
                '#0d6efd',
                '#198754'
            ],
            borderColor: '#fff',
            borderWidth: 2,
            hoverOffset: 12
        }]
    },
    options: {
        responsive: true,
        cutout: '65%',
        plugins: {
            legend: {
                position: 'bottom',
                labels: {
                    color: '#333',
                    font: { size: 14 },
                    padding: 15
                }
            },
            tooltip: {
                enabled: true,
                backgroundColor: 'rgba(62, 30, 104, 0.9)',
                titleColor: '#fff',
                bodyColor: '#fff',
                titleFont: { weight: 'bold', size: 14 },
                bodyFont: { size: 13 },
                callbacks: {
                    label: function(context) {
                        // ? Proper formatted tooltip text
                        let label = context.label || '';
                        let value = context.parsed || 0;
                        return label + ': ' + value + ' records';
                    }
                }
            }
        }
    }
});
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
