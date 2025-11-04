<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quiz Results</title>
    <style>
        body {
            font-family: "Poppins", sans-serif;
            background: linear-gradient(135deg, #0a0a12, #1e1e2e);
            color: #fff;
            margin: 0;
            padding: 0;
        }

        .result-container {
            max-width: 800px;
            margin: 50px auto;
            background: rgba(255, 255, 255, 0.08);
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 0 25px rgba(33, 150, 243, 0.4);
            position: relative;
        }

        h1 {
            text-align: center;
            color: #00bcd4;
            margin-bottom: 10px;
        }

        hr {
            border: 0;
            height: 2px;
            background: linear-gradient(90deg, #00bcd4, #9c27b0);
            margin-bottom: 20px;
        }

        .question {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 15px;
            transition: 0.3s;
        }

        .question:hover {
            background: rgba(255, 255, 255, 0.12);
            transform: scale(1.01);
        }

        strong {
            color: #00bcd4;
        }

        .score-section {
            text-align: center;
            margin-top: 30px;
            font-size: 18px;
            color: #fff;
        }

        .progress-container {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            width: 100%;
            height: 25px;
            margin-top: 15px;
            overflow: hidden;
        }

        .progress-bar {
            height: 100%;
            width: 0%;
            border-radius: 20px;
            background: linear-gradient(90deg, #00bcd4, #9c27b0);
            animation: growBar 2s forwards;
        }

        @keyframes growBar {
            from { width: 0%; }
            to { width: var(--progress); }
        }

/*        .progress-top {
            position: absolute;
            top: 0;
            left: 0;
            height: 4px;
            width: 0;
            background: linear-gradient(90deg, #00bcd4, #9c27b0);
            animation: loadTop 2s ease-out forwards;
        }

        @keyframes loadTop {
            from { width: 0; }
            to { width: 100%; }
        }*/

        p {
            line-height: 1.6;
        }
    </style>
</head>
<body>
    <div class="result-container">
        <div class="progress-top"></div>
        <h1>Quiz Results</h1><hr>

        <%
            String student = request.getParameter("StudentTable");
            String tableName = request.getParameter("tableName");
            String resultTableName = student.replaceAll("@", "_").replaceAll("\\.", "_") + "_" + tableName;
            
            out.print("<b>Email: </b>" + student);
            out.print("<br><b>Subject: </b>" + tableName);

            int correctCount = 0, totalQuestions = 0;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/quiz", "root", "");

                String query = "SELECT tb1.question, tb1.opt1, tb1.opt2, tb1.opt3, tb1.opt4, tb1.correct_ans, " +
                               "tb2.submitted_answer, tb2.is_correct " +
                               "FROM " + tableName + " tb1 " +
                               "JOIN " + resultTableName + " tb2 ON tb1.id = tb2.question_id";

                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery(query);

                while (rs.next()) {
                    String question = rs.getString("question");
                    String opt1 = rs.getString("opt1");
                    String opt2 = rs.getString("opt2");
                    String opt3 = rs.getString("opt3");
                    String opt4 = rs.getString("opt4");
                    String correctAns = rs.getString("correct_ans");
                    String submittedAns = rs.getString("submitted_answer");
                    boolean isCorrect = rs.getBoolean("is_correct");

                    totalQuestions++;
                    if (isCorrect) correctCount++;
        %>
                    <div class="question">
                        <strong>Q:</strong> <%= question %><br>
                        A. <%= opt1 %><br>
                        B. <%= opt2 %><br>
                        C. <%= opt3 %><br>
                        D. <%= opt4 %><br>
                        <strong>Submitted Answer:</strong> <%= (submittedAns != null ? submittedAns : "Not Answered") %><br>
                        <strong>Correct Answer:</strong> <%= correctAns %><br>
                        <strong>Is Correct:</strong> <%= isCorrect ? "Correct" : "Wrong" %>
                    </div>
        <%
                }
                rs.close();
                stmt.close();
                con.close();
            } catch (Exception e) {
                out.println("<p>Student did not give this quiz.</p>");
            }

            double percentage = (totalQuestions > 0) ? ((double)correctCount / totalQuestions) * 100 : 0;
        %>

        <div class="score-section">
            <hr>
            <p><strong>Score:</strong> <%= correctCount %> / <%= totalQuestions %> correct</p>
            <p><strong>Percentage:</strong> <%= String.format("%.2f", percentage) %>%</p>
            <div class="progress-container">
                <div class="progress-bar" style="--progress:<%= percentage %>%"></div>
            </div>
        </div>
    </div>
</body>
</html>
