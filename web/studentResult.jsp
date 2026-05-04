<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    Integer studentId = (Integer) session.getAttribute("studentId");
    String studentName = (String) session.getAttribute("studentName");
    if(studentId == null){
        response.sendRedirect("studentLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Student Results</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<style>
body { font-family:'Segoe UI',sans-serif; background-color:#f8f9fa; }
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff; }
.navbar-custom .nav-link:hover { color:#ffcc00; }
.card { margin-bottom:20px; border-radius:12px; background-color:#fff; }
.card-header { background-color:#3E1E68; color:#fff; font-weight:600; border-top-left-radius:12px; border-top-right-radius:12px; }
.chart-container { width:100%; height:200px; margin-top:10px; }
.container{
    margin-top: 150px;
}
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

<div class="container ">
    <div class="row">
        <%
            try(Connection con = DBConnection.getConnection()){
             String sql = "SELECT e.title, d.name AS department, s.name AS subject, se.attended, " +
             "er.total_score, er.total_questions, er.correct_answers, er.wrong_answers, er.percentage, e.exam_date " +
             "FROM exams e " +
             "JOIN departments d ON e.department_id=d.id " +
             "JOIN subjects s ON e.subject_id=s.id " +
             "JOIN student_exams se ON se.exam_id=e.id AND se.student_id=? " +  // change LEFT JOIN to JOIN
             "LEFT JOIN exam_results er ON er.exam_id=e.id AND er.student_id=? " +
             "WHERE se.attended='yes'";


                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, studentId);
                ps.setInt(2, studentId);
                ResultSet rs = ps.executeQuery();
                int chartIndex = 0;
                while(rs.next()){
                    String attended = rs.getString("attended");
                    boolean isAttended = "yes".equalsIgnoreCase(attended);
                    int correct = rs.getInt("correct_answers");
                    int wrong = rs.getInt("wrong_answers");
        %>
        <div class="col-md-4 col-sm-6">
            <div class="card shadow">
                <div class="card-header">
                    <i class="bi bi-journal-text"></i> <%=rs.getString("title")%>
                </div>
                <div class="card-body">
                    <p><b>Department:</b> <%=rs.getString("department")%></p>
                    <p><b>Subject:</b> <%=rs.getString("subject")%></p>
                    <p><b>Date:</b> <%=rs.getDate("exam_date")%></p>
                    <p><b>Attendance:</b> <%=isAttended ? "Attended" : "Not Attended"%></p>
                    <%
                        if(isAttended){
                    %>
                    <p><b>Score:</b> <%=rs.getInt("total_score")%> / <%=rs.getInt("total_questions")%> <br>
                       <b>Correct:</b> <%=correct%> | <b>Wrong:</b> <%=wrong%> <br>
                       <b>Percentage:</b> <%=rs.getDouble("percentage")%> %</p>
                    <div class="chart-container">
                        <canvas id="chart<%=chartIndex%>"></canvas>
                    </div>
                    <script>
                        const ctx<%=chartIndex%> = document.getElementById('chart<%=chartIndex%>').getContext('2d');
                        new Chart(ctx<%=chartIndex%>, {
                            type: 'pie',
                            data: {
                                labels: ['Correct', 'Wrong'],
                                datasets: [{
                                    data: [<%=correct%>, <%=wrong%>],
                                    backgroundColor: ['#5D3A99','#dc3545']
                                }]
                            },
                            options: {
                                responsive:true,
                                plugins:{
                                    legend:{ position:'bottom' }
                                }
                            }
                        });
                    </script>
                    <%
                        }
                    %>
                </div>
            </div>
        </div>
        <%
                    chartIndex++;
                }
            } catch(Exception e){ e.printStackTrace(); }
        %>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
