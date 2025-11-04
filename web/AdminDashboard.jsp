<%-- 
    Document   : AdminDashboard
    Created on : 15 Apr 2025, 3:12:38 pm
    Author     : hp
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Dashboard</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
  <!-- <link rel="stylesheet" href="css/styles.css"> -->
   <style>
    /* === GENERAL PAGE STYLES === */
        body {
          margin: 0;
          font-family: "Inter", sans-serif;
          background: #f3f6fd;
          display: flex;
          min-height: 100vh;
        }

        /* === SIDEBAR STYLES === */
        .sidebar {
          width: 260px;
          background: linear-gradient(180deg, #4a00e0, #8e2de2);
          color: #fff;
          padding: 30px 20px;
          box-shadow: 2px 0 10px rgba(0,0,0,0.1);
          position: fixed;
          height: 100%;
        }

        .sidebar h2 {
          text-align: center;
          font-size: 24px;
          margin-bottom: 25px;
          font-weight: 700;
          letter-spacing: 1px;
        }

        .admin-info {
          background: rgba(255, 255, 255, 0.15);
          padding: 15px;
          border-radius: 10px;
          text-align: left;
          font-size: 14px;
          line-height: 1.6;
        }

        .admin-info p {
          margin: 5px 0;
        }

        button {
          background: #ff5f6d;
          background: linear-gradient(135deg, #ff5f6d, #ffc371);
          border: none;
          padding: 10px 15px;
          width: 100%;
          color: #fff;
          border-radius: 6px;
          font-weight: 600;
          margin-top: 15px;
          cursor: pointer;
          transition: 0.3s;
        }

        button:hover {
          transform: scale(1.05);
          background: linear-gradient(135deg, #ffc371, #ff5f6d);
        }

        /* === MAIN CONTENT === */
        .main-content {
          margin-left: 270px;
          padding: 40px;
          flex: 1;
        }

        .main-content h1 {
          color: #333;
          font-size: 28px;
          font-weight: 700;
          margin-bottom: 10px;
        }

        .main-content p {
          color: #555;
          margin-bottom: 30px;
          font-size: 15px;
        }

        /* === ADMIN BUTTON GRID === */
        .admin-buttons {
          display: grid;
          grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
          gap: 20px;
        }

        .admin-button {
          background: #fff;
          border-radius: 12px;
          padding: 25px;
          box-shadow: 0 3px 10px rgba(0,0,0,0.1);
          text-align: left;
          border-left: 6px solid #8e2de2;
          transition: all 0.3s ease;
        }

        .admin-button h3 {
          margin-top: 0;
          color: #4a00e0;
          font-size: 20px;
        }

        .admin-button p {
          color: #666;
          font-size: 14px;
        }

        .admin-button:hover {
          transform: translateY(-5px);
          box-shadow: 0 8px 20px rgba(0,0,0,0.15);
          border-left-color: #4a00e0;
        }

        /* === LINKS === */
        a {
          text-decoration: none;
          color: inherit;
        }

        /* === RESPONSIVE === */
        @media (max-width: 768px) {
          .sidebar {
            position: relative;
            width: 100%;
            height: auto;
            box-shadow: none;
          }

          .main-content {
            margin-left: 0;
            padding: 20px;
          }
        }

   </style>
</head>
<body>
  <div class="sidebar">
    <h2>Admin Panel</h2>
    <div class="admin-info">
        
        <%
            HttpSession sess = request.getSession();
            String Email = (String) sess.getAttribute("StEmail"); // Correct session object usage\ email taking from admin.jsp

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
                String data = "SELECT * FROM admin WHERE email = ?";
                PreparedStatement ps = con.prepareStatement(data);
                ps.setString(1, Email);

                // Execute query
                ResultSet rs = ps.executeQuery();

                // Check if any data is returned
                if (rs.next()) {
                    String name = rs.getString("username");
                    String email = rs.getString("email");
                    String id = rs.getString("admin_id");
        %>
                    <p><b>Name:</b> <%=name%></p>
                    <p><b>Email:</b> <%=email%></p>
                    <p><b>ID:</b> <%=id%></p>
        <%
                } else {
                    // No data found
                    response.getWriter().print("<p>No admin found with the given email.</p>");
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
        <br>
        <form action="logout.jsp" method="post">
            <button type="submit">Logout</button>
        </form>
    </div>
  </div>
  <div class="main-content">
      <h1>Welcome to Admin Dashboard</h1>
    <p>Manage student records and quizzes:</p>
    <div class="admin-buttons">
        <!--ADD STUDENT-->
        <a href="A-AddStudent.jsp">
            <div class="admin-button">
            <h3>Add Student</h3>
            <p>Register a new student in the system.</p>
            </div>
        </a>
        <!--REMOVE STUDENT-->
        <a href="A-DeleteStudent.jsp">
            <div class="admin-button">
            <h3>Delete Student</h3>
            <p>Remove an existing student profile.</p>
            </div>
        </a>    
        <!--CHECK RESULT-->
        <a href="AdminResult.jsp">
            <div class="admin-button">
            <h3>Check Results</h3>
            <p>View quiz results for all students.</p>
        </div>
        </a>
        <!--ADD QUESTION-->
        <a href="A-createquiz.jsp">
            <div class="admin-button">
            <h3>Add New Quiz</h3>
            <p>Create and assign a new quiz.</p>
        </div>
        </a>
    </div>
  </div>
</body>
</html>
