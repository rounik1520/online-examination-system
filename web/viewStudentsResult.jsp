<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    Integer teacherId = (Integer) session.getAttribute("teacherId");
    if (teacherId == null) {
        response.sendRedirect("teacherLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>View Students Result</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { font-family:'Segoe UI',sans-serif; background-color:#f8f9fa; }
.navbar-custom { background-color:#3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff; }
.navbar-custom .nav-link:hover { color:#ffcc00; }
.card { max-width:1200px; margin:30px auto; padding:20px; border-radius:10px; }
.table thead { background-color:#3E1E68; color:#fff; }
.table tbody tr:hover { background-color:#e6e6ff; }
</style>
<script>
function loadSubjects() {
    var deptId = document.getElementById("department").value;
    fetch('GetSubjectsServlet?departmentId=' + deptId)
    .then(response => response.json())
    .then(data => {
        var subjectSelect = document.getElementById("subject");
        subjectSelect.innerHTML = "<option value=''>--All Subjects--</option>";
        data.forEach(function(sub){
            var option = document.createElement("option");
            option.value = sub.id;
            option.text = sub.name;
            subjectSelect.add(option);
        });
    });
}

function filterResults() {
    var deptId = document.getElementById("department").value;
    var subjectId = document.getElementById("subject").value;
    var attendance = document.getElementById("attendance").value;
    var studentName = document.getElementById("searchName").value;

    fetch('GetStudentResultServlet?departmentId='+deptId+'&subjectId='+subjectId+
          '&attendance='+attendance+'&studentName='+studentName)
    .then(res => res.json())
    .then(data => {
        var tbody = document.getElementById("resultTableBody");
        tbody.innerHTML = "";
        if(data.length === 0){
            tbody.innerHTML = "<tr><td colspan='6' class='text-center'>No records found</td></tr>";
            return;
        }

      data.forEach((stu, index) => {
    var row = "<tr>";
    row += "<td>" + (index + 1) + "</td>";
    row += "<td>" + stu.name + "</td>";
    row += "<td>" + stu.exam_title + "</td>";
    row += "<td>" + stu.department + "</td>";
    row += "<td>" + stu.attended + "</td>";
    row += "<td>" + stu.exam_date + "</td>"; // ? Added exam_date
    row += "<td>" + stu.marks + "</td>";
    row += "</tr>";
    tbody.innerHTML += row;
});

    });
}
</script>
</head>
<body>

<%
    String teacherName = (String) session.getAttribute("teacherName");
%>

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
                <li class="nav-item"><a class="nav-link" href="teacherPreviousExam.jsp"><i class="bi bi-journal-bookmark"></i> View Exam</a></li>
                <li class="nav-item"><a class="nav-link" href="viewStudentsResult.jsp"><i class="bi bi-people-fill"></i> Student Results</a></li>
                <li class="nav-item"><a class="nav-link" href="teacherChart.jsp"><i class="bi bi-bar-chart-fill"></i> Charts</a></li>
                <li class="nav-item"><a class="nav-link" href="LogoutServlet"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="card shadow">
    <div class="card-header text-center">
        <i class="bi bi-people-fill"></i> View Students Result
    </div>
    <div class="card-body">
        <div class="row mb-3">
            <!-- Department Dropdown (Teacher Department Only) -->
            <div class="col-md-3">
                <label class="form-label">Department</label>
                <select id="department" class="form-select" onchange="loadSubjects(); filterResults();">
                    <option value="">--Select Department--</option>
                    <%
                        try (Connection con = DBConnection.getConnection();
                             PreparedStatement ps = con.prepareStatement(
                                 "SELECT d.id, d.name FROM departments d " +
                                 "JOIN users u ON d.id = u.department_id " +
                                 "WHERE u.id = ? AND u.role = 'teacher'")) {
                            ps.setInt(1, teacherId);
                            ResultSet rs = ps.executeQuery();
                            while (rs.next()) {
                    %>
                        <option value="<%=rs.getInt("id")%>"><%=rs.getString("name")%></option>
                    <%
                            }
                            rs.close();
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>
                </select>
            </div>

            <!-- Subject Dropdown -->
            <div class="col-md-3">
                <label class="form-label">Subject</label>
                <select id="subject" class="form-select" onchange="filterResults()">
                    <option value="">--All Subjects--</option>
                </select>
            </div>

            <!-- Attendance Filter -->
            <div class="col-md-3">
                <label class="form-label">Attendance</label>
                <select id="attendance" class="form-select" onchange="filterResults()">
                    <option value="">--All--</option>
                    <option value="yes">Attended</option>
                    <option value="no">Not Attended</option>
                </select>
            </div>

            <!-- Student Search -->
            <div class="col-md-3">
                <label class="form-label">Student Name</label>
                <input type="text" id="searchName" class="form-control" placeholder="Search by name" onkeyup="filterResults()">
            </div>
        </div>

        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Student Name</th>
                        <th>Exam Title</th>
                        <th>Department</th>
                        <th>Attendance</th>
                        <th>Exam_Date</th>
                        <th>Marks</th>
                    </tr>
                </thead>
                <tbody id="resultTableBody">
                    <tr><td colspan="6" class="text-center">Select filters to view results</td></tr>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
