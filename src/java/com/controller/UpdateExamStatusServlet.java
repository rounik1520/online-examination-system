package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/UpdateExamStatusServlet")
public class UpdateExamStatusServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String examIdStr = request.getParameter("examId");
        String status = request.getParameter("status"); // "approved" or "rejected"

        if (examIdStr == null || status == null) {
            response.sendRedirect("viewExams.jsp?msg=invalid");
            return;
        }

        try {
            int examId = Integer.parseInt(examIdStr);

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(
                     "UPDATE exams SET status=? WHERE id=?")) {

                ps.setString(1, status);
                ps.setInt(2, examId);

                int updated = ps.executeUpdate();
                if (updated > 0) {
                    response.sendRedirect("viewExams.jsp?msg=success");
                } else {
                    response.sendRedirect("viewExams.jsp?msg=error");
                }

            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewExams.jsp?msg=error");
        }
    }
}
