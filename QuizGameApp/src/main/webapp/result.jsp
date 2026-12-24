<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.quiz.model.User" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null || request.getAttribute("score") == null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    int score = (Integer) request.getAttribute("score");
    int total = (Integer) request.getAttribute("totalQuestions");
    String categoryName = (String) request.getAttribute("categoryName");
    int percentage = (total > 0) ? (score * 100) / total : 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quiz Result - Quiz Arena</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5" style="max-width: 500px;">
    <div class="card shadow p-4 text-center">
        <h3 class="mb-2">Quiz Completed!</h3>
        <p class="text-muted">Category: <strong><%= categoryName %></strong></p>
        <hr>
        <h1 class="display-4 fw-bold text-primary"><%= score %> / <%= total %></h1>
        <p class="fs-5">Accuracy: <strong><%= percentage %>%</strong></p>
        <div class="mt-4 d-grid gap-2">
            <a href="dashboard.jsp" class="btn btn-success">Back to Dashboard & Leaderboard</a>
            <a href="logout" class="btn btn-outline-secondary">Logout</a>
        </div>
    </div>
</div>
</body>
</html>