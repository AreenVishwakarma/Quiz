<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Quiz Results</title>
    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #0f172a, #1e293b);
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
            padding: 40px 10px;
        }

        .result-container {
            background: rgba(255, 255, 255, 0.08);
            border-radius: 20px;
            box-shadow: 0 0 25px rgba(0, 255, 255, 0.2);
            padding: 40px;
            max-width: 900px;
            width: 100%;
            backdrop-filter: blur(10px);
            animation: fadeIn 0.8s ease;
        }

        h1 {
            text-align: center;
            color: #00d4ff;
            margin-bottom: 30px;
        }

        .question {
            background: rgba(255, 255, 255, 0.1);
            border-left: 6px solid #00ffcc;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            transition: 0.3s ease;
        }

        .question:hover {
            transform: scale(1.01);
            box-shadow: 0 0 15px rgba(0, 255, 255, 0.2);
        }

        .correct {
            border-left-color: #00ff88;
            background: rgba(0, 255, 88, 0.08);
        }

        .wrong {
            border-left-color: #ff4d4d;
            background: rgba(255, 77, 77, 0.08);
        }

        strong {
            color: #00d4ff;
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
            display: block;
            margin: 25px auto 0;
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

        @media (max-width: 600px) {
            .result-container {
                padding: 25px;
            }
            .question {
                padding: 15px;
            }
        }
    </style>
</head>
<body>
    <div class="result-container">
        <h1>Quiz Results</h1>
        <%
            HttpSession sess = request.getSession();
            String student = (String) sess.getAttribute("StEmail");
            String tableName = request.getParameter("tableName");

            if (student != null && tableName != null && !tableName.isEmpty()) {
                String resultTableName = student.replaceAll("@", "_").replaceAll("\\.", "_") + "_" + tableName;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/quiz", "root", "");

                    String query = "SELECT tb1.question, tb1.opt1, tb1.opt2, tb1.opt3, tb1.opt4, tb1.correct_ans, " +
                                   "tb2.submitted_answer, tb2.is_correct " +
                                   "FROM "+ tableName +" tb1 " +
                                   "JOIN " + resultTableName + " tb2 ON tb1.id = tb2.question_id";

                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery(query);

                    boolean hasData = false;
                    while (rs.next()) {
                        hasData = true;
                        String question = rs.getString("question");
                        String opt1 = rs.getString("opt1");
                        String opt2 = rs.getString("opt2");
                        String opt3 = rs.getString("opt3");
                        String opt4 = rs.getString("opt4");
                        String correctAns = rs.getString("correct_ans");
                        String submittedAns = rs.getString("submitted_answer");
                        boolean isCorrect = rs.getBoolean("is_correct");
        %>
                        <div class="question <%= isCorrect ? "correct" : "wrong" %>">
                            <p><strong>Q:</strong> <%= question %></p>
                            <p>A. <%= opt1 %><br>B. <%= opt2 %><br>C. <%= opt3 %><br>D. <%= opt4 %></p>
                            <p><strong>Submitted Answer:</strong> 
                                <%= (submittedAns != null ? submittedAns : "<em>Not Answered</em>") %></p>
                            <p><strong>Correct Answer:</strong> <%= correctAns %></p>
                            <p><strong>Result:</strong> 
                                <%= isCorrect ? "<span style='color:#00ff88;'>Correct</span>" 
                                              : "<span style='color:#ff4d4d;'>Wrong</span>" %>
                            </p>
                        </div>
        <%
                    }

                    if (!hasData) {
                        out.println("<p style='text-align:center;color:#ccc;'>No result data found for this quiz.</p>");
                    }

                    rs.close();
                    stmt.close();
                    con.close();
                } catch (Exception e) {
                    out.println("<p style='text-align:center;color:#ff7777;'>You did not give this quiz or no results found.</p>");
                }
            } else {
                out.println("<p style='text-align:center;color:#ccc;'>Invalid session or missing quiz information.</p>");
            }
        %>
        <a href="StudentDashboard.jsp">
            <button type="button">Back to Dashboard</button>
        </a>
    </div>
</body>
</html>
