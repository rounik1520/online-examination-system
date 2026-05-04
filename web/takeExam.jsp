<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    Integer studentId = (Integer) session.getAttribute("studentId");
    Integer examId = (Integer) session.getAttribute("examId");
      String studentName = (String) session.getAttribute("studentName");
    if(studentId==null || examId==null){
        response.sendRedirect("studentDashboard.jsp");
        return;
    }

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    java.util.List<java.util.Map<String,Object>> questions = new java.util.ArrayList<>();
    int totalMarks = 0;

    try {
        con = DBConnection.getConnection();
        ps = con.prepareStatement("SELECT * FROM questions WHERE exam_id=?");
        ps.setInt(1, examId);
        rs = ps.executeQuery();
        while(rs.next()){
            java.util.Map<String,Object> q = new java.util.HashMap<>();
            q.put("id", rs.getInt("id"));
            q.put("text", rs.getString("question_text"));
            q.put("a", rs.getString("option_a"));
            q.put("b", rs.getString("option_b"));
            q.put("c", rs.getString("option_c"));
            q.put("d", rs.getString("option_d"));
            q.put("marks", rs.getInt("marks"));
            totalMarks += rs.getInt("marks");
            questions.add(q);
        }
    } catch(Exception e){ e.printStackTrace(); }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Take Exam</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { font-family:'Segoe UI',sans-serif; background-color:#f8f9fa; }
.card { margin-bottom:20px; }
.btn-primary { background-color:#3E1E68; border:none; }
.btn-primary:hover { background-color:#5a3a99; }
#timer { font-size:1.2rem; font-weight:bold; }
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff; }
.navbar-custom .nav-link:hover { color:#ffcc00; }
</style>
<script>
// Countdown Timer
let duration = <%=session.getAttribute("examDuration")%> * 60;
function startTimer() {
    let timer = document.getElementById('timer');
    let interval = setInterval(function(){
        let minutes = Math.floor(duration / 60);
        let seconds = duration % 60;
        timer.innerHTML = minutes + "m " + seconds + "s";
        duration--;
        if(duration < 0){
            clearInterval(interval);
            alert('Time is over! Exam will be submitted automatically.');
            document.getElementById('examForm').submit();
        }
    }, 1000);
}
window.onload = startTimer;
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
<div class="container mt-4">
    <h3 class="text-center mb-3">Exam</h3>
    <div class="d-flex justify-content-between mb-3">
        <div>Total Marks: <b><%=totalMarks%></b></div>
        <div id="timer"></div>
    </div>
    <form id="examForm" action="SubmitExamServlet" method="post">
        <%
            int qNo = 1;
            for(java.util.Map<String,Object> q : questions){
        %>
        <div class="card shadow">
            <div class="card-body">
                <p><b>Q<%=qNo++%>:</b> <%=q.get("text")%> (<%=q.get("marks")%> marks)</p>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="q_<%=q.get("id")%>" value="A" required>
                    <label class="form-check-label"><%=q.get("a")%></label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="q_<%=q.get("id")%>" value="B">
                    <label class="form-check-label"><%=q.get("b")%></label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="q_<%=q.get("id")%>" value="C">
                    <label class="form-check-label"><%=q.get("c")%></label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="q_<%=q.get("id")%>" value="D">
                    <label class="form-check-label"><%=q.get("d")%></label>
                </div>
            </div>
        </div>
        <% } %>
        <div class="d-grid mb-4">
            <button type="submit" class="btn btn-primary btn-lg">Submit Exam</button>
        </div>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%
    try { if(rs!=null) rs.close(); if(ps!=null) ps.close(); if(con!=null) con.close(); } catch(Exception e){}
%>
