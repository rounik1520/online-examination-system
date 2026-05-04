package com.controller;

import com.utils.DBConnection;
import com.google.gson.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import java.util.*;

@WebServlet("/GetStudentResultServlet")
public class GetStudentResultServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String deptId = request.getParameter("departmentId");
        String subjectId = request.getParameter("subjectId");
        String attendance = request.getParameter("attendance");
        String studentName = request.getParameter("studentName");

        List<Map<String, Object>> list = new ArrayList<>();

        // ✅ Updated query: includes exam_date and uses exam_results.total_score for marks
        String sql = "SELECT u.name AS student_name, e.title AS exam_title, d.name AS department, " +
                     "se.attended, e.exam_date, COALESCE(er.total_score, se.score) AS marks " +
                     "FROM student_exams se " +
                     "JOIN users u ON se.student_id = u.id " +
                     "JOIN exams e ON se.exam_id = e.id " +
                     "JOIN departments d ON e.department_id = d.id " +
                     "LEFT JOIN exam_results er ON er.student_id = u.id AND er.exam_id = e.id " +
                     "WHERE 1=1";

        // ✅ Add filters dynamically
        if (deptId != null && !deptId.isEmpty()) sql += " AND e.department_id = " + deptId;
        if (subjectId != null && !subjectId.isEmpty()) sql += " AND e.subject_id = " + subjectId;
        if (attendance != null && !attendance.isEmpty()) sql += " AND se.attended = '" + attendance + "'";
        if (studentName != null && !studentName.isEmpty()) sql += " AND u.name LIKE '%" + studentName + "%'";

        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("name", rs.getString("student_name"));
                m.put("exam_title", rs.getString("exam_title"));
                m.put("department", rs.getString("department"));
                m.put("attended", rs.getString("attended"));
                m.put("exam_date", rs.getDate("exam_date") != null ? rs.getDate("exam_date").toString() : "-");
                m.put("marks", rs.getInt("marks"));
                list.add(m);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        Gson gson = new Gson();
        out.print(gson.toJson(list));
    }
}
