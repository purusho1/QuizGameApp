<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.quiz.model.*, com.quiz.dao.*" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    QuestionDAO qDao = new QuestionDAO();
    ResultDAO rDao = new ResultDAO();
    List<Category> categories = qDao.getAllCategories();
    List<QuizResult> leaderboard = rDao.getTopLeaderboard(10);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Player Dashboard - Quiz Arena</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-primary px-4">
    <span class="navbar-brand fw-bold">Quiz Arena</span>
    <div>
        <span class="text-white me-3">Welcome, <strong><%= user.getUsername() %></strong></span>
        <a href="logout" class="btn btn-outline-light btn-sm">Logout</a>
    </div>
</nav>

<div class="container my-4">
    <% if ("noquestions".equals(request.getParameter("error"))) { %>
        <div class="alert alert-warning">No questions added for that category yet. Try Java or ask Admin to add questions!</div>
    <% } %>

    <div class="row g-4">
        <!-- Left: Choose Quiz Category -->
        <div class="col-md-6">
            <div class="card shadow-sm p-4">
                <h4 class="mb-3">Select a Quiz Category</h4>
                <div class="list-group">
                    <% for (Category c : categories) { %>
                        <div class="list-group-item d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="mb-0"><%= c.getCategoryName() %></h6>
                                <small class="text-muted">30 seconds per question</small>
                            </div>
                            <a href="startQuiz?categoryId=<%= c.getCategoryId() %>&categoryName=<%= c.getCategoryName() %>" 
                               class="btn btn-success btn-sm">Start Quiz</a>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>

        <!-- Right: Global Leaderboard -->
        <div class="col-md-6">
            <div class="card shadow-sm p-4">
                <h4 class="mb-3">Top 10 Leaderboard</h4>
                <% if (leaderboard.isEmpty()) { %>
                    <p class="text-muted">No scores recorded yet. Be the first to play!</p>
                <% } else { %>
                    <table class="table table-striped table-hover align-middle">
                        <thead class="table-dark">
                            <tr>
                                <th>#</th>
                                <th>Player</th>
                                <th>Category</th>
                                <th>Score</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% int rank = 1;
                               for (QuizResult r : leaderboard) { %>
                                <tr>
                                    <td><strong><%= rank++ %></strong></td>
                                    <td><%= r.getUsername() %></td>
                                    <td><span class="badge bg-info text-dark"><%= r.getCategoryName() %></span></td>
                                    <td><strong><%= r.getScore() %> / <%= r.getTotalQuestions() %></strong></td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                <% } %>
            </div>
        </div>
    </div>
</div>
</body>
</html>