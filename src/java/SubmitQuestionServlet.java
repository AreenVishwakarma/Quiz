//package com.example.quiz;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/submitQuestion")
public class SubmitQuestionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Update to match your DB
    private static final String DB_URL = "jdbc:mysql://localhost:3306/quiz?useSSL=false&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String table = req.getParameter("quizTable");
        String question = req.getParameter("question");
        String opt1 = req.getParameter("opt1");
        String opt2 = req.getParameter("opt2");
        String opt3 = req.getParameter("opt3");
        String opt4 = req.getParameter("opt4");
        String answer = req.getParameter("answer");
        String marksStr = req.getParameter("marks");

        if (table == null || !table.matches("^quiz_[a-z0-9_]+$")) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            resp.getWriter().write("Invalid table name");
            return;
        }

        if (question == null || question.trim().isEmpty()) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            resp.getWriter().write("Question is required");
            return;
        }

        int marks = 0;
        try {
            marks = Integer.parseInt(marksStr);
        } catch (Exception e) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            resp.getWriter().write("Invalid marks value");
            return;
        }

        String insertSql = "INSERT INTO `" + table + "` (question, opt1, opt2, opt3, opt4, correct_ans, marks) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
                 PreparedStatement ps = con.prepareStatement(insertSql)) {

                ps.setString(1, question);
                ps.setString(2, opt1);
                ps.setString(3, opt2);
                ps.setString(4, opt3);
                ps.setString(5, opt4);
                ps.setString(6, answer);
                ps.setInt(7, marks);
                int updated = ps.executeUpdate();
                if (updated == 1) {
                    resp.getWriter().write("Question submitted successfully!");
                } else {
                    resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                    resp.getWriter().write("No rows inserted");
                }
            }
        } catch (Exception e) {
            resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            resp.getWriter().write("Error inserting question: " + e.getMessage());
        }
    }
}