<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    Integer studentId = (Integer) session.getAttribute("studentId");
    String studentName = (String) session.getAttribute("studentName");
    if(studentId == null){
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    java.sql.Date today = new java.sql.Date(System.currentTimeMillis());

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    java.util.List<java.util.Map<String, Object>> examsList = new java.util.ArrayList<>();
    try {
        con = DBConnection.getConnection();
        ps = con.prepareStatement(
            "SELECT e.id, e.title, d.name AS department, s.name AS subject, e.exam_date, e.duration_minutes " +
            "FROM exams e " +
            "JOIN departments d ON e.department_id=d.id " +
            "JOIN subjects s ON e.subject_id=s.id " +
            "JOIN users u ON u.department_id=e.department_id AND u.year=e.year " +
            "WHERE u.id=? AND e.status='approved'"
        );
        ps.setInt(1, studentId);
        rs = ps.executeQuery();
        while(rs.next()){
            java.util.Map<String, Object> exam = new java.util.HashMap<>();
            exam.put("id", rs.getInt("id"));
            exam.put("title", rs.getString("title"));
            exam.put("department", rs.getString("department"));
            exam.put("subject", rs.getString("subject"));
            exam.put("exam_date", rs.getDate("exam_date"));
            exam.put("duration", rs.getInt("duration_minutes"));
            examsList.add(exam);
        }
    } catch(Exception e){ e.printStackTrace(); }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Student Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { font-family:'Segoe UI',sans-serif; background-color:#f8f9fa; padding-top:70px; }

/* Navbar theme */
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff; }
.navbar-custom .nav-link:hover { color:#ffcc00; }

/* Exam cards */
.card-exam {
    border-radius: 15px;
    transition: transform 0.3s, box-shadow 0.3s;
}
.card-exam:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 25px rgba(0,0,0,0.2);
}
.card-header-exam {
    background-color:#3E1E68;
    color:#fff;
    font-weight:600;
    font-size:1.1rem;
}
.btn-start {
    background-color:#198754;
    color:#fff;
}
.btn-start:hover {
    background-color:#157347;
    color:#fff;
}
.today-exam {
    border: 2px solid #dc3545;
}
.badge-today {
    background-color:#dc3545;
    color:#fff;
    font-weight:600;
    margin-bottom:10px;
}
</style>
<script>
function examAlert(examTitle) {
    alert("Today is your exam: " + examTitle + "! Stay confident and give your best!");
}
</script>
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

<div class="container-fluid mt-4">
    <h3>Hello, <%=studentName%></h3>
    <div class="row g-4 mt-3">
        <%
            if(examsList.size() == 0){
        %>
            <div class="col-12 text-center">
                <div class="alert alert-info">No exams assigned yet.</div>
            </div>
        <%
            } else {
                for(java.util.Map<String,Object> exam : examsList){
                    java.sql.Date examDate = (java.sql.Date)exam.get("exam_date");
                    boolean isToday = examDate.toString().equals(today.toString());
        %>
            <div class="col-md-4 col-sm-6">
                <div class="card card-exam shadow <%= isToday ? "today-exam" : "" %>">
                    <div class="card-header card-header-exam">
                        <i class="bi bi-journal-text"></i> <%=exam.get("title")%>
                    </div>
                    <div class="card-body">
                        <% if(isToday){ %>
                            <div class="badge badge-today w-100 text-center">Today you have an exam!</div>
                        <% } %>
                        <p><i class="bi bi-building"></i> <strong>Department:</strong> <%=exam.get("department")%></p>
                        <p><i class="bi bi-book"></i> <strong>Subject:</strong> <%=exam.get("subject")%></p>
                        <p><i class="bi bi-calendar-event"></i> <strong>Date:</strong> <%=examDate%></p>
                        <p><i class="bi bi-clock"></i> <strong>Duration:</strong> <%=exam.get("duration")%> min</p>
                        <form action="TakeExamServlet" method="get">
                            <input type="hidden" name="examId" value="<%=exam.get("id")%>">
                            <button type="submit" class="btn btn-start w-100 mt-2" <%= !isToday ? "disabled" : "" %>
                                    onclick="examAlert('<%=exam.get("title")%>')">
                                <i class="bi bi-play-circle-fill"></i> Start Exam
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        <% } } %>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%
    try { if(rs!=null) rs.close(); if(ps!=null) ps.close(); if(con!=null) con.close(); } catch(Exception e){}
%>
