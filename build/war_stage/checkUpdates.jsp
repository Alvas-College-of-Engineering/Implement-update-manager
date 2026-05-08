<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.updatemanager.model.Update, java.util.List" %>
<%
    Update       currentVersion  = (Update)       request.getAttribute("currentVersion");
    Update       latestAvailable = (Update)       request.getAttribute("latestAvailable");
    List<Update> available       = (List<Update>) request.getAttribute("availableUpdates");
    String       checkResult     = (String)       request.getAttribute("checkResult");
    String       checkClass      = (String)       request.getAttribute("checkClass");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Check Updates - Update Manager System</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<div class="app-wrapper">
    <%@ include file="navbar.jsp" %>
    <div class="main-content">
        <div class="topbar">
            <div class="topbar-title"><h1>🔍 Check for Updates</h1><p>Compare your current version with available updates</p></div>
            <div class="topbar-actions"><a href="<%= request.getContextPath() %>/dashboard" class="btn btn-outline btn-sm">← Dashboard</a></div>
        </div>
        <div class="page-content">

            <div class="version-banner <%= checkClass %>">
                <div class="banner-icon"><% if ("danger".equals(checkClass)) { %>⚠️<% } else if ("warning".equals(checkClass)) { %>🔔<% } else { %>✅<% } %></div>
                <div class="banner-text">
                    <h3><%= checkResult %></h3>
                    <p>Current installed version: <strong><%= currentVersion != null ? currentVersion.getVersion() : "N/A" %></strong></p>
                </div>
            </div>

            <div style="display:grid;grid-template-columns:1fr 1fr;gap:20px;margin-bottom:24px;">
                <!-- Current Version -->
                <div class="card">
                    <div class="card-header"><h3>📦 Current Version</h3></div>
                    <div class="card-body">
                        <% if (currentVersion != null) { %>
                        <div style="text-align:center;padding:20px 0;">
                            <div style="font-size:48px;font-weight:800;color:var(--success);">v<%= currentVersion.getVersion() %></div>
                            <p class="text-muted mt-1"><%= currentVersion.getUpdateName() %></p>
                            <span class="badge badge-success mt-1">Installed</span>
                        </div>
                        <table class="table">
                            <tr><td class="text-muted fw-bold">Release Date</td><td><%= currentVersion.getReleaseDate() %></td></tr>
                            <tr><td class="text-muted fw-bold">Type</td><td><%= currentVersion.getUpdateType() %></td></tr>
                            <tr><td class="text-muted fw-bold">File Size</td><td><%= currentVersion.getFileSize() %></td></tr>
                        </table>
                        <% } else { %><p class="text-muted text-center" style="padding:30px 0;">No version installed yet.</p><% } %>
                    </div>
                </div>
                <!-- Latest Available -->
                <div class="card">
                    <div class="card-header"><h3>🆕 Latest Available</h3></div>
                    <div class="card-body">
                        <% if (latestAvailable != null) { %>
                        <div style="text-align:center;padding:20px 0;">
                            <div style="font-size:48px;font-weight:800;color:var(--primary);">v<%= latestAvailable.getVersion() %></div>
                            <p class="text-muted mt-1"><%= latestAvailable.getUpdateName() %></p>
                            <span class="badge badge-<%= "Critical".equals(latestAvailable.getUpdateType()) ? "danger" : "warning" %> mt-1"><%= latestAvailable.getUpdateType() %></span>
                        </div>
                        <table class="table">
                            <tr><td class="text-muted fw-bold">Release Date</td><td><%= latestAvailable.getReleaseDate() %></td></tr>
                            <tr><td class="text-muted fw-bold">Type</td><td><%= latestAvailable.getUpdateType() %></td></tr>
                            <tr><td class="text-muted fw-bold">File Size</td><td><%= latestAvailable.getFileSize() %></td></tr>
                        </table>
                        <div class="mt-2">
                            <a href="<%= request.getContextPath() %>/downloadUpdate?updateId=<%= latestAvailable.getUpdateId() %>" class="btn btn-primary btn-block">⬇️ Download This Update</a>
                        </div>
                        <% } else { %>
                        <div style="text-align:center;padding:40px 0;">
                            <div style="font-size:48px;">✅</div>
                            <p class="fw-bold mt-1">System is Up to Date</p>
                            <p class="text-muted">No updates available at this time.</p>
                        </div>
                        <% } %>
                    </div>
                </div>
            </div>

            <!-- All Available Updates -->
            <% if (available != null && !available.isEmpty()) { %>
            <div class="card">
                <div class="card-header">
                    <h3>📋 All Available Updates (<%= available.size() %>)</h3>
                    <input type="text" id="searchUpdates" class="form-control" style="width:220px;"
                           placeholder="🔍 Search updates..." onkeyup="filterTable('searchUpdates','updatesTable')">
                </div>
                <div class="card-body" style="padding:0;">
                    <div class="table-responsive">
                        <table class="table" id="updatesTable">
                            <thead><tr><th>#</th><th>Version</th><th>Update Name</th><th>Type</th><th>Release Date</th><th>File Size</th><th>Status</th><th>Action</th></tr></thead>
                            <tbody>
                                <% int sno=1; for (Update u : available) { %>
                                <tr>
                                    <td><%= sno++ %></td>
                                    <td><span class="badge badge-primary">v<%= u.getVersion() %></span></td>
                                    <td><strong><%= u.getUpdateName() %></strong></td>
                                    <td><span class="badge <%= "Critical".equals(u.getUpdateType()) ? "badge-danger" : "Major".equals(u.getUpdateType()) ? "badge-warning" : "badge-info" %>"><%= u.getUpdateType() %></span></td>
                                    <td><%= u.getReleaseDate() %></td>
                                    <td><%= u.getFileSize() %></td>
                                    <td><span class="badge badge-warning"><%= u.getStatus() %></span></td>
                                    <td><a href="<%= request.getContextPath() %>/downloadUpdate?updateId=<%= u.getUpdateId() %>" class="btn btn-primary btn-sm">⬇️ Download</a></td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <% } %>

        </div>
        <%@ include file="footer.jsp" %>
    </div>
</div>
<script src="<%= request.getContextPath() %>/js/main.js"></script>
</body>
</html>
