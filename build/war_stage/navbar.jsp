<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.updatemanager.model.User" %>
<%
    User navUser   = (User) session.getAttribute("loggedUser");
    String navFull = (navUser != null) ? navUser.getFullname() : "Guest";
    String navRole = (navUser != null) ? navUser.getRole()     : "user";
    String avatar  = navFull.length() > 0 ? String.valueOf(navFull.charAt(0)).toUpperCase() : "U";
    String ctx     = request.getContextPath();
    String uri     = request.getRequestURI();
%>
<aside class="sidebar" id="sidebar">
    <div class="sidebar-brand">
        <div class="brand-icon">🔄</div>
        <h2>Update Manager</h2>
        <span>System v2.0</span>
    </div>
    <nav class="sidebar-nav">
        <p class="nav-section-title">Main Menu</p>
        <a href="<%= ctx %>/dashboard"      class="<%= uri.contains("dashboard")    ? "active" : "" %>"><span class="nav-icon">🏠</span> Dashboard</a>
        <a href="<%= ctx %>/checkUpdates"   class="<%= uri.contains("checkUpdates") ? "active" : "" %>"><span class="nav-icon">🔍</span> Check Updates</a>
        <a href="<%= ctx %>/downloadUpdate" class="<%= uri.contains("download")     ? "active" : "" %>"><span class="nav-icon">⬇️</span> Download Update</a>
        <a href="<%= ctx %>/installUpdate"  class="<%= uri.contains("install")      ? "active" : "" %>"><span class="nav-icon">⚙️</span> Install Update</a>
        <a href="<%= ctx %>/history"        class="<%= uri.contains("history")      ? "active" : "" %>"><span class="nav-icon">📋</span> Update History</a>
        <% if ("admin".equals(navRole)) { %>
        <p class="nav-section-title">Administration</p>
        <a href="<%= ctx %>/admin"          class="<%= uri.contains("admin")        ? "active" : "" %>"><span class="nav-icon">🛡️</span> Admin Panel</a>
        <% } %>
    </nav>
    <div class="sidebar-footer">
        <div class="user-info">
            <div class="user-avatar"><%= avatar %></div>
            <div class="user-details">
                <div class="user-name"><%= navFull %></div>
                <div class="user-role"><%= navRole.toUpperCase() %></div>
            </div>
        </div>
        <a href="<%= ctx %>/logout" class="btn btn-danger btn-sm btn-block">🚪 Logout</a>
    </div>
</aside>
