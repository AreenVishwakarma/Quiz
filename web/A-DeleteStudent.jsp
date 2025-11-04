<%-- 
    Document   : A-DeleteStudent
    Created on : 22 Apr 2025, 5:31:10 am
    Author     : hp
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    <style>
        /* === GLOBAL BODY STYLING === */
        body {
          margin: 0;
          padding: 0;
          font-family: "Inter", sans-serif;
          background: linear-gradient(135deg, #4a00e0, #8e2de2);
          color: #333;
          min-height: 100vh;
          display: flex;
          flex-direction: column;
          align-items: center;
          padding: 40px 20px;
        }

        /* === HEADER === */
        h1 {
          color: #fff;
          margin-bottom: 30px;
          font-size: 32px;
          text-align: center;
          letter-spacing: 1px;
        }

        /* === STUDENT CARD CONTAINER === */
        div {
          background: #fff;
          border-radius: 12px;
          box-shadow: 0 4px 20px rgba(0,0,0,0.15);
          padding: 25px;
          width: 350px;
          margin: 15px auto;
          text-align: left;
          transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        div:hover {
          transform: translateY(-4px);
          box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        }

        /* === STUDENT INFO TEXT === */
        p {
          margin: 6px 0;
          font-size: 15px;
          color: #444;
        }

        hr {
          border: none;
          border-top: 1px solid #eee;
          margin: 15px 0;
        }

        /* === DELETE BUTTON === */
        input[type="submit"] {
          background: linear-gradient(135deg, #ff5f6d, #ffc371);
          border: none;
          color: #fff;
          padding: 10px 18px;
          border-radius: 8px;
          font-size: 14px;
          cursor: pointer;
          font-weight: 600;
          transition: all 0.3s ease;
        }

        input[type="submit"]:hover {
          background: linear-gradient(135deg, #ffc371, #ff5f6d);
          transform: scale(1.05);
        }

        /* === RESPONSIVE LAYOUT === */
        @media (max-width: 480px) {
          div {
            width: 90%;
          }
          h1 {
            font-size: 26px;
          }
        }

  </style>
    </head>
    <body>
        <h1>Remove Student</h1>
<%--<%@ page import="java.sql.*" %>--%>
<%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/quiz", "root", "");

            String query = "SELECT * FROM student";
            PreparedStatement ps = con.prepareStatement(query);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String id = rs.getString("student_id");
                String studentName = rs.getString("name");
                String email = rs.getString("email");
                String password = rs.getString("password");
                String rollno = rs.getString("roll_no");
%>
                <div>
                    <p>ID: <%= id %></p>
                    <p>Name: <%= studentName %></p>
                    <p>Email: <%= email %></p>
                    <p>Password: <%= password %></p>
                    <p>Roll No: <%= rollno %></p>
                    <form action="A-Delete.jsp" method="post">
                        <input type="hidden" name="rollno" value="<%= rollno %>">
                        <input type="submit" value="Delete">
                    </form>
                    <hr>
                </div>
<%
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
%>
    </body>
</html>
