package com.controller;

import java.io.IOException;
import java.sql.*;
import java.util.Enumeration;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.utils.DBConnection;

@WebServlet("/SubmitExamServlet")
public class SubmitExamServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer studentId = (Integer) session.getAttribute("studentId");
        Integer examId = (Integer) session.getAttribute("examId");
        if(studentId == null || examId == null){
            response.sendRedirect("studentDashboard.jsp");
            return;
        }

        int totalScore = 0;
        int correctAnswers = 0;
        int wrongAnswers = 0;
        int totalQuestions = 0;

        try(Connection con = DBConnection.getConnection()){
            // Fetch all questions for the exam
            PreparedStatement psQ = con.prepareStatement("SELECT * FROM questions WHERE exam_id=?");
            psQ.setInt(1, examId);
            ResultSet rsQ = psQ.executeQuery();

            while(rsQ.next()){
                int qId = rsQ.getInt("id");
                String correctOption = rsQ.getString("correct_option");
                int marks = rsQ.getInt("marks");

                totalQuestions++;

                String selectedOption = request.getParameter("q_" + qId);
                boolean isCorrect = selectedOption != null && selectedOption.equalsIgnoreCase(correctOption);

                if(isCorrect) {
                    totalScore += marks;
                    correctAnswers++;
                } else {
                    wrongAnswers++;
                }

                // Insert student answer
                PreparedStatement psAns = con.prepareStatement(
                    "INSERT INTO student_answers(student_exam_id, question_id, selected_option, is_correct, marks_awarded) " +
                    "VALUES ((SELECT id FROM student_exams WHERE student_id=? AND exam_id=?), ?, ?, ?, ?)"
                );
                psAns.setInt(1, studentId);
                psAns.setInt(2, examId);
                psAns.setInt(3, qId);
                psAns.setString(4, selectedOption);
                psAns.setBoolean(5, isCorrect);
                psAns.setInt(6, isCorrect ? marks : 0);
                psAns.executeUpdate();
                psAns.close();
            }

            // Insert into exam_results
            double percentage = ((double)totalScore / totalQuestions) * 100;
            PreparedStatement psResult = con.prepareStatement(
                "INSERT INTO exam_results(student_id, exam_id, total_score, total_questions, correct_answers, wrong_answers, percentage) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)"
            );
            psResult.setInt(1, studentId);
            psResult.setInt(2, examId);
            psResult.setInt(3, totalScore);
            psResult.setInt(4, totalQuestions);
            psResult.setInt(5, correctAnswers);
            psResult.setInt(6, wrongAnswers);
            psResult.setDouble(7, percentage);
            psResult.executeUpdate();
            psResult.close();

            // Update exam_attendance table
            PreparedStatement psAttend = con.prepareStatement(
                "UPDATE exam_attendance SET attended_students = attended_students + 1, absent_students = total_students - attended_students " +
                "WHERE exam_id=?"
            );
            psAttend.setInt(1, examId);
            psAttend.executeUpdate();
            psAttend.close();

            // Clear session exam info
            session.removeAttribute("examId");
            session.removeAttribute("examTitle");
            session.removeAttribute("examDepartment");
            session.removeAttribute("examSubject");
            session.removeAttribute("examDuration");

            // Redirect with alert
            response.getWriter().println("<script>alert('Exam submitted successfully!'); window.location='studentDashboard.jsp';</script>");

        } catch(Exception e){
            e.printStackTrace();
            response.getWriter().println("<script>alert('Error submitting exam!'); window.location='studentDashboard.jsp';</script>");
        }
    }
}
