<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String error    = (String) request.getAttribute("error");
    String fullname = (String) request.getAttribute("fullname");
    String email    = (String) request.getAttribute("email");
    String username = (String) request.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Update Manager System</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<div class="auth-wrapper">
    <div class="auth-card" style="max-width:480px;">
        <div class="auth-logo">
            <div class="logo-icon">🔄</div>
            <h1>Update Manager System</h1>
            <p>Create your account</p>
        </div>
        <h2>Create Account</h2>
        <p class="subtitle">Register to access the Update Manager</p>

        <% if (error != null) { %><div class="alert alert-danger">⚠ <%= error %></div><% } %>

        <form action="<%= request.getContextPath() %>/register" method="post" onsubmit="return validateRegisterForm()">
            <div class="form-group">
                <label for="fullname">Full Name</label>
                <input type="text" id="fullname" name="fullname" class="form-control"
                       placeholder="Enter your full name"
                       value="<%= fullname != null ? fullname : "" %>" required>
            </div>
            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" class="form-control"
                       placeholder="Enter your email"
                       value="<%= email != null ? email : "" %>" required>
            </div>
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" class="form-control"
                       placeholder="Choose a username"
                       value="<%= username != null ? username : "" %>" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="Minimum 6 characters" required>
            </div>
            <div class="form-group">
                <label for="confirmPassword">Confirm Password</label>
                <input type="password" id="confirmPassword" name="confirmPassword" class="form-control"
                       placeholder="Re-enter your password" required>
            </div>
            <button type="submit" class="btn btn-primary btn-block btn-lg">✅ Create Account</button>
        </form>

        <p class="text-center mt-2" style="font-size:14px;color:var(--text-muted);">
            Already have an account?
            <a href="<%= request.getContextPath() %>/login" style="color:var(--primary);font-weight:600;">Sign in here</a>
        </p>
    </div>
</div>
<script src="<%= request.getContextPath() %>/js/main.js"></script>
</body>
</html>
