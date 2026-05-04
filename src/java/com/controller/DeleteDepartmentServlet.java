package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/DeleteDepartmentServlet")
public class DeleteDepartmentServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int deptId = Integer.parseInt(request.getParameter("id"));
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM departments WHERE id=?");
            ps.setInt(1, deptId);
            int i = ps.executeUpdate();
            if(i > 0){
                out.println("<script>alert('Department deleted successfully!'); window.location='manageDepartments.jsp';</script>");
            } else {
                out.println("<script>alert('Failed to delete department.'); window.location='manageDepartments.jsp';</script>");
            }
            ps.close();
            con.close();
        } catch(Exception e){
            e.printStackTrace();
            out.println("<script>alert('Error: "+e.getMessage()+"'); window.location='manageDepartments.jsp';</script>");
        }
    }
}
