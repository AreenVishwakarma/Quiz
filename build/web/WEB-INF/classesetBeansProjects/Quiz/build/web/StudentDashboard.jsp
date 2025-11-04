<%-- 
    Document   : StudentDashboard
    Created on : 14 Apr 2025, 6:15:51 pm
    Author     : hp
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%--<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>--%>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Student Dashboard</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
  <!-- <link rel="stylesheet" href="css/styles.css"> -->
  <style>
    body {
        margin: 0;
        font-family: 'Inter', sans-serif;
        display: flex;
        height: 100vh;
        background: linear-gradient(135deg, #0a0a12, #1e1e2a);
        color: #fff;
      }

      .sidebar {
        width: 280px;
        background: rgba(20, 20, 35, 0.95);
        padding: 20px;
        display: flex;
        flex-direction: column;
        align-items: flex-start;
        box-shadow: 2px 0 10px rgba(0,0,0,0.3);
        border-right: 1px solid rgba(255,255,255,0.1);
      }

      .sidebar h2 {
        color: #2196f3;
        margin-bottom: 15px;
      }

      .student-info p {
        margin: 8px 0;
        font-size: 0.95rem;
      }

      button {
        background: #2196f3;
        border: none;
        padding: 10px 20px;
        color: white;
        font-weight: 600;
        border-radius: 8px;
        cursor: pointer;
        transition: all 0.3s ease;
      }

      button:hover {
        background: #1769aa;
        transform: scale(1.05);
      }

      .main-content {
        flex: 1;
        padding: 40px;
        overflow-y: auto;
        text-align: center;
      }

      .main-content h1 {
        font-size: 2.2rem;
        margin-bottom: 10px;
        background: linear-gradient(90deg, #2196f3, #9c27b0);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
      }

      .quiz-buttons {
        display: flex;
        justify-content: center;
        gap: 25px;
        flex-wrap: wrap;
        margin-top: 40px;
      }

      .quiz-button {
        background: rgba(255, 255, 255, 0.08);
        border-radius: 12px;
        width: 250px;
        padding: 25px;
        text-align: left;
        transition: all 0.4s ease;
        border: 1px solid rgba(255,255,255,0.1);
      }

      .quiz-button:hover {
        background: rgba(33, 150, 243, 0.1);
        transform: translateY(-8px);
        box-shadow: 0 10px 20px rgba(33,150,243,0.2);
      }

      .quiz-button h3 {
        margin: 0;
        color: #2196f3;
        font-size: 1.2rem;
      }

      .quiz-button p {
        color: #ccc;
        font-size: 0.9rem;
        margin-top: 6px;
      }

      a {
        text-decoration: none;
        color: inherit;
      }

      @media (max-width: 768px) {
        body {
          flex-direction: column;
        }

        .sidebar {
          width: 100%;
          text-align: center;
          border-right: none;
          border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        .main-content {
          padding: 20px;
        }

        .quiz-buttons {
          flex-direction: column;
          align-items: center;
        }
      }
  
  </style>
</head>
<body>
  <div class="sidebar">
    <h2>Student Details</h2>
    <div class="student-info">
        <%
            HttpSession sess = request.getSession();
            String Email = (String) sess.getAttribute("StEmail"); // Correct session object usage

            sess.setAttribute("email", Email); // This is redundant if already set elsewhere

            try {
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
            response.setHeader("Pragma", "no-cache"); // HTTP 1.0
            response.setDateHeader("Expires", 0); // Prevents caching at the proxy server
                // Load MySQL Driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Establish connection
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/quiz", "root", "");

                // Query to retrieve student details
                String data = "SELECT * FROM student WHERE email = ?";
                PreparedStatement ps = con.prepareStatement(data);
                ps.setString(1, Email);

                // Execute query
                ResultSet rs = ps.executeQuery();

                // Check if any data is returned
                if (rs.next()) {
                    String name = rs.getString("name");
                    String email = rs.getString("email");
                    String rollno = rs.getString("roll_no");
        %>
                    <p><b>Name:</b> <%=name%></p>
                    <p><b>Email:</b> <%=email%></p>
                    <p><b>Roll No.:</b> <%=rollno%></p>
        <%
                } else {
                    // No data found
                    response.getWriter().print("<p>No student found with the given email.</p>");
                }

                // Close resources
                rs.close();
                ps.close();
                con.close();

            } catch (Exception ex) {
                // Handle and display errors
                ex.printStackTrace();
                response.getWriter().print("Error: " + ex.getMessage());
            }
        %>
        <br><form action="logout.jsp" method="post">
            <button type="submit">Logout</button>
        </form>
    </div>
  </div>
  <div class="main-content">
    <h1>Welcome to Your Dashboard</h1>
    <p>Choose your quiz section below:</p>
    <div class="quiz-buttons">
        <a href="selectquiz.jsp">
            <div class="quiz-button">
            <h3>Daily Quiz</h3>
            <p>Take today's quiz and improve daily.</p>
            </div>
        </a>
        <a href="selectquiz.jsp">
            <div class="quiz-button">
            <h3>Weekly Quiz</h3>
            <p>Assess your progress this week.</p>
            </div>
        </a>
        <a href="select-sub.jsp">
            <div class="quiz-button">
            <h3>Quiz Results</h3>
            <p>View your quiz performances.</p>
            </div>
        </a>
    </div>
  </div>
</body>
</html>
