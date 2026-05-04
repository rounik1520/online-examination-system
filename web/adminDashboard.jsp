<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("role");
    if(role==null || !role.equals("admin")) { response.sendRedirect("adminLogin.jsp"); return; }

    int totalTeachers = 0, totalStudents = 0, totalExams = 0, totalPendingExams=0, totalApprovedExams=0, totalRejectedExams=0;
    try {
        Connection con = DBConnection.getConnection();
        Statement st = con.createStatement();

        ResultSet rs = st.executeQuery("SELECT COUNT(*) AS total FROM users WHERE role='teacher'");
        if(rs.next()) totalTeachers = rs.getInt("total");

        rs = st.executeQuery("SELECT COUNT(*) AS total FROM users WHERE role='student'");
        if(rs.next()) totalStudents = rs.getInt("total");

        rs = st.executeQuery("SELECT COUNT(*) AS total FROM exams");
        if(rs.next()) totalExams = rs.getInt("total");

        rs = st.executeQuery("SELECT status, COUNT(*) AS count FROM exams GROUP BY status");
        while(rs.next()){
            String status = rs.getString("status");
            int count = rs.getInt("count");
            if(status.equals("approved")) totalApprovedExams = count;
            else if(status.equals("pending")) totalPendingExams = count;
            else if(status.equals("rejected")) totalRejectedExams = count;
        }
        rs.close();
        con.close();
    } catch(Exception e){ e.printStackTrace(); }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { font-family:'Segoe UI',sans-serif; background-color:#f5f5f5; }

/* Navbar */
.navbar-custom {
    background-color:#3E1E68;
}
.navbar-custom .navbar-brand, .navbar-custom .nav-link {
    color:#fff !important;
    font-weight:600;
    display: flex;
    align-items: center;
}
.navbar-custom .nav-link i {
    margin-right:5px;
}
.navbar-custom .nav-link:hover { color:#ffcc00 !important; transition:0.3s; }

/* Cards */
.card {
    border-radius:12px;
    padding:25px;
    text-align:center;
    color:#fff;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    cursor:pointer;
}
.card i { font-size:3rem; margin-bottom:15px; }
.card:hover {
    transform: translateY(-10px);
    box-shadow:0 15px 40px rgba(0,0,0,0.25);
}

/* Card Colors */
.bg-teachers { background-color:#3E1E68; }
.bg-students { background-color:#0d6efd; }
.bg-exams { background-color:#198754; }
.bg-approved { background-color:#198754; }
.bg-pending { background-color:#ffc107; color:#000; }
.bg-rejected { background-color:#dc3545; }

/* Section Titles */
h2.section-title {
    color:#3E1E68;
    font-weight:900;
    margin-bottom:30px;
    text-align:center;
    text-transform:uppercase;
}

/* Responsive Cards */
@media(max-width:768px){
    .card { margin-bottom:20px; }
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

<!-- Dashboard Cards -->
<div class="container mt-4">
    <h2 class="section-title" style="color:#3E1E68;">Admin Overview</h2>
    <div class="row g-4">
        <div class="col-md-4">
            <div class="card shadow-sm text-center" style="background-color:#fff; color:#3E1E68; border-radius:12px; padding:25px; transition:0.3s;">
                <i class="bi bi-person-badge" style="font-size:3rem; margin-bottom:15px;"></i>
                <h5>Total Teachers</h5>
                <h3><%=totalTeachers%></h3>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card shadow-sm text-center" style="background-color:#fff; color:#3E1E68; border-radius:12px; padding:25px; transition:0.3s;">
                <i class="bi bi-people" style="font-size:3rem; margin-bottom:15px;"></i>
                <h5>Total Students</h5>
                <h3><%=totalStudents%></h3>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card shadow-sm text-center" style="background-color:#fff; color:#3E1E68; border-radius:12px; padding:25px; transition:0.3s;">
                <i class="bi bi-journal-text" style="font-size:3rem; margin-bottom:15px;"></i>
                <h5>Total Exams</h5>
                <h3><%=totalExams%></h3>
            </div>
        </div>
    </div>

    <div class="row g-4 mt-3">
        <div class="col-md-4">
            <div class="card shadow-sm text-center" style="background-color:#fff; color:#3E1E68; border-radius:12px; padding:25px; transition:0.3s;">
                <i class="bi bi-check-circle-fill" style="font-size:3rem; margin-bottom:15px;"></i>
                <h5>Approved Exams</h5>
                <h3><%=totalApprovedExams%></h3>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card shadow-sm text-center" style="background-color:#fff; color:#3E1E68; border-radius:12px; padding:25px; transition:0.3s;">
                <i class="bi bi-hourglass-split" style="font-size:3rem; margin-bottom:15px;"></i>
                <h5>Pending Exams</h5>
                <h3><%=totalPendingExams%></h3>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card shadow-sm text-center" style="background-color:#fff; color:#3E1E68; border-radius:12px; padding:25px; transition:0.3s;">
                <i class="bi bi-x-circle-fill" style="font-size:3rem; margin-bottom:15px;"></i>
                <h5>Rejected Exams</h5>
                <h3><%=totalRejectedExams%></h3>
            </div>
        </div>
    </div>
</div>

<!-- Optional: Hover Animation -->
<script>
const cards = document.querySelectorAll('.card');
cards.forEach(card => {
    card.addEventListener('mouseover', () => card.style.transform = 'translateY(-10px)');
    card.addEventListener('mouseout', () => card.style.transform = 'translateY(0)');
});
</script>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
