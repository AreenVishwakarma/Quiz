<%@ page import="java.sql.*" %>
<%@page import ="javax.servlet.http.HttpSession"%>
<!DOCTYPE html>
<html>
<head>
    <title>Quiz Submission</title>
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

        .result-container {
            text-align: center;
            background: rgba(255, 255, 255, 0.1);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 0 20px rgba(0, 255, 255, 0.3);
            width: 400px;
            backdrop-filter: blur(10px);
        }

        h1 {
            color: #00d4ff;
            margin-bottom: 20px;
        }

        .progress-circle {
            position: relative;
            width: 150px;
            height: 150px;
            margin: 0 auto 20px;
            background: conic-gradient(#00ff99 var(--progress), #444 var(--progress));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .progress-circle::before {
            content: '';
            position: absolute;
            width: 120px;
            height: 120px;
            background: #0f172a;
            border-radius: 50%;
        }

        .progress-value {
            position: relative;
            font-size: 28px;
            font-weight: bold;
            color: #00ffcc;
        }

        p {
            font-size: 18px;
            margin-top: 10px;
        }

        button {
            background: #00d4ff;
            color: #000;
            border: none;
            padding: 12px 25px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        button:hover {
            background: #00ffaa;
            transform: scale(1.05);
        }

        a {
            text-decoration: none;
            color: inherit;
        }
    </style>
</head>
<body>
    <div class="result-container">
        <h1>Quiz Results</h1>

        <%
            HttpSession sess = request.getSession();
            String email = (String) sess.getAttribute("StEmail");
            String tableName = request.getParameter("tableName");
            
            int correctCount = 0;
            int totalQuestions = 0;

            if (email != null && tableName != null && !tableName.isEmpty()) {
                String resultTableName = email.replaceAll("@", "_").replaceAll("\\.", "_") + "_" + tableName;
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/quiz", "root", "");
                    String query1 = "DROP TABLE IF EXISTS " + resultTableName;
                    String createTableQuery = "CREATE TABLE IF NOT EXISTS " + resultTableName + " (" +
                                              "id INT AUTO_INCREMENT PRIMARY KEY, " +
                                              "question_id INT, " +
                                              "submitted_answer VARCHAR(1000), " +
                                              "correct_answer VARCHAR(1000), " +
                                              "is_correct BOOLEAN)";
                    Statement stmt = con.createStatement();
                    stmt.executeUpdate(query1);
                    stmt.executeUpdate(createTableQuery);

                    sess.setAttribute("STable", resultTableName);

                    String fetchQuestionsQuery = "SELECT * FROM " + tableName;
                    ResultSet rs = stmt.executeQuery(fetchQuestionsQuery);

                    while (rs.next()) {
                        int qid = rs.getInt("id");
                        String correctAnswer = rs.getString("correct_ans");
                        String submittedAnswer = request.getParameter("q" + qid);

                        String insertResultQuery = "INSERT INTO " + resultTableName + 
                            " (question_id, submitted_answer, correct_answer, is_correct) VALUES (?, ?, ?, ?)";
                        PreparedStatement pstmt = con.prepareStatement(insertResultQuery);
                        pstmt.setInt(1, qid);
                        pstmt.setString(2, submittedAnswer);
                        pstmt.setString(3, correctAnswer);
                        pstmt.setBoolean(4, correctAnswer != null && correctAnswer.equals(submittedAnswer));
                        pstmt.executeUpdate();

                        if (correctAnswer != null && correctAnswer.equals(submittedAnswer)) {
                            correctCount++;
                        }
                        totalQuestions++;
                    }

                    rs.close();
                    stmt.close();
                    con.close();

                    double percentage = ((double) correctCount / totalQuestions) * 100;
        %>

        <div class="progress-circle" style="--progress: <%= percentage %>%;">
            <div class="progress-value"><%= String.format("%.0f", percentage) %>%</div>
        </div>
        <p><b>Score:</b> <%= correctCount %> / <%= totalQuestions %></p>
        <p>Excellent work, <%= email %>!</p>
        <button><a href="select-sub.jsp">Show Result</a></button>

        <%
                } catch (Exception e) {
                    out.println("<p>Error: " + e.getMessage() + "</p>");
                }
            } else {
                out.println("<p>Invalid session or quiz table name.</p>");
            }
        %>
    </div>
</body>
</html>
