<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <title>Quiz Table Creator</title>
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
  <link rel="stylesheet" href="css/styles.css">

  <style>
    body {
      margin: 0;
      font-family: "Poppins", sans-serif;
      background: linear-gradient(144deg,rgba(16, 16, 36, 1) 0%, rgba(67, 67, 105, 1) 100%);
      color: #fff;
      min-height: fit-content;
    }

    .top-bar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      background: rgba(255, 255, 255, 0.08);
      padding: 15px 25px;
      border-bottom: 2px solid #00bcd4;
      box-shadow: 0 4px 15px rgba(0, 188, 212, 0.2);
      flex-wrap: wrap;
    }

    .section {
      margin: 10px 0;
    }

    input[type="text"], input[type="number"], select {
      padding: 10px;
      border: none;
      border-radius: 8px;
      width: 250px;
      margin-right: 10px;
      background: rgba(255, 255, 255, 0.1);
      color: #fff;
      outline: none;
    }

    input::placeholder {
      color: #ccc;
    }

    button {
      background: linear-gradient(90deg, #00bcd4, #9c27b0);
      border: none;
      color: #fff;
      padding: 10px 15px;
      border-radius: 8px;
      cursor: pointer;
      transition: 0.3s;
    }

    button:hover {
      transform: scale(1.05);
      box-shadow: 0 0 15px rgba(156, 39, 176, 0.6);
    }

    #tablesList {
      padding: 30px;
      max-width: 800px;
      margin: 30px auto;
      background: rgba(255, 255, 255, 0.05);
      border-radius: 15px;
      box-shadow: 0 0 25px rgba(33, 150, 243, 0.3);
      animation: fadeIn 1s ease-in-out;
    }

    #quizForm p {
      margin: 10px 0 5px;
      color: #00bcd4;
    }

    #quizForm input[type="text"], #quizForm input[type="number"] {
      width: 100%;
      margin-bottom: 15px;
    }

    #quizForm button[type="submit"] {
      margin-top: 15px;
      width: 100%;
      background: linear-gradient(90deg, #2196f3, #9c27b0);
    }

    #quizForm button[type="submit"]:hover {
      box-shadow: 0 0 20px rgba(156, 39, 176, 0.5);
    }

    h2 {
      text-align: center;
      color: #00bcd4;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }
  </style>
</head>

<body>
  <div class="top-bar">
    <div class="section">
      <input type="text" id="quizName" placeholder="Enter Quiz Name" />
      <button id="createQuizBtn">Create Quiz Table</button>
      <a href="AdminDashboard.jsp"><button type="button">Dashboard</button></a>
    </div>

    <div class="section">
      <strong>Quiz Tables:</strong>
      <select id="quizTablesDropdown"></select>
    </div>
  </div>

  <div id="tablesList">
    <form id="quizForm">
      <h2>Add Question</h2>
      <p>Question</p>
      <input type="text" name="question" placeholder="Enter your question here..." required />

      <p>Options</p>
      <input type="text" name="opt1" placeholder="Option 1" required />
      <input type="text" name="opt2" placeholder="Option 2" required />
      <input type="text" name="opt3" placeholder="Option 3" required />
      <input type="text" name="opt4" placeholder="Option 4" required />

      <p>Correct Answer</p>
      <input type="text" name="answer" placeholder="Enter the correct answer" required />

      <p>Marks</p>
      <input type="number" name="marks" placeholder="Enter marks for this question" required />

      <button type="submit">Submit Question</button>
    </form>
  </div>

  <script>
    // Load quiz tables
    function loadTables() {
      $.ajax({
        url: '<%=request.getContextPath()%>/ListTablesServlet',
        type: 'GET',
        success: function (data) {
          let dropdown = $('#quizTablesDropdown');
          dropdown.empty();
          dropdown.append(data);
        },
        error: function (err) {
          alert("Error loading quiz tables: " + (err.responseText || err.statusText));
        }
      });
    }

    // Create quiz table
    $('#createQuizBtn').on('click', function () {
      let name = $('#quizName').val().trim();
      if (!name) { alert("Enter quiz name"); return; }

      $.ajax({
        url: '<%=request.getContextPath()%>/createquiz',
        type: 'POST',
        data: { name: name },
        success: function (res) {
          alert(res);
          $('#quizName').val('');
          loadTables();
        },
        error: function (xhr) {
          alert("Error creating quiz table: " + xhr.responseText);
        }
      });
    });

    // Submit question
    $('#quizForm').on('submit', function (e) {
      e.preventDefault();
      let selectedTable = $('#quizTablesDropdown').val();
      if (!selectedTable) { alert("Please select a quiz table"); return; }

      let formData = $(this).serialize() + '&quizTable=' + encodeURIComponent(selectedTable);

      $.ajax({
        url: '<%=request.getContextPath()%>/submitQuestion',
        type: 'POST',
        data: formData,
        success: function (res) {
          alert(res);
          if (res && res.indexOf("successfully") !== -1) {
            $('#quizForm')[0].reset();
          }
        },
        error: function (xhr) {
          alert("Error submitting the question: " + xhr.responseText);
        }
      });
    });

    $(document).ready(function () {
      loadTables();
    });
  </script>
</body>
</html>
