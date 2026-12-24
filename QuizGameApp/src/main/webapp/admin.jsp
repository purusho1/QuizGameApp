
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.quiz.model.*, com.quiz.dao.QuestionDAO" %>
<%!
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
    if (user == null || !"ADMIN".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    QuestionDAO qDao = new QuestionDAO();
    List<Category> categories = qDao.getAllCategories();

    int selectedCatId = 1;
    if (request.getParameter("catId") != null) {
        selectedCatId = Integer.parseInt(request.getParameter("catId"));
    } else if (!categories.isEmpty()) {
        selectedCatId = categories.get(0).getCategoryId();
    }

    List<Question> questions = qDao.getQuestionsByCategory(selectedCatId);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Panel - Quiz Arena</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark px-4">
    <span class="navbar-brand">Quiz Arena | Admin Panel</span>
    <div>
        <span class="text-white me-3">Hello, <%= user.getUsername() %></span>
        <a href="logout" class="btn btn-outline-light btn-sm">Logout</a>
    </div>
</nav>

<div class="container my-4">
    <% if ("added".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-success">Question added successfully!</div>
    <% } else if ("deleted".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-warning">Question deleted.</div>
    <% } else if ("failed".equals(request.getParameter("error"))) { %>
        <div class="alert alert-danger">Failed to add question. Check inputs.</div>
    <% } %>

    <div class="row">
        <div class="col-md-5">
            <div class="card shadow-sm p-3">
                <h5 class="mb-3">Add New Question</h5>
                <form action="adminQuestion" method="post">
                    <div class="mb-2">
                        <label class="form-label">Category</label>
                        <select name="categoryId" class="form-select" required>
                            <% for (Category c : categories) { %>
                                <option value="<%= c.getCategoryId() %>" <%= (c.getCategoryId() == selectedCatId) ? "selected" : "" %>>
                                    <%= c.getCategoryName() %>
                                </option>
                            <% } %>
                        </select>
                    </div>
                    <div class="mb-2">
                        <label class="form-label">Question Text</label>
                        <textarea name="questionText" class="form-control" rows="2" required></textarea>
                    </div>
                    <div class="mb-2">
                        <label class="form-label">Option A</label>
                        <input type="text" name="optionA" class="form-control" required>
                    </div>
                    <div class="mb-2">
                        <label class="form-label">Option B</label>
                        <input type="text" name="optionB" class="form-control" required>
                    </div>
                    <div class="mb-2">
                        <label class="form-label">Option C</label>
                        <input type="text" name="optionC" class="form-control" required>
                    </div>
                    <div class="mb-2">
                        <label class="form-label">Option D</label>
                        <input type="text" name="optionD" class="form-control" required>
                    </div>
                    <div class="row mb-3">
                        <div class="col">
                            <label class="form-label">Correct Answer</label>
                            <select name="correctAnswer" class="form-select" required>
                                <option value="A">Option A</option>
                                <option value="B">Option B</option>
                                <option value="C">Option C</option>
                                <option value="D">Option D</option>
                            </select>
                        </div>
                        <div class="col">
                            <label class="form-label">Difficulty</label>
                            <select name="difficulty" class="form-select" required>
                                <option value="Easy">Easy</option>
                                <option value="Medium">Medium</option>
                                <option value="Hard">Hard</option>
                            </select>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-primary w-100">Save Question</button>
                </form>
            </div>
        </div>

        <div class="col-md-7">
            <div class="card shadow-sm p-3">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h5 class="mb-0">Existing Questions</h5>
                    <form action="admin.jsp" method="get" class="d-flex">
                        <select name="catId" class="form-select form-select-sm me-2" onchange="this.form.submit()">
                            <% for (Category c : categories) { %>
                                <option value="<%= c.getCategoryId() %>" <%= (c.getCategoryId() == selectedCatId) ? "selected" : "" %>>
                                    <%= c.getCategoryName() %>
                                </option>
                            <% } %>
                        </select>
                    </form>
                </div>

                <% if (questions.isEmpty()) { %>
                    <p class="text-muted">No questions in this category yet.</p>
                <% } else { %>
                    <div class="list-group">
                        <% for (Question q : questions) { %>
    <div class="list-group-item">
        <div class="d-flex justify-content-between">
            <strong><%= esc(q.getQuestionText()) %></strong>
            <span class="badge bg-secondary"><%= esc(q.getDifficulty()) %></span>
        </div>
        <small class="d-block mt-1 text-muted">
            A: <%= esc(q.getOptionA()) %> | B: <%= esc(q.getOptionB()) %> | 
            C: <%= esc(q.getOptionC()) %> | D: <%= esc(q.getOptionD()) %>
        </small>
        <div class="d-flex justify-content-between align-items-center mt-2">
            <span class="badge bg-success">Correct: <%= esc(q.getCorrectAnswer()) %></span>
            <a href="adminQuestion?action=delete&id=<%= q.getQuestionId() %>&catId=<%= selectedCatId %>" 
               class="btn btn-danger btn-sm"
               onclick="return confirm('Delete this question?');">Delete</a>
        </div>
    </div>
<% } %>
                    </div>
                <% } %>
            </div>
        </div>
    </div>
</div>
</body>
</html>