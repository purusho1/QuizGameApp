<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.quiz.model.*" %>
<%!
    // Helper method to escape <, >, &, " so HTML tags in questions render as plain text
    public String esc(String text) {
        if (text == null) return "";
        return text.replace("&", "&amp;")
                   .replace("<", "&lt;")
                   .replace(">", "&gt;")
                   .replace("\"", "&quot;");
    }
%>
<%
    User user = (User) session.getAttribute("currentUser");
    @SuppressWarnings("unchecked")
    List<Question> questions = (List<Question>) session.getAttribute("quizQuestions");
    String categoryName = (String) session.getAttribute("quizCategoryName");

    if (user == null || questions == null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    int totalSeconds = questions.size() * 30;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= esc(categoryName) %> Quiz - Quiz Arena</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark px-4 sticky-top">
    <span class="navbar-brand"><%= esc(categoryName) %> Quiz</span>
    <span class="badge bg-danger fs-6">Time Left: <span id="timer">--:--</span></span>
</nav>

<div class="container my-4" style="max-width: 800px;">
    <form id="quizForm" action="submitQuiz" method="post">
        <% int qNum = 1;
           for (Question q : questions) { %>
            <div class="card shadow-sm p-4 mb-3">
                <div class="d-flex justify-content-between">
                    <h5>Q<%= qNum++ %>. <%= esc(q.getQuestionText()) %></h5>
                    <span class="badge bg-secondary align-self-start"><%= esc(q.getDifficulty()) %></span>
                </div>
                <hr>
                <div class="form-check mb-2">
                    <input class="form-check-input" type="radio" name="q_<%= q.getQuestionId() %>" value="A" id="q<%= q.getQuestionId() %>A">
                    <label class="form-check-label" for="q<%= q.getQuestionId() %>A">A) <%= esc(q.getOptionA()) %></label>
                </div>
                <div class="form-check mb-2">
                    <input class="form-check-input" type="radio" name="q_<%= q.getQuestionId() %>" value="B" id="q<%= q.getQuestionId() %>B">
                    <label class="form-check-label" for="q<%= q.getQuestionId() %>B">B) <%= esc(q.getOptionB()) %></label>
                </div>
                <div class="form-check mb-2">
                    <input class="form-check-input" type="radio" name="q_<%= q.getQuestionId() %>" value="C" id="q<%= q.getQuestionId() %>C">
                    <label class="form-check-label" for="q<%= q.getQuestionId() %>C">C) <%= esc(q.getOptionC()) %></label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="q_<%= q.getQuestionId() %>" value="D" id="q<%= q.getQuestionId() %>D">
                    <label class="form-check-label" for="q<%= q.getQuestionId() %>D">D) <%= esc(q.getOptionD()) %></label>
                </div>
            </div>
        <% } %>

        <button type="submit" class="btn btn-primary btn-lg w-100 mb-5">Submit Quiz</button>
    </form>
</div>

<script>
    let timeLeft = <%= totalSeconds %>;
    const timerDisplay = document.getElementById("timer");
    const quizForm = document.getElementById("quizForm");

    function updateTimer() {
        const minutes = Math.floor(timeLeft / 60);
        const seconds = timeLeft % 60;
        timerDisplay.textContent = 
            String(minutes).padStart(2, '0') + ":" + String(seconds).padStart(2, '0');

        if (timeLeft <= 0) {
            clearInterval(countdown);
            alert("Time is up! Submitting your answers automatically.");
            quizForm.submit();
        }
        timeLeft--;
    }

    updateTimer();
    const countdown = setInterval(updateTimer, 1000);
</script>
</body>
</html>