<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Select Quiz Table</title>
    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #0f172a, #1e293b);
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }

        .container {
            text-align: center;
            background: rgba(255, 255, 255, 0.08);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 0 25px rgba(0, 255, 255, 0.25);
            width: 400px;
            backdrop-filter: blur(10px);
            animation: fadeIn 0.8s ease;
        }

        h1 {
            color: #00d4ff;
            margin-bottom: 25px;
        }

        label {
            display: block;
            font-size: 18px;
            margin-bottom: 10px;
            color: #cbd5e1;
        }

        select {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: none;
            outline: none;
            background-color: rgba(255, 255, 255, 0.1);
            color: #fff;
            font-size: 16px;
            transition: 0.3s ease;
        }

        select:hover {
            background-color: rgba(255, 255, 255, 0.2);
        }

        option {
            background-color: #0f172a;
            color: #fff;
        }

        button {
            background: linear-gradient(90deg, #00d4ff, #00ff99);
            color: #000;
            border: none;
            padding: 12px 25px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 20px;
            margin-right: 10px;
        }

        button:hover {
            transform: scale(1.05);
            box-shadow: 0 0 15px #00ffaa;
        }

        a {
            text-decoration: none;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 500px) {
            .container {
                width: 90%;
                padding: 25px;
            }
            h1 {
                font-size: 22px;
            }
            button {
                width: 100%;
                margin: 10px 0;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Select a Quiz</h1>
        <form action="result.jsp" method="post">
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
            <button type="submit">Show Result</button>
            <a href="StudentDashboard.jsp">
                <button type="button">Dashboard</button>
            </a>    
        </form>
    </div>
</body>
</html>
