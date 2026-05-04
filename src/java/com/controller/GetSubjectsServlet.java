package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;
import com.google.gson.JsonArray;
import com.google.gson.JsonObject;

@WebServlet("/GetSubjectsServlet")
public class GetSubjectsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int deptId = Integer.parseInt(request.getParameter("departmentId"));
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        JsonArray arr = new JsonArray();

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM subjects WHERE department_id=?");
            ps.setInt(1, deptId);
            ResultSet rs = ps.executeQuery();

            while(rs.next()){
                JsonObject obj = new JsonObject();
                obj.addProperty("id", rs.getInt("id"));
                obj.addProperty("name", rs.getString("name"));
                arr.add(obj);
            }

            rs.close();
            ps.close();
            con.close();
        } catch(Exception e){
            e.printStackTrace();
        }

        out.print(arr.toString());
    }
}
