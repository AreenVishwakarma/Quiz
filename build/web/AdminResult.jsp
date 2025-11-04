<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Select Quiz Table</title>
    <link rel="stylesheet" href="css/styles.css">
    <style>
        body {
            margin: 0;
            font-family: "Poppins", sans-serif;
            background: linear-gradient(144deg,rgba(16, 16, 36, 1) 0%, rgba(67, 67, 105, 1) 100%);
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            width: 420px;
            background: rgba(255, 255, 255, 0.08);
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(33, 150, 243, 0.4);
            text-align: center;
            position: relative;
        }

        h1 {
            margin-bottom: 20px;
            color: #00bcd4;
        }

        label {
            display: block;
            margin: 10px 0 5px;
            font-weight: 500;
            color: #ccc;
        }

        select {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: none;
            background: rgba(255, 255, 255, 0.1);
            color: #fff;
            outline: none;
            margin-bottom: 15px;
            transition: 0.3s;
        }

        select:hover {
            background: rgba(255, 255, 255, 0.2);
        }

        button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            background: linear-gradient(90deg, #2196f3, #9c27b0);
            color: white;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: linear-gradient(90deg, #42a5f5, #ba68c8);
            transform: scale(1.03);
        }

        /* Progress bar styling */
/*        .progress-bar {
            position: absolute;
            top: 0;
            left: 0;
            height: 4px;
            width: 0;
            background: linear-gradient(90deg, #00bcd4, #9c27b0);
            border-radius: 2px;
            animation: loadBar 2s ease-out forwards;
        }

        @keyframes loadBar {
            from { width: 0; }
            to { width: 100%; }
        }*/
    </style>
</head>
<body>
    <div class="container">
        <div class="progress-bar"></div>
        <h1>Select a Quiz</h1>
        <form action="A-result.jsp" method="post">
            <!-- SELECT STUDENT TABLE -->
            <label for="studentSelect">Choose a Student:</label>
            <select name="StudentTable" id="studentSelect" required>
                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/quiz", "root", "");
                        String query = "SELECT email FROM student";
                        Statement stmt = con.createStatement();
                        ResultSet rs = stmt.executeQuery(query);

                        while (rs.next()) {
                            String table = rs.getString(1);
                %>
                            <option value="<%= table %>"><%= table %></option>
                <%
                        }
                        rs.close();
                        stmt.close();
                        con.close();
                    } catch (Exception e) {
                        out.println("<option>Error: " + e.getMessage() + "</option>");
                    }
                %>
            </select>

            <!-- SELECT QUIZ TABLE -->
            <label for="quizSelect">Choose a Quiz Table:</label>
            <select name="tableName" id="quizSelect" required>
                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/quiz", "root", "");
                        String subject = "SHOW TABLES LIKE 'quiz%'";
                        Statement stmt = con.createStatement();
                        ResultSet rs = stmt.executeQuery(subject);

                        while (rs.next()) {
                            String table = rs.getString(1);
                %>
                            <option value="<%= table %>"><%= table %></option>
                <%
                        }
                        rs.close();
                        stmt.close();
                        con.close();
                    } catch (Exception e) {
                        out.println("<option>Error: " + e.getMessage() + "</option>");
                    }
                %>
            </select>

            <button type="submit">Show Result</button>
        </form>
    </div>
</body>
</html>
