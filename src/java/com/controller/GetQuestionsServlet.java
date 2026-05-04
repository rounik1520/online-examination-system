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

@WebServlet("/GetQuestionsServlet")
public class GetQuestionsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int examId = Integer.parseInt(request.getParameter("examId"));
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        JsonArray arr = new JsonArray();
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM questions WHERE exam_id=?");
            ps.setInt(1, examId);
            ResultSet rs = ps.executeQuery();

            while(rs.next()){
                JsonObject obj = new JsonObject();
                obj.addProperty("question_text", rs.getString("question_text"));
                obj.addProperty("option_a", rs.getString("option_a"));
                obj.addProperty("option_b", rs.getString("option_b"));
                obj.addProperty("option_c", rs.getString("option_c"));
                obj.addProperty("option_d", rs.getString("option_d"));
                obj.addProperty("correct_option", rs.getString("correct_option"));
                obj.addProperty("marks", rs.getInt("marks"));
                arr.add(obj);
            }

            rs.close();
            ps.close();
            con.close();
        } catch(Exception e){ e.printStackTrace(); }

        out.print(arr.toString());
    }
}
