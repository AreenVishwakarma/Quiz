//package com.example.quiz;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/createquiz")
public class CreateQuizServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Update these to your DB
    private static final String DB_URL = "jdbc:mysql://localhost:3306/quiz?useSSL=false&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        if (name == null || name.trim().isEmpty()) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            resp.getWriter().write("Quiz name is required");
            return;
        }

        // sanitize: allow only letters, digits and spaces
        String cleaned = name.replaceAll("[^A-Za-z0-9 ]", "").trim();
        if (cleaned.isEmpty()) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            resp.getWriter().write("Invalid quiz name after sanitization");
            return;
        }

        String tableName = "quiz_" + cleaned.replaceAll("\\s+", "_").toLowerCase();
        if (!tableName.matches("^quiz_[a-z0-9_]+$")) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            resp.getWriter().write("Generated table name is invalid");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
                 Statement stmt = con.createStatement()) {

                String createQuery = "CREATE TABLE IF NOT EXISTS `" + tableName + "` ("
                        + "id INT AUTO_INCREMENT PRIMARY KEY,"
                        + "question TEXT,"
                        + "opt1 TEXT, opt2 TEXT, opt3 TEXT, opt4 TEXT,"
                        + "correct_ans TEXT,"
                        + "marks INT"
                        + ")";
                stmt.executeUpdate(createQuery);
                resp.getWriter().write("Table created successfully: " + tableName);
            }
        } catch (Exception e) {
            resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            resp.getWriter().write("Error creating table: " + e.getMessage());
        }
    }
}