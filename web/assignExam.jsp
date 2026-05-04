<%@ page import="java.sql.*, com.utils.DBConnection" %>
<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("role");
    if(role == null || !role.equals("admin")) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    String examId = request.getParameter("examId");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Assign Exam</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
body { background-color:#f8f9fa; font-family:'Segoe UI',sans-serif; }
.navbar-custom { background-color: #3E1E68; }
.navbar-custom .navbar-brand, .navbar-custom .nav-link { color:#fff; }
.navbar-custom .nav-link:hover { color:#ffcc00; }
.page-header { background-color: #3E1E68; color:#fff; padding:20px; border-radius:8px; margin-bottom:20px; display:flex; justify-content:space-between; align-items:center; }
.page-header i { font-size:1.5rem; margin-right:10px; }
.table thead { background-color: #3E1E68; color:#fff; }
.table tbody tr:hover { background-color:#e6e6ff; }
</style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-custom">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">Online Exam Admin</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link active" href="adminDashboard">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="viewTeachers.jsp">Teachers</a></li>
                <li class="nav-item"><a class="nav-link" href="viewStudents.jsp">Students</a></li>
                <li class="nav-item"><a class="nav-link" href="viewExams.jsp">Exams</a></li>
                  <li class="nav-item"><a class="nav-link" href="adminChart.jsp">chart</a></li>
                <li class="nav-item"><a class="nav-link" href="LogoutServlet">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="page-header">
        <div><i class="bi bi-person-plus-fill"></i><span class="fs-4 fw-bold">Assign Exam</span></div>
    </div>

    <div class="card shadow-sm p-3">
        <form id="assignExamForm">
            <input type="hidden" name="examId" value="<%=examId%>">
            <div class="row mb-3">
                <div class="col-md-4">
                    <label>Department</label>
                    <select class="form-select" id="departmentSelect" name="department_id" required>
                        <option value="">Select Department</option>
                        <%
                            Connection con = DBConnection.getConnection();
                            Statement st = con.createStatement();
                            ResultSet drs = st.executeQuery("SELECT id,name FROM departments");
                            while(drs.next()){
                        %>
                        <option value="<%=drs.getInt("id")%>"><%=drs.getString("name")%></option>
                        <% } drs.close(); %>
                    </select>
                </div>
                <div class="col-md-4">
                    <label>Subject</label>
                    <select class="form-select" id="subjectSelect" name="subject_id" required>
                        <option value="">Select Subject</option>
                        <%
                            ResultSet srs = st.executeQuery("SELECT id,name FROM subjects");
                            while(srs.next()){
                        %>
                        <option value="<%=srs.getInt("id")%>"><%=srs.getString("name")%></option>
                        <% } srs.close(); con.close(); %>
                    </select>
                </div>
                <div class="col-md-4">
                    <label>Year</label>
                    <select class="form-select" id="yearSelect" name="year" required>
                        <option value="">Select Year</option>
                        <option value="1">1st Year</option>
                        <option value="2">2nd Year</option>
                        <option value="3">3rd Year</option>
                        <option value="4">4th Year</option>
                    </select>
                </div>
            </div>

            <div class="mb-3">
                <button type="button" class="btn btn-primary" id="loadStudents">Load Students</button>
            </div>

            <div id="studentsTableDiv"></div>

            <div class="mt-3">
                <button type="submit" class="btn btn-success">Assign Exam</button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/axios/dist/axios.min.js"></script>
<script>
document.getElementById("loadStudents").addEventListener("click", async ()=>{
    const dept = document.getElementById("departmentSelect").value;
    const sub = document.getElementById("subjectSelect").value;
    const year = document.getElementById("yearSelect").value;
    const examId = "<%=examId%>";

    if(!dept || !sub || !year){ alert("Please select all fields"); return; }

    try{
        const res = await axios.get("LoadStudentsServlet", { params: {department_id: dept, subject_id: sub, year: year}});
        const students = res.data; // Array of student objects
        let html = `<table class="table table-hover">
            <thead>
                <tr><th>Select</th><th>Name</th><th>Email</th><th>Department</th><th>Year</th></tr>
            </thead><tbody>`;
        students.forEach(s=>{
            html += `<tr>
                        <td><input type="checkbox" name="studentIds" value="${s.id}"></td>
                        <td>${s.name}</td>
                        <td>${s.email}</td>
                        <td>${s.department}</td>
                        <td>${s.year}</td>
                    </tr>`;
        });
        html += `</tbody></table>`;
        document.getElementById("studentsTableDiv").innerHTML = html;
    } catch(err){ console.error(err); alert("Error loading students"); }
});

document.getElementById("assignExamForm").addEventListener("submit", async (e)=>{
    e.preventDefault();
    const form = e.target;
    const formData = new FormData(form);

    try{
        const res = await axios.post("AssignExamServlet", new URLSearchParams(formData));
        if(res.data==="success"){
            alert("Exam assigned successfully!");
            window.location.href = "viewExams.jsp";
        } else {
            alert("Error assigning exam!");
        }
    } catch(err){ console.error(err); alert("Server error"); }
});
</script>
</body>
</html>
