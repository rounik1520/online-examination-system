package com.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Hardcoded admin credentials
    private final String ADMIN_USERNAME = "admin";
    private final String ADMIN_PASSWORD = "admin";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if(ADMIN_USERNAME.equals(username) && ADMIN_PASSWORD.equals(password)) {
            // Login successful
            HttpSession session = request.getSession();
            session.setAttribute("adminName", "Admin");
            session.setAttribute("role", "admin");
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().println("<script type=\"text/javascript\">");
            response.getWriter().println("alert('Login Successful!');");
            response.getWriter().println("window.location='adminDashboard.jsp';");
            response.getWriter().println("</script>");
        } else {
            // Login failed
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().println("<script type=\"text/javascript\">");
            response.getWriter().println("alert('Invalid Username or Password!');");
            response.getWriter().println("window.location='adminLogin.jsp';");
            response.getWriter().println("</script>");
        }
    }
}
