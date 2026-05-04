package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/ManageDepartmentsServlet")
public class ManageDepartmentsServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String deptName = request.getParameter("department_name");
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        if(deptName == null || deptName.trim().isEmpty()) {
            out.println("<script>alert('Department name cannot be empty!'); window.location='manageDepartments.jsp';</script>");
            return;
        }

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("INSERT INTO departments(name) VALUES(?)");
            ps.setString(1, deptName.trim());
            int i = ps.executeUpdate();
            if(i > 0){
                out.println("<script>alert('Department added successfully!'); window.location='manageDepartments.jsp';</script>");
            } else {
                out.println("<script>alert('Failed to add department.'); window.location='manageDepartments.jsp';</script>");
            }
            ps.close();
            con.close();
        } catch(SQLIntegrityConstraintViolationException e){
            out.println("<script>alert('Department already exists!'); window.location='manageDepartments.jsp';</script>");
        } catch(Exception e){
            e.printStackTrace();
            out.println("<script>alert('Error: "+e.getMessage()+"'); window.location='manageDepartments.jsp';</script>");
        }
    }
}
