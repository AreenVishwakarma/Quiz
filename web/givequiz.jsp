<%@ page import="java.sql.*" %>
<%@page import ="javax.servlet.http.HttpSession"%>
<!DOCTYPE html>
<html>
<head>
    <title>Quiz Page</title>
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

        .quiz-container {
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

        .progress-bar-container {
            background: rgba(255, 255, 255, 0.15);
            height: 15px;
            border-radius: 10px;
            overflow: hidden;
            margin-bottom: 25px;
        }

        .progress-bar {
            height: 100%;
            width: 0%;
            background: linear-gradient(90deg, #00e6e6, #007bff);
            border-radius: 10px;
            transition: width 0.3s ease;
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

        .question p {
            font-weight: 600;
            margin-bottom: 10px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            cursor: pointer;
            font-size: 1rem;
            transition: color 0.3s ease;
        }

        input[type="radio"] {
            margin-right: 10px;
            transform: scale(1.2);
            accent-color: #00bcd4;
        }

        label:hover {
            color: #00e6e6;
        }

        .submit-btn {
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

        .submit-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 0 15px #00ffaa;
        }

        @media (max-width: 600px) {
            .quiz-container {
                padding: 25px;
            }
            h1 {
                font-size: 1.6rem;
            }
            label {
                font-size: 0.95rem;
            }
        }
    </style>
</head>
<body>
    <div class="quiz-container">
        <h1>Quiz Time</h1>

        <!-- Progress Bar -->
        <div class="progress-bar-container">
            <div class="progress-bar" id="progressBar"></div>
        </div>

        <form id="quiz-form" action="SubmitPage.jsp" method="post">
            
        <%
            HttpSession sess = request.getSession();
            String email = (String) sess.getAttribute("StEmail");
            out.print("<p><b>Logged in as:</b> " + email + "</p>");
            
            String tableName = request.getParameter("tableName");
        %>
            <input type="hidden" value="<%=email%>" name="StEmail">
            <input type="hidden" value="<%=tableName%>" name="tableName">
        <%
            int questionCount = 0;
            if (tableName != null && !tableName.isEmpty()) {
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/quiz", "root", "");
                    String quiz = "SELECT * FROM " + tableName;
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery(quiz);

                    while (rs.next()) {
                        questionCount++;
                        int qid = rs.getInt("id");
                        String question = rs.getString("question");
                        String opt1 = rs.getString("opt1");
                        String opt2 = rs.getString("opt2");
                        String opt3 = rs.getString("opt3");
                        String opt4 = rs.getString("opt4");              
        %>
                        <div class="question">
                            <p><%= qid%>. <%= question %></p>
                            <label><input type="radio" name="q<%= qid %>" value="<%= opt1 %>"> A) <%= opt1 %></label>
                            <label><input type="radio" name="q<%= qid %>" value="<%= opt2 %>"> B) <%= opt2 %></label>
                            <label><input type="radio" name="q<%= qid %>" value="<%= opt3 %>"> C) <%= opt3 %></label>
                            <label><input type="radio" name="q<%= qid %>" value="<%= opt4 %>"> D) <%= opt4 %></label>
                        </div>
        <%
                    }
                    rs.close();
                    stmt.close();
                    con.close();
                } catch (Exception e) {
                    out.println("Error: " + e.getMessage());
                }
            } else {
        %>
                <p>No table selected. Please go back and select a quiz.</p>
        <%
            }
        %>
            <button type="submit" class="submit-btn">Submit Quiz</button>
        </form>
    </div>

    <script>
        // Real-time progress bar update
        const totalQuestions = document.querySelectorAll('.question').length;
        const inputs = document.querySelectorAll('input[type="radio"]');
        const progressBar = document.getElementById('progressBar');

        function updateProgress() {
            const answered = new Set();
            inputs.forEach(input => {
                if (input.checked) {
                    answered.add(input.name);
                }
            });
            const progress = (answered.size / totalQuestions) * 100;
            progressBar.style.width = progress + "%";
        }

        inputs.forEach(input => input.addEventListener('change', updateProgress));
    </script>
</body>
</html>
