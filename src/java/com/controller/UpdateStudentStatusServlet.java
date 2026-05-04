package com.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/UpdateStudentStatusServlet")
public class UpdateStudentStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String studentId = request.getParameter("studentId");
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
            ps.setInt(2, Integer.parseInt(studentId));
            ps.executeUpdate();

            response.sendRedirect("viewStudents.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewStudents.jsp?error=1");
        }
    }
}
