package com.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/AssignExamServlet")
public class AssignExamServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String examId = request.getParameter("examId");
        String[] studentIds = request.getParameterValues("studentIds");

        if(studentIds == null || studentIds.length == 0){
            response.getWriter().write("error");
            return;
        }

        try{
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO exam_assignments(exam_id, student_id) VALUES(?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            for(String sid : studentIds){
                ps.setInt(1, Integer.parseInt(examId));
                ps.setInt(2, Integer.parseInt(sid));
                ps.addBatch();
            }
            ps.executeBatch();
            con.close();
            response.getWriter().write("success");
        } catch(Exception e){
            e.printStackTrace();
            response.getWriter().write("error");
        }
    }
}
