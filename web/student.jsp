<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login - Quiz Portal</title>
    <style>
    /* General Body Style */
        body {
            margin: 0;
            font-family: "Poppins", sans-serif;
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* Login Box */
        .login-box {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(12px);
            border-radius: 15px;
            padding: 40px 50px;
            box-shadow: 0 0 25px rgba(0, 0, 0, 0.2);
            text-align: center;
            width: 350px;
            animation: fadeIn 0.6s ease-in-out;
        }

        /* Heading */
        .login-box h2 {
            color: #fff;
            font-size: 26px;
            margin-bottom: 25px;
            letter-spacing: 1px;
        }

        /* Input Fields */
        .login-box input[type="email"],
        .login-box input[type="password"] {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: none;
            outline: none;
            border-radius: 8px;
            font-size: 15px;
            background: rgba(255, 255, 255, 0.8);
            color: #333;
            transition: all 0.3s ease;
        }

        .login-box input[type="email"]:focus,
        .login-box input[type="password"]:focus {
            background: #fff;
            box-shadow: 0 0 8px #6a11cb;
        }

        /* Submit Button */
        .login-box input[type="submit"] {
            width: 100%;
            padding: 12px;
            margin-top: 15px;
            border: none;
            border-radius: 8px;
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s ease, transform 0.2s;
        }

        .login-box input[type="submit"]:hover {
            transform: translateY(-2px);
            background: linear-gradient(135deg, #2575fc, #6a11cb);
        }

        /* Back Link */
        .back-link {
            display: block;
            margin-top: 20px;
            color: #fff;
            text-decoration: none;
            font-size: 15px;
            opacity: 0.8;
            transition: opacity 0.3s;
        }

        .back-link:hover {
            opacity: 1;
            text-decoration: underline;
        }

        /* Error Message */
        #mess {
            color: #ffdddd;
            background: rgba(255, 0, 0, 0.2);
            border: 1px solid rgba(255, 0, 0, 0.4);
            border-radius: 6px;
            padding: 8px;
            font-size: 14px;
            margin-top: 10px;
        }

        /* Animation */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: scale(0.9);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

    </style>
</head>
<body>

    <div class="login-box">
        <h2>Student Login</h2>
        <form action="student.jsp" method="post">
            <input type="email" name="username" placeholder="Email" required id="email">
            <input type="password" name="password" placeholder="Password" required id="password"><br>
            <!--<div id="mess"></div>-->
            <input type="submit" value="Login">
        </form>
        <a href="index.jsp" class="back-link">← Back to Home</a>
    </div>

    <%
        if("POST".equalsIgnoreCase(request.getMethod())){
            String email = request.getParameter("username");
            String password = request.getParameter("password");
            try{
                Class.forName("com.mysql.cj.jdbc.Driver");  
                Connection con=DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/quiz","root","");


                String check = "select * from student where email=? and password=?";
                PreparedStatement ps = con.prepareStatement(check);
                    ps.setString(1, email);
                    ps.setString(2, password);
                    ResultSet rs = ps.executeQuery();
                    if(rs.next()){
                        HttpSession sess = request.getSession();
                        sess.setAttribute("StEmail", email);    //  sending to AdminDashboard.jsp
                            response.sendRedirect("StudentDashboard.jsp");
                    }else{
                       out.println("<script>document.getElementById('mess').innerHTML='Incorrect LoginId or Password ';</script>");
                    }

            }catch(Exception ex){
                response.getWriter().print("Error: "+ex.getMessage());
            }
        }    
    %>
</body>
</html>
