package com.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/TakeExamServlet")
public class TakeExamServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer studentId = (Integer) session.getAttribute("studentId");
        if(studentId == null){
            response.sendRedirect("studentLogin.jsp");
            return;
        }

        int examId = Integer.parseInt(request.getParameter("examId"));
        try(Connection con = DBConnection.getConnection()){
            // Check if student already attended
            PreparedStatement psCheck = con.prepareStatement(
                "SELECT * FROM student_exams WHERE student_id=? AND exam_id=?"
            );
            psCheck.setInt(1, studentId);
            psCheck.setInt(2, examId);
            ResultSet rsCheck = psCheck.executeQuery();
            if(rsCheck.next()){
                response.getWriter().println("<script>alert('You have already attended this exam!'); window.location='studentDashboard.jsp';</script>");
                return;
            }

            // Fetch exam details
            PreparedStatement psExam = con.prepareStatement(
                "SELECT e.*, d.name AS department, s.name AS subject " +
                "FROM exams e " +
                "JOIN departments d ON e.department_id=d.id " +
                "JOIN subjects s ON e.subject_id=s.id " +
                "WHERE e.id=?"
            );
            psExam.setInt(1, examId);
            ResultSet rsExam = psExam.executeQuery();
            if(rsExam.next()){
                // Set exam details in session
                session.setAttribute("examId", examId);
                session.setAttribute("examTitle", rsExam.getString("title"));
                session.setAttribute("examDepartment", rsExam.getString("department"));
                session.setAttribute("examSubject", rsExam.getString("subject"));
                session.setAttribute("examDuration", rsExam.getInt("duration_minutes"));
            } else {
                response.getWriter().println("<script>alert('Exam not found!'); window.location='studentDashboard.jsp';</script>");
                return;
            }

            // Redirect to instructions page
            response.sendRedirect("examInstructions.jsp");

        } catch(Exception e){
            e.printStackTrace();
            response.getWriter().println("<script>alert('Something went wrong!'); window.location='studentDashboard.jsp';</script>");
        }
    }
}
