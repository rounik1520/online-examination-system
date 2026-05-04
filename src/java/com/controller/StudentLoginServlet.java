package com.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/StudentLoginServlet")
public class StudentLoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String email = request.getParameter("email").trim().toLowerCase();
        String password = request.getParameter("password").trim();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                 "SELECT id, name, status FROM users WHERE LOWER(email)=? AND password=? AND role='student'"
             )) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                String status = rs.getString("status");
                if(status == null || !"approved".equals(status)){
                    response.sendRedirect("studentLogin.jsp?msg=notapproved");
                } else {
                    HttpSession session = request.getSession();
                    session.setAttribute("studentId", rs.getInt("id"));
                    session.setAttribute("studentName", rs.getString("name"));
                    response.sendRedirect("studentDashboard.jsp");
                }
            } else {
                response.sendRedirect("studentLogin.jsp?msg=invalid");
            }

            rs.close();
        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("studentLogin.jsp?msg=error");
        }
    }
}
