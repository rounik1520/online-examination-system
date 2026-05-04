package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/StudentRegisterServlet")
public class StudentRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            String name = request.getParameter("name").trim();
            String email = request.getParameter("email").trim().toLowerCase();
            String phone = request.getParameter("phone").trim();
            String password = request.getParameter("password").trim();
            String deptIdStr = request.getParameter("department_id");
            String yearStr = request.getParameter("year");

            if(name.isEmpty() || email.isEmpty() || phone.isEmpty() || password.isEmpty()
               || deptIdStr == null || yearStr == null){
                out.println("<script>alert('Please fill all required fields.'); window.location='studentRegistration.jsp';</script>");
                return;
            }

            int departmentId = Integer.parseInt(deptIdStr);
            int year = Integer.parseInt(yearStr);

            Connection con = DBConnection.getConnection();

            // Check if email already exists
            PreparedStatement psCheck = con.prepareStatement("SELECT id FROM users WHERE LOWER(email)=?");
            psCheck.setString(1, email);
            ResultSet rs = psCheck.executeQuery();

            if(rs.next()){
                out.println("<script>alert('Email already registered!'); window.location='studentRegistration.jsp';</script>");
            } else {
                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO users(name,email,phone,password,role,department_id,year,status) VALUES(?,?,?,?,?,?,?,?)"
                );
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, phone);
                ps.setString(4, password); // plain text
                ps.setString(5, "student");
                ps.setInt(6, departmentId);
                ps.setInt(7, year);
                ps.setString(8, "pending"); // Admin approval
                int i = ps.executeUpdate();
                if(i > 0){
                    out.println("<script>alert('Registration successful! Wait for admin approval.'); window.location='studentLogin.jsp';</script>");
                } else {
                    out.println("<script>alert('Registration failed!'); window.location='studentRegistration.jsp';</script>");
                }
                ps.close();
            }

            rs.close();
            psCheck.close();
            con.close();

        } catch(NumberFormatException nfe){
            out.println("<script>alert('Invalid selection for department or year.'); window.location='studentRegistration.jsp';</script>");
        } catch(Exception e){
            e.printStackTrace();
            out.println("<script>alert('Something went wrong: "+e.getMessage()+"'); window.location='studentRegistration.jsp';</script>");
        }
    }
}
