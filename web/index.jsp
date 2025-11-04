<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quiz Portal</title>
    <style>
        body {
            margin: 0;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: Arial, sans-serif;
            background: linear-gradient(to bottom right, rgba(131, 58, 180, 1) 0%, rgba(189, 36, 36, 1) 50%, rgba(252, 176, 69, 1) 100%);
            color: #fff;
        }

        .container-card {
            background: rgba(0, 0, 0, 0.3);
            border: 2px solid rgba(255, 255, 255, 0.4);
            border-radius: 12px;
            padding: 30px 40px;
            text-align: center;
            width: 90%;
            max-width: 400px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
        }

        h1 {
            font-size: 1.8rem;
            margin-bottom: 10px;
        }

        .muted {
            font-size: 1rem;
            color: rgba(255, 255, 255, 0.8);
            margin-bottom: 20px;
        }

        .buttons {
            display: flex;
            gap: 12px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            background-color: #fff;
            color: #333;
            border: none;
            padding: 10px 18px;
            font-size: 1rem;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn:hover {
            background-color: #2196f3;
            color: white;
        }

        @media (max-width: 480px) {
            h1 {
                font-size: 1.5rem;
            }

            .btn {
                width: 100%;
                padding: 12px;
            }

            .container-card {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <div class="container-card">
        <h1>Welcome to the Quiz Portal</h1>
        <p class="muted">Please select your login type to continue</p>
        <div class="buttons">
            <button class="btn" onclick="location.href='student.jsp'">Student Login</button>
            <button class="btn" onclick="location.href='admin.jsp'">Admin Login</button>
        </div>
    </div>
</body>
</html>
