package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/ManageSubjectsServlet")
public class ManageSubjectsServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String subjectName = request.getParameter("subject_name");
        int deptId = Integer.parseInt(request.getParameter("department_id"));

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        if(subjectName == null || subjectName.trim().isEmpty()){
            out.println("<script>alert('Subject name cannot be empty!'); window.location='manageDepartments.jsp';</script>");
            return;
        }

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("INSERT INTO subjects(name, department_id) VALUES(?,?)");
            ps.setString(1, subjectName.trim());
            ps.setInt(2, deptId);
            int i = ps.executeUpdate();
            if(i > 0){
                out.println("<script>alert('Subject added successfully!'); window.location='manageDepartments.jsp';</script>");
            } else {
                out.println("<script>alert('Failed to add subject.'); window.location='manageDepartments.jsp';</script>");
            }
            ps.close();
            con.close();
        } catch(SQLIntegrityConstraintViolationException e){
            out.println("<script>alert('Subject already exists in this department!'); window.location='manageDepartments.jsp';</script>");
        } catch(Exception e){
            e.printStackTrace();
            out.println("<script>alert('Error: "+e.getMessage()+"'); window.location='manageDepartments.jsp';</script>");
        }
    }
}
