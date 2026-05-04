package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/TeacherRegistrationServlet")
public class TeacherRegistrationServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
      int departmentId = Integer.parseInt(request.getParameter("department_id"));


        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = DBConnection.getConnection();

            // Check if email exists
            ps = con.prepareStatement("SELECT * FROM users WHERE email=?");
            ps.setString(1, email);
            rs = ps.executeQuery();
            if(rs.next()) {
                out.println("<script>alert('Email already registered!'); window.location='teacherRegister.jsp';</script>");
                return;
            }
            rs.close();
            ps.close();

            // Insert teacher
            ps = con.prepareStatement("INSERT INTO users(name,email,password,department_id,role,status) VALUES(?,?,?,?,?,?)");
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password); // ideally hash
            ps.setInt(4, departmentId);
            ps.setString(5, "teacher");
            ps.setString(6, "pending"); // admin approval
            int i = ps.executeUpdate();

            if(i > 0){
                out.println("<script>alert('Registration Successful! Wait for Admin approval.'); window.location='teacherLogin.jsp';</script>");
            } else {
                out.println("<script>alert('Registration Failed!'); window.location='teacherRegister.jsp';</script>");
            }

        } catch(Exception e){
            e.printStackTrace();
            out.println("<script>alert('Error: "+e.getMessage()+"'); window.location='teacherRegister.jsp';</script>");
        } finally {
            try { if(rs!=null) rs.close(); if(ps!=null) ps.close(); if(con!=null) con.close(); } catch(Exception e){}
        }
    }
}
