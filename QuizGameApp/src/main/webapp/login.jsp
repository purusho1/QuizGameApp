<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Quiz Arena</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5" style="max-width: 440px;">
    <div class="card shadow-sm p-4">
        <h3 class="text-center mb-3">Quiz Arena</h3>

        <!-- Role Choice Tabs: User Login vs Admin Login -->
        <div class="btn-group w-100 mb-4" role="group">
            <button type="button" id="userTabBtn" class="btn btn-primary active" onclick="selectLoginType('PLAYER')">
                User Login
            </button>
            <button type="button" id="adminTabBtn" class="btn btn-outline-dark" onclick="selectLoginType('ADMIN')">
                Admin Login
            </button>
        </div>

        <h5 id="loginHeading" class="text-center text-primary mb-3">Player Sign In</h5>

        <% String error = request.getParameter("error");
           String msg = request.getParameter("msg");
           if ("registered".equals(msg)) { %>
            <div class="alert alert-success">Account created! Please login.</div>
        <% } else if ("loggedout".equals(msg)) { %>
            <div class="alert alert-info">You have been logged out.</div>
        <% } else if ("invalid".equals(error)) { %>
            <div class="alert alert-danger">Invalid email or password.</div>
        <% } else if ("unauthorized_admin".equals(error)) { %>
            <div class="alert alert-danger">Access denied! This account does not have Admin privileges.</div>
        <% } else if ("use_admin_login".equals(error)) { %>
            <div class="alert alert-warning">Admin account detected. Please switch to the <strong>Admin Login</strong> tab.</div>
        <% } %>

        <form action="login" method="post">
            <!-- Hidden field tells LoginServlet which portal was chosen -->
            <input type="hidden" name="loginType" id="loginType" value="PLAYER">

            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" required>
            </div>
            <button type="submit" id="submitBtn" class="btn btn-primary w-100">Login as Player</button>
        </form>

        <p id="registerLink" class="text-center mt-3 mb-0">
            New player? <a href="register.jsp">Register here</a>
        </p>
    </div>
</div>

<script>
    function selectLoginType(type) {
        const loginTypeInput = document.getElementById("loginType");
        const heading = document.getElementById("loginHeading");
        const submitBtn = document.getElementById("submitBtn");
        const userTabBtn = document.getElementById("userTabBtn");
        const adminTabBtn = document.getElementById("adminTabBtn");
        const registerLink = document.getElementById("registerLink");

        loginTypeInput.value = type;

        if (type === "ADMIN") {
            heading.textContent = "Admin Portal Sign In";
            heading.className = "text-center text-dark mb-3";
            submitBtn.textContent = "Login as Admin";
            submitBtn.className = "btn btn-dark w-100";

            adminTabBtn.className = "btn btn-dark active";
            userTabBtn.className = "btn btn-outline-primary";
            registerLink.style.display = "none";
        } else {
            heading.textContent = "Player Sign In";
            heading.className = "text-center text-primary mb-3";
            submitBtn.textContent = "Login as Player";
            submitBtn.className = "btn btn-primary w-100";

            userTabBtn.className = "btn btn-primary active";
            adminTabBtn.className = "btn btn-outline-dark";
            registerLink.style.display = "block";
        }
    }
</script>
</body>
</html>