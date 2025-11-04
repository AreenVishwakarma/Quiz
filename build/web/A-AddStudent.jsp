<%-- 
    Document   : AddStudent
    Created on : 22 Apr 2025, 4:45:37 am
    Author     : hp
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <!--<link rel="stylesheet" href="css/styles.css" />-->
        <style>
            /* === GLOBAL STYLES === */
            body {
              margin: 0;
              padding: 0;
              font-family: "Inter", sans-serif;
              background: linear-gradient(135deg, #4a00e0, #8e2de2);
              height: 100vh;
              display: flex;
              justify-content: center;
              align-items: center;
            }

            /* === FORM CONTAINER === */
            .addstudent {
              background: #fff;
              padding: 40px 50px;
              border-radius: 16px;
              box-shadow: 0 8px 30px rgba(0,0,0,0.15);
              width: 350px;
              text-align: center;
              animation: fadeIn 0.8s ease;
            }

            .addstudent h3 {
              margin-bottom: 25px;
              font-size: 24px;
              font-weight: 700;
              color: #4a00e0;
            }

            /* === INPUT FIELDS === */
            .addstudent input {
              width: 100%;
              padding: 10px 12px;
              margin: 8px 0 18px;
              border: 1px solid #ccc;
              border-radius: 8px;
              font-size: 14px;
              outline: none;
              transition: border-color 0.3s;
            }

            .addstudent input:focus {
              border-color: #8e2de2;
              box-shadow: 0 0 4px rgba(142,45,226,0.4);
            }

            /* === BUTTONS === */
            button {
              background: linear-gradient(135deg, #4a00e0, #8e2de2);
              color: #fff;
              border: none;
              padding: 10px 20px;
              border-radius: 8px;
              font-weight: 600;
              cursor: pointer;
              transition: all 0.3s ease;
              font-size: 15px;
            }

            button:hover {
              background: linear-gradient(135deg, #8e2de2, #4a00e0);
              transform: scale(1.05);
            }

            /* === DASHBOARD BUTTON === */
            a button {
              background: #ff5f6d;
              background: linear-gradient(135deg, #ff5f6d, #ffc371);
              margin-top: 15px;
            }

            a button:hover {
              background: linear-gradient(135deg, #ffc371, #ff5f6d);
            }

            /* === ANIMATIONS === */
            @keyframes fadeIn {
              from { opacity: 0; transform: translateY(-20px); }
              to { opacity: 1; transform: translateY(0); }
            }

            /* === RESPONSIVE === */
            @media (max-width: 480px) {
              .addstudent {
                width: 90%;
                padding: 25px;
              }
            }

        </style>
    </head>
    <body>
        <center>
            <form class="addstudent" action="A-AddStudent.jsp" method="post">
                <h3>Add Student</h3>
                Name: <input type="text" name="name"><br>
                Email: <input type="email" name="email"><br>
                Password: <input type="password" name="password"><br>
                Roll No.: <input type="num" name="rollno"><br>
                <button type="submit">Submit</button>
            </form>
            <a href="AdminDashboard.jsp">
                <button type="submit">Dashboard</button>
            </a>
        </center>
    <%
        try {
                String name = request.getParameter("name");
                String email = request.getParameter("email");
                String password = request.getParameter("password");
                String rollno = request.getParameter("rollno");
                if("POST".equalsIgnoreCase(request.getMethod())){
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/quiz", "root", "");
                    String add = "insert into student(name, email, password, roll_no) values(?, ?, ?, ?)";
                    PreparedStatement ps = con.prepareStatement(add);
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, password);
                    ps.setString(4, rollno);
                    int rows = ps.executeUpdate();
                    if(rows>0){
                        out.println("<script>alert('Student Added successfully!');</script>");
                    }
                    else{
                        out.println("<script>alert('error');</script>");
                    }
                }
            } catch (Exception e) {
                out.println("<p>Error:</p>"+ e.getMessage());
            }
    %>
    </body>
</html>
