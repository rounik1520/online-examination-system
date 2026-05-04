package com.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/UpdateTeacherStatusServlet")
public class UpdateTeacherStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String teacherId = request.getParameter("teacherId");
        String action = request.getParameter("action");

        String newStatus = "pending";
        if ("approve".equals(action)) {
            newStatus = "approved";
        } else if ("reject".equals(action)) {
            newStatus = "rejected";
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE users SET status=? WHERE id=?")) {

            ps.setString(1, newStatus);
            ps.setInt(2, Integer.parseInt(teacherId));
            ps.executeUpdate();

            response.sendRedirect("viewTeachers.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewTeachers.jsp?error=1");
        }
    }
}
