package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/TeacherLoginServlet")
public class TeacherLoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE email=? AND password=? AND role='teacher'");
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                String status = rs.getString("status");
                if(status.equals("pending")){
                    out.println("<script>alert('Your account is pending admin approval!'); window.location='teacherLogin.jsp';</script>");
                } else if(status.equals("approved")){
                    HttpSession session = request.getSession();
                    session.setAttribute("teacherId", rs.getInt("id"));
                    session.setAttribute("teacherName", rs.getString("name"));
                    out.println("<script>alert('Login Successful!'); window.location='teacherDashboard.jsp';</script>");
                } else {
                    out.println("<script>alert('Your account is rejected!'); window.location='teacherLogin.jsp';</script>");
                }
            } else {
                out.println("<script>alert('Invalid Email or Password!'); window.location='teacherLogin.jsp';</script>");
            }

            rs.close();
            ps.close();
            con.close();
        } catch(Exception e){
            e.printStackTrace();
            out.println("<script>alert('Error: "+e.getMessage()+"'); window.location='teacherLogin.html';</script>");
        }
    }
}
