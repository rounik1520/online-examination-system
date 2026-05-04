package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/CreateExamServlet")
public class CreateExamServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession();
        Integer teacherId = (Integer) session.getAttribute("teacherId");
        if(teacherId == null){
            response.sendRedirect("teacherLogin.jsp");
            return;
        }

        String title = request.getParameter("title");
        int departmentId = Integer.parseInt(request.getParameter("department_id"));
        int subjectId = Integer.parseInt(request.getParameter("subject_id"));
        int year = Integer.parseInt(request.getParameter("year"));
        String examDate = request.getParameter("exam_date");
        int duration = Integer.parseInt(request.getParameter("duration_minutes"));

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO exams(title, teacher_id, department_id, subject_id, year, exam_date, duration_minutes) VALUES(?,?,?,?,?,?,?)"
            );
            ps.setString(1, title);
            ps.setInt(2, teacherId);
            ps.setInt(3, departmentId);
            ps.setInt(4, subjectId);
            ps.setInt(5, year);
            ps.setDate(6, java.sql.Date.valueOf(examDate));
            ps.setInt(7, duration);

            int i = ps.executeUpdate();
            if(i>0){
                out.println("<script>alert('Exam Created Successfully!'); window.location='teacherPreviousExam.jsp';</script>");
            } else {
                out.println("<script>alert('Failed to create exam!'); window.location='createExam.jsp';</script>");
            }

            ps.close();
            con.close();
        } catch(Exception e){
            e.printStackTrace();
            out.println("<script>alert('Error: "+e.getMessage()+"'); window.location='createExam.jsp';</script>");
        }
    }
}
