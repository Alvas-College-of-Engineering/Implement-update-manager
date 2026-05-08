<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.updatemanager.model.Update" %>
<%
    Update  update   = (Update)  request.getAttribute("update");
    Boolean dlDone   = (Boolean) request.getAttribute("downloadComplete");
    String  error    = (String)  request.getAttribute("error");
    boolean isComplete = (dlDone != null && dlDone);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Download Update - Update Manager System</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<div class="app-wrapper">
    <%@ include file="navbar.jsp" %>
    <div class="main-content">
        <div class="topbar">
            <div class="topbar-title"><h1>⬇️ Download Update</h1><p>Download the selected update package</p></div>
            <div class="topbar-actions"><a href="<%= request.getContextPath() %>/checkUpdates" class="btn btn-outline btn-sm">← Back to Updates</a></div>
        </div>
        <div class="page-content">

            <% if (error != null) { %><div class="alert alert-danger">⚠ <%= error %></div><% } %>

            <% if (update == null) { %>
            <div class="card"><div class="card-body text-center" style="padding:60px;">
                <div style="font-size:60px;">📭</div>
                <h3 class="mt-2">No Update Selected</h3>
                <p class="text-muted mt-1">Please go to Check Updates and select an update to download.</p>
                <a href="<%= request.getContextPath() %>/checkUpdates" class="btn btn-primary mt-2">🔍 Check Updates</a>
            </div></div>
            <% } else { %>

            <div style="display:grid;grid-template-columns:2fr 1fr;gap:20px;">
                <div class="card">
                    <div class="card-header">
                        <h3>📦 Update Package Details</h3>
                        <span class="badge badge-<%= "Critical".equals(update.getUpdateType()) ? "danger" : "warning" %>"><%= update.getUpdateType() %></span>
                    </div>
                    <div class="card-body">
                        <div class="update-item" style="margin-bottom:20px;">
                            <div class="update-icon" style="background:var(--primary-light);color:var(--primary);">📦</div>
                            <div class="update-details">
                                <h4><%= update.getUpdateName() %></h4>
                                <p><%= update.getDescription() %></p>
                                <div class="update-meta">
                                    <span>🏷️ Version: <strong>v<%= update.getVersion() %></strong></span>
                                    <span>📅 Released: <strong><%= update.getReleaseDate() %></strong></span>
                                    <span>💾 Size: <strong><%= update.getFileSize() %></strong></span>
                                    <span>🔖 Type: <strong><%= update.getUpdateType() %></strong></span>
                                </div>
                            </div>
                        </div>

                        <!-- Progress -->
                        <div id="progressSection" class="<%= isComplete ? "" : "hidden" %>">
                            <div class="progress-wrapper">
                                <div class="progress-label">
                                    <span>Downloading <%= update.getUpdateName() %>...</span>
                                    <span id="progressPercent"><%= isComplete ? "100" : "0" %>%</span>
                                </div>
                                <div class="progress-bar-bg">
                                    <div class="progress-bar-fill" id="progressFill" style="width:<%= isComplete ? "100" : "0" %>%;"></div>
                                </div>
                            </div>
                            <p id="progressStatus" style="font-size:13px;color:var(--text-muted);margin-top:8px;">
                                <%= isComplete ? "✔ Download complete! (" + update.getFileSize() + ")" : "Starting download..." %>
                            </p>
                        </div>

                        <!-- Install section (after download) -->
                        <div id="installSection" class="<%= isComplete ? "" : "hidden" %>" style="margin-top:16px;">
                            <div class="alert alert-success">✔ <strong><%= update.getUpdateName() %></strong> downloaded successfully! Ready to install.</div>
                            <a href="<%= request.getContextPath() %>/installUpdate" class="btn btn-success btn-lg btn-block">⚙️ Proceed to Install</a>
                        </div>

                        <!-- Download button -->
                        <% if (!isComplete) { %>
                        <button id="downloadBtn" class="btn btn-primary btn-lg btn-block"
                                onclick="startDownload(<%= update.getUpdateId() %>,'<%= update.getUpdateName().replace("'","\\'") %>','<%= update.getFileSize() %>')">
                            ⬇️ Start Download (<%= update.getFileSize() %>)
                        </button>
                        <% } %>

                        <form id="downloadForm" action="<%= request.getContextPath() %>/downloadUpdate" method="post" style="display:none;">
                            <input type="hidden" name="updateId" value="<%= update.getUpdateId() %>">
                        </form>
                    </div>
                </div>

                <div>
                    <div class="card">
                        <div class="card-header"><h3>ℹ️ Update Info</h3></div>
                        <div class="card-body">
                            <table class="table">
                                <tr><td class="text-muted">Version</td><td><span class="badge badge-primary">v<%= update.getVersion() %></span></td></tr>
                                <tr><td class="text-muted">Type</td><td><span class="badge badge-<%= "Critical".equals(update.getUpdateType()) ? "danger" : "info" %>"><%= update.getUpdateType() %></span></td></tr>
                                <tr><td class="text-muted">Size</td><td><strong><%= update.getFileSize() %></strong></td></tr>
                                <tr><td class="text-muted">Released</td><td><%= update.getReleaseDate() %></td></tr>
                                <tr><td class="text-muted">Status</td><td><span class="badge badge-warning"><%= update.getStatus() %></span></td></tr>
                            </table>
                        </div>
                    </div>
                    <div class="card">
                        <div class="card-header"><h3>📝 Release Notes</h3></div>
                        <div class="card-body"><p style="font-size:13px;color:var(--text-muted);line-height:1.7;"><%= update.getDescription() %></p></div>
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
