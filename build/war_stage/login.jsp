<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
    HttpSession s = request.getSession(false);

    if (s != null && s.getAttribute("loggedUser") != null) {
        response.sendRedirect(request.getContextPath() + "/dashboard");
        return;
    }

    String error = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
    String savedUn = (String) request.getAttribute("username");

    boolean loggedOut = "true".equals(request.getParameter("logout"));
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Update Manager System</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<div class="auth-wrapper">
    <div class="auth-card">
        <div class="auth-logo">
            <div class="logo-icon">🔄</div>
            <h1>Update Manager System</h1>
            <p>VTU Mini Project &nbsp;|&nbsp; Java Dynamic Web Application</p>
        </div>

        <h2>Welcome Back</h2>
        <p class="subtitle">Sign in to manage your application updates</p>

        <% if (loggedOut) { %><div class="alert alert-info">✔ You have been logged out successfully.</div><% } %>
        <% if (error   != null) { %><div class="alert alert-danger">⚠ <%= error %></div><% } %>
        <% if (success != null) { %><div class="alert alert-success">✔ <%= success %></div><% } %>

        <form action="<%= request.getContextPath() %>/login" method="post" onsubmit="return validateLoginForm()">
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" class="form-control"
                       placeholder="Enter your username"
                       value="<%= savedUn != null ? savedUn : "" %>" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="Enter your password" required>
            </div>
            <button type="submit" class="btn btn-primary btn-block btn-lg">🔐 Sign In</button>
        </form>

        <p class="text-center mt-2" style="font-size:14px;color:var(--text-muted);">
            Don't have an account?
            <a href="<%= request.getContextPath() %>/register" style="color:var(--primary);font-weight:600;">Register here</a>
        </p>

        <div style="margin-top:20px;padding:14px;background:#f8fafc;border-radius:8px;border:1px solid var(--border);">
            <p style="font-size:12px;font-weight:700;color:var(--text-muted);margin-bottom:8px;">🔑 DEMO CREDENTIALS</p>
            <p style="font-size:13px;"><strong>Admin:</strong> admin / admin123</p>
            <p style="font-size:13px;"><strong>User:</strong> radhika / user123</p>
        </div>
    </div>
</div>
<script src="<%= request.getContextPath() %>/js/main.js"></script>
</body>
</html>
