<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.updatemanager.model.User, com.updatemanager.model.Update" %>
<%
    User   loggedUser     = (User)    request.getAttribute("loggedUser");
    Update currentVer     = (Update)  request.getAttribute("currentVersion");
    Update latestVer      = (Update)  request.getAttribute("latestAvailable");
    int    installedCount = (Integer) request.getAttribute("installedCount");
    int    availableCount = (Integer) request.getAttribute("availableCount");
    int    criticalCount  = (Integer) request.getAttribute("criticalCount");
    String updateStatus   = (String)  request.getAttribute("updateStatus");
    String statusClass    = (String)  request.getAttribute("statusClass");
    String curVerStr      = (currentVer != null) ? currentVer.getVersion() : "N/A";
    String latVerStr      = (latestVer  != null) ? latestVer.getVersion()  : "Up to date";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Update Manager System</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<div class="app-wrapper">
    <%@ include file="navbar.jsp" %>
    <div class="main-content">

        <div class="topbar">
            <div class="topbar-title">
                <h1>🏠 Dashboard</h1>
                <p>Welcome back, <%= loggedUser != null ? loggedUser.getFullname() : "User" %>!</p>
            </div>
            <div class="topbar-actions">
                <button class="btn btn-outline btn-sm" id="sidebarToggle">☰ Menu</button>
                <a href="<%= request.getContextPath() %>/checkUpdates" class="btn btn-primary btn-sm">🔍 Check Updates</a>
            </div>
        </div>

        <div class="page-content">

            <!-- Status Banner -->
            <div class="version-banner <%= statusClass %>">
                <div class="banner-icon">
                    <% if ("danger".equals(statusClass)) { %>⚠️<% } else if ("warning".equals(statusClass)) { %>🔔<% } else { %>✅<% } %>
                </div>
                <div class="banner-text">
                    <h3><%= updateStatus %></h3>
                    <p>Current Version: <strong><%= curVerStr %></strong>
                    <% if (latestVer != null) { %> &nbsp;→&nbsp; Latest Available: <strong><%= latVerStr %></strong><% } %></p>
                </div>
                <% if (availableCount > 0) { %>
                <a href="<%= request.getContextPath() %>/checkUpdates" class="btn btn-primary" style="margin-left:auto;">View Updates →</a>
                <% } %>
            </div>

            <!-- Stats -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon blue">📦</div>
                    <div class="stat-info"><div class="stat-value"><%= curVerStr %></div><div class="stat-label">Current Version</div></div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon green">✅</div>
                    <div class="stat-info"><div class="stat-value"><%= installedCount %></div><div class="stat-label">Updates Installed</div></div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon yellow">🔔</div>
                    <div class="stat-info"><div class="stat-value"><%= availableCount %></div><div class="stat-label">Updates Available</div></div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon red">⚠️</div>
                    <div class="stat-info"><div class="stat-value"><%= criticalCount %></div><div class="stat-label">Critical Updates</div></div>
                </div>
            </div>

            <!-- Quick Actions + Version Details -->
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:20px;">
                <div class="card">
                    <div class="card-header"><h3>⚡ Quick Actions</h3></div>
                    <div class="card-body">
                        <div style="display:flex;flex-direction:column;gap:12px;">
                            <a href="<%= request.getContextPath() %>/checkUpdates"   class="btn btn-primary">🔍 Check for Updates</a>
                            <a href="<%= request.getContextPath() %>/downloadUpdate" class="btn btn-success">⬇️ Download Latest Update</a>
                            <a href="<%= request.getContextPath() %>/installUpdate"  class="btn btn-warning">⚙️ Install Update</a>
                            <a href="<%= request.getContextPath() %>/history"        class="btn btn-secondary">📋 View Update History</a>
                        </div>
                    </div>
                </div>
                <div class="card">
                    <div class="card-header"><h3>📊 Version Details</h3></div>
                    <div class="card-body">
                        <table class="table">
                            <tr><td class="fw-bold text-muted">Current Version</td><td><span class="badge badge-success"><%= curVerStr %></span></td></tr>
                            <tr><td class="fw-bold text-muted">Latest Available</td>
                                <td><% if (latestVer != null) { %><span class="badge badge-warning"><%= latVerStr %></span><% } else { %><span class="badge badge-success">Up to date</span><% } %></td></tr>
                            <tr><td class="fw-bold text-muted">Update Type</td>
                                <td><% if (latestVer != null) { %><span class="badge <%= "Critical".equals(latestVer.getUpdateType()) ? "badge-danger" : "badge-info" %>"><%= latestVer.getUpdateType() %></span><% } else { %>—<% } %></td></tr>
                            <tr><td class="fw-bold text-muted">Release Date</td><td><%= latestVer != null ? latestVer.getReleaseDate() : "—" %></td></tr>
                            <tr><td class="fw-bold text-muted">File Size</td><td><%= latestVer != null ? latestVer.getFileSize() : "—" %></td></tr>
                            <tr><td class="fw-bold text-muted">System Status</td><td><span class="badge badge-<%= statusClass %>"><%= updateStatus %></span></td></tr>
                        </table>
                    </div>
                </div>
            </div>

        </div>
        <%@ include file="footer.jsp" %>
    </div>
</div>
<script src="<%= request.getContextPath() %>/js/main.js"></script>
</body>
</html>
