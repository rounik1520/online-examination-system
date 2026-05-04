<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    Integer teacherId = (Integer) session.getAttribute("teacherId");
    String teacherName = (String) session.getAttribute("teacherName");
    if(teacherId == null){
        response.sendRedirect("teacherLogin.jsp");
        return;
    }

    String examIdStr = request.getParameter("examId");
    if(examIdStr == null || examIdStr.isEmpty()){
        response.sendRedirect("teacherPreviousExam.jsp");
        return;
    }
    int examId = Integer.parseInt(examIdStr);

    // Fetch exam title for display
    String examTitle = "";
    try(Connection con = DBConnection.getConnection()){
        PreparedStatement ps = con.prepareStatement("SELECT title FROM exams WHERE id=? AND teacher_id=?");
        ps.setInt(1, examId);
        ps.setInt(2, teacherId);
        ResultSet rs = ps.executeQuery();
        if(rs.next()){
            examTitle = rs.getString("title");
        } else {
            response.sendRedirect("teacherPreviousExam.jsp");
            return;
        }
        rs.close();
        ps.close();
    } catch(Exception e){ e.printStackTrace(); }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add Questions for <%=examTitle%></title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { font-family:'Segoe UI',sans-serif; background-color:#f8f9fa; }
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff; }
.navbar-custom .nav-link:hover { color:#ffcc00; }
.card { max-width: 700px; margin:50px auto; padding:20px; border-radius:10px; }
.btn-primary { background-color:#3E1E68; border:none; }
.btn-primary:hover { background-color:#5a3a99; }
</style>
</head>
<body>

<!-- Navbar -->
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

<!-- Add Question Form -->
<div class="card shadow">
    <div class="card-header text-center">
        <i class="bi bi-plus-circle"></i> Add Questions for "<%=examTitle%>"
    </div>
    <div class="card-body">
        <form action="AddQuestionServlet" method="post">
            <!-- Hidden exam_id -->
            <input type="hidden" name="exam_id" value="<%=examId%>">

            <div class="mb-3">
                <label class="form-label">Question Text</label>
                <textarea name="question_text" class="form-control" rows="3" required></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Option A</label>
                <input type="text" name="option_a" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Option B</label>
                <input type="text" name="option_b" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Option C</label>
                <input type="text" name="option_c" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Option D</label>
                <input type="text" name="option_d" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Correct Option</label>
                <select name="correct_option" class="form-select" required>
                    <option value="">--Select Correct Option--</option>
                    <option value="A">A</option>
                    <option value="B">B</option>
                    <option value="C">C</option>
                    <option value="D">D</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Marks</label>
                <input type="number" name="marks" class="form-control" min="1" required>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-primary"><i class="bi bi-check-circle-fill"></i> Add Question</button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
