<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    Integer studentId = (Integer) session.getAttribute("studentId");
    if(studentId == null){
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    int examId = 0;
    if(request.getParameter("examId") != null) {
        examId = Integer.parseInt(request.getParameter("examId"));
    } else {
        response.sendRedirect("studentDashboard.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Previous Exam Paper</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { font-family:'Segoe UI',sans-serif; background-color:#f8f9fa; }
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff; }
.navbar-custom .nav-link:hover { color:#ffcc00; }
.card { margin-bottom:20px; border-radius:10px; }
.correct { color: green; font-weight: bold; }
.wrong { color: red; font-weight: bold; }
</style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-custom">
    <div class="container-fluid">
        <a class="navbar-brand" href="studentDashboard.jsp">Student Dashboard</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
              <li class="nav-item"><a class="nav-link" href="studentDashboard.jsp">Dashboard</a></li>
              <li class="nav-item"><a class="nav-link" href="studentPreviousExam.jsp">View Exam</a></li>
                <li class="nav-item"><a class="nav-link active" href="studentResult.jsp">Results</a></li>
                <li class="nav-item"><a class="nav-link" href="LogoutServlet">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>
    
<div class="container mt-4">
    <%
        try(Connection con = DBConnection.getConnection()){

            // Exam info
            PreparedStatement psExam = con.prepareStatement(
                "SELECT e.title, d.name AS department, s.name AS subject, e.year, e.exam_date, er.total_score, er.total_questions " +
                "FROM exams e " +
                "JOIN departments d ON e.department_id=d.id " +
                "JOIN subjects s ON e.subject_id=s.id " +
                "LEFT JOIN exam_results er ON er.exam_id=e.id AND er.student_id=? " +
                "WHERE e.id=?"
            );
            psExam.setInt(1, studentId);
            psExam.setInt(2, examId);
            ResultSet rsExam = psExam.executeQuery();
            if(rsExam.next()){
    %>
    <div class="card shadow">
        <div class="card-body">
            <h4><i class="bi bi-journal-text"></i> <%=rsExam.getString("title")%></h4>
            <p><b>Department:</b> <%=rsExam.getString("department")%> | 
               <b>Subject:</b> <%=rsExam.getString("subject")%> | 
               <b>Year:</b> <%=rsExam.getInt("year")%> | 
               <b>Date:</b> <%=rsExam.getDate("exam_date")%> | 
               <b>Total Score:</b> <%=rsExam.getInt("total_score")%> / <%=rsExam.getInt("total_questions")%></p>
        </div>
    </div>
    <%
            }
            rsExam.close();
            psExam.close();

            // Questions and student answers
            PreparedStatement psQ = con.prepareStatement(
                "SELECT q.id, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_option, sa.selected_option, q.marks " +
                "FROM questions q " +
                "LEFT JOIN student_exams se ON se.exam_id=q.exam_id AND se.student_id=? " +
                "LEFT JOIN student_answers sa ON sa.student_exam_id=se.id AND sa.question_id=q.id " +
                "WHERE q.exam_id=?"
            );
            psQ.setInt(1, studentId);
            psQ.setInt(2, examId);
            ResultSet rsQ = psQ.executeQuery();
            int qNo = 1;
            while(rsQ.next()){
                String selected = rsQ.getString("selected_option");
                String correct = rsQ.getString("correct_option");
                boolean isCorrect = selected != null && selected.equalsIgnoreCase(correct);
    %>
    <div class="card shadow">
        <div class="card-body">
            <h6>Q<%=qNo++%> (<%=rsQ.getInt("marks")%> marks): <%=rsQ.getString("question_text")%></h6>
            <ul class="list-group list-group-flush mb-2">
                <li class="list-group-item <%= "A".equals(correct) ? "correct" : "" %>">A. <%=rsQ.getString("option_a")%></li>
                <li class="list-group-item <%= "B".equals(correct) ? "correct" : "" %>">B. <%=rsQ.getString("option_b")%></li>
                <li class="list-group-item <%= "C".equals(correct) ? "correct" : "" %>">C. <%=rsQ.getString("option_c")%></li>
                <li class="list-group-item <%= "D".equals(correct) ? "correct" : "" %>">D. <%=rsQ.getString("option_d")%></li>
            </ul>
            <p><b>Your Answer:</b> 
                <span class="<%=isCorrect ? "correct" : "wrong"%>"><%=selected != null ? selected : "Not Answered"%></span> 
                | <b>Correct Answer:</b> <%=correct%>
            </p>
        </div>
    </div>
    <%
            }
            rsQ.close();
            psQ.close();
        } catch(Exception e){ e.printStackTrace(); }
    %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
