package com.controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;
import com.google.gson.Gson;

@WebServlet("/LoadStudentsServlet")
public class LoadStudentsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int dept = Integer.parseInt(request.getParameter("department_id"));
        int year = Integer.parseInt(request.getParameter("year"));
        response.setContentType("application/json");
        try{
            Connection con = DBConnection.getConnection();
            String sql = "SELECT u.id,u.name,u.email,d.name as department,u.year FROM users u " +
                         "JOIN departments d ON u.department_id=d.id " +
                         "WHERE u.role='student' AND u.department_id=? AND u.year=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, dept);
            ps.setInt(2, year);
            ResultSet rs = ps.executeQuery();

            List<Map<String,Object>> students = new ArrayList<>();
            while(rs.next()){
                Map<String,Object> s = new HashMap<>();
                s.put("id", rs.getInt("id"));
                s.put("name", rs.getString("name"));
                s.put("email", rs.getString("email"));
                s.put("department", rs.getString("department"));
                s.put("year", rs.getInt("year"));
                students.add(s);
            }
            rs.close(); con.close();
            response.getWriter().write(new Gson().toJson(students));
        } catch(Exception e){ e.printStackTrace(); response.getWriter().write("[]"); }
    }
}
