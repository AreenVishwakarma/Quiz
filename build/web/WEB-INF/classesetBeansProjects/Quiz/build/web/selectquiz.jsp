<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Select Quiz Table</title>
    <style>
        body {
            margin: 0;
            font-family: "Poppins", sans-serif;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            color: white;
        }

        .container {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 40px 50px;
            box-shadow: 0 4px 25px rgba(0, 0, 0, 0.3);
            text-align: center;
            width: 90%;
            max-width: 450px;
            backdrop-filter: blur(8px);
        }

        h1 {
            margin-bottom: 20px;
            font-size: 1.8rem;
            letter-spacing: 1px;
        }

        label {
            font-size: 1.1rem;
            display: block;
            margin-bottom: 10px;
        }

        select {
            width: 100%;
            padding: 10px 15px;
            border-radius: 8px;
            border: none;
            outline: none;
            background-color: rgba(255, 255, 255, 0.2);
            color: white;
            font-size: 1rem;
            cursor: pointer;
        }

        option {
            background: #1e3c72;
            color: white;
        }

        button {
            margin-top: 20px;
            background-color: #00bcd4;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 8px;
            font-size: 1rem;
            cursor: pointer;
            transition: 0.3s ease;
        }

        button:hover {
            background-color: #0288d1;
            transform: scale(1.05);
        }

        @media (max-width: 480px) {
            .container {
                padding: 25px;
            }
            h1 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Select a Quiz</h1>
        <form action="givequiz.jsp" method="post">
            <label for="tableSelect">Choose a quiz table:</label>
            <select name="tableName" id="tableSelect" required>
                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/quiz", "root", "");
                        String query = "SHOW TABLES LIKE 'quiz%'";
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
                        out.println("Error: " + e.getMessage());
                    }
                %>
            </select>
            <br>
            <button type="submit">Start Quiz</button>
        </form>
    </div>
</body>
</html>
