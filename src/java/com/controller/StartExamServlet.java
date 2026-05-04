package com.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/StartExamServlet")
public class StartExamServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer studentId = (Integer) session.getAttribute("studentId");
        Integer examId = (Integer) session.getAttribute("examId");
        if(studentId==null || examId==null){
            response.sendRedirect("studentDashboard.jsp");
            return;
        }

        try(Connection con = DBConnection.getConnection()){
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO student_exams(student_id, exam_id, attended) VALUES(?,?,?)"
            );
            ps.setInt(1, studentId);
            ps.setInt(2, examId);
            ps.setString(3, "yes");
            ps.executeUpdate();
            ps.close();

            response.sendRedirect("takeExam.jsp");

        } catch(Exception e){
            e.printStackTrace();
            response.getWriter().println("<script>alert('Cannot start exam!'); window.location='studentDashboard.jsp';</script>");
        }
    }
}
