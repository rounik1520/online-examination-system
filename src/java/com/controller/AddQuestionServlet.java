package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/AddQuestionServlet")
public class AddQuestionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession();
        Integer teacherId = (Integer) session.getAttribute("teacherId");
        if(teacherId == null){
            response.sendRedirect("teacherLogin.jsp");
            return;
        }

        int examId = Integer.parseInt(request.getParameter("exam_id"));
        String questionText = request.getParameter("question_text");
        String optionA = request.getParameter("option_a");
        String optionB = request.getParameter("option_b");
        String optionC = request.getParameter("option_c");
        String optionD = request.getParameter("option_d");
        String correctOption = request.getParameter("correct_option");
        int marks = Integer.parseInt(request.getParameter("marks"));

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO questions(exam_id, question_text, option_a, option_b, option_c, option_d, correct_option, marks) VALUES(?,?,?,?,?,?,?,?)"
            );
            ps.setInt(1, examId);
            ps.setString(2, questionText);
            ps.setString(3, optionA);
            ps.setString(4, optionB);
            ps.setString(5, optionC);
            ps.setString(6, optionD);
            ps.setString(7, correctOption);
            ps.setInt(8, marks);

            int i = ps.executeUpdate();
            if(i>0){
                out.println("<script>alert('Question Added Successfully!'); window.location='addQuestions.jsp';</script>");
            } else {
                out.println("<script>alert('Failed to add question!'); window.location='addQuestions.jsp';</script>");
            }

            ps.close();
            con.close();
        } catch(Exception e){
            e.printStackTrace();
            out.println("<script>alert('Error: "+e.getMessage()+"'); window.location='addQuestions.jsp';</script>");
        }
    }
}
