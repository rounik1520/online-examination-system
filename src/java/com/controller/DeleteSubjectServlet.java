package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/DeleteSubjectServlet")
public class DeleteSubjectServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int subjectId = Integer.parseInt(request.getParameter("id"));
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM subjects WHERE id=?");
            ps.setInt(1, subjectId);
            int i = ps.executeUpdate();
            if(i > 0){
                out.println("<script>alert('Subject deleted successfully!'); window.location='manageDepartments.jsp';</script>");
            } else {
                out.println("<script>alert('Failed to delete subject.'); window.location='manageDepartments.jsp';</script>");
            }
            ps.close();
            con.close();
        } catch(Exception e){
            e.printStackTrace();
            out.println("<script>alert('Error: "+e.getMessage()+"'); window.location='manageDepartments.jsp';</script>");
        }
    }
}
