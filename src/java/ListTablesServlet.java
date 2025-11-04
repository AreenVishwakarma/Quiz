//package com.example.quiz;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ListTablesServlet")
public class ListTablesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Update DB settings
    private static final String DB_URL = "jdbc:mysql://localhost:3306/quiz?useSSL=false&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String schema = "quiz"; // your database name
        String query = "SELECT table_name FROM information_schema.tables WHERE table_schema = '" + schema + "' AND table_name LIKE 'quiz_%' ORDER BY table_name";

        resp.setContentType("text/html;charset=UTF-8");
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
                 Statement stmt = con.createStatement();
                 ResultSet rs = stmt.executeQuery(query)) {

                StringBuilder sb = new StringBuilder();
                while (rs.next()) {
                    String t = rs.getString("table_name");
                    sb.append("<option value=\"").append(t).append("\">").append(t).append("</option>");
                }
                if (sb.length() == 0) {
                    sb.append("<option value=\"\">--No quiz tables found--</option>");
                }
                resp.getWriter().write(sb.toString());
            }
        } catch (Exception e) {
            resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            resp.getWriter().write("<option value=\"\">Error loading tables: " + e.getMessage() + "</option>");
        }
    }
}