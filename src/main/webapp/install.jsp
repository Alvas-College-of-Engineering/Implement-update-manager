<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.updatemanager.model.Update" %>
<%
    Update  update      = (Update)  request.getAttribute("update");
    Boolean instDone    = (Boolean) request.getAttribute("installComplete");
    String  success     = (String)  request.getAttribute("success");
    String  error       = (String)  request.getAttribute("error");
    boolean isDone      = (instDone != null && instDone);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Install Update - Update Manager System</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<div class="app-wrapper">
    <%@ include file="navbar.jsp" %>
    <div class="main-content">
        <div class="topbar">
            <div class="topbar-title"><h1>⚙️ Install Update</h1><p>Install the downloaded update package</p></div>
            <div class="topbar-actions"><a href="<%= request.getContextPath() %>/checkUpdates" class="btn btn-outline btn-sm">← Back</a></div>
        </div>
        <div class="page-content">

            <% if (error != null) { %><div class="alert alert-danger">⚠ <%= error %></div><% } %>

            <% if (update == null && !isDone) { %>
            <div class="card"><div class="card-body text-center" style="padding:60px;">
                <div style="font-size:60px;">📭</div>
                <h3 class="mt-2">No Update Ready to Install</h3>
                <p class="text-muted mt-1">Please download an update first before installing.</p>
                <a href="<%= request.getContextPath() %>/checkUpdates" class="btn btn-primary mt-2">🔍 Check Updates</a>
            </div></div>

            <% } else if (isDone) { %>
            <div class="version-banner success">
                <div class="banner-icon">🎉</div>
                <div class="banner-text"><h3>Installation Successful!</h3><p><%= success %></p></div>
            </div>
            <div class="card"><div class="card-body text-center" style="padding:40px;">
                <div style="font-size:72px;">✅</div>
                <h2 class="mt-2">Update Installed Successfully</h2>
                <p class="text-muted mt-1">
                    <strong><%= update != null ? update.getUpdateName() : "" %></strong> has been installed.
                    Your system is now running version <strong><%= update != null ? update.getVersion() : "" %></strong>.
                </p>
                <div style="display:flex;gap:12px;justify-content:center;margin-top:24px;">
                    <a href="<%= request.getContextPath() %>/dashboard" class="btn btn-primary btn-lg">🏠 Go to Dashboard</a>
                    <a href="<%= request.getContextPath() %>/history"   class="btn btn-secondary btn-lg">📋 View History</a>
                </div>
            </div></div>

            <% } else { %>
            <div style="display:grid;grid-template-columns:2fr 1fr;gap:20px;">
                <div class="card">
                    <div class="card-header">
                        <h3>⚙️ Installing: <%= update.getUpdateName() %></h3>
                        <span class="badge badge-primary">v<%= update.getVersion() %></span>
                    </div>
                    <div class="card-body">
                        <div class="install-steps">
                            <div class="install-step">
                                <div class="step-indicator pending" id="step0">1</div>
                                <div><strong>Prepare Environment</strong><p style="font-size:12px;color:var(--text-muted);">Verify system requirements and prepare installation</p></div>
                            </div>
                            <div class="install-step">
                                <div class="step-indicator pending" id="step1">2</div>
                                <div><strong>Extract &amp; Apply Files</strong><p style="font-size:12px;color:var(--text-muted);">Extract update package and apply changes</p></div>
                            </div>
                            <div class="install-step">
                                <div class="step-indicator pending" id="step2">3</div>
                                <div><strong>Finalize Installation</strong><p style="font-size:12px;color:var(--text-muted);">Update database records and verify installation</p></div>
                            </div>
                        </div>

                        <div id="installProgress" class="hidden" style="margin-top:20px;">
                            <div class="progress-wrapper">
                                <div class="progress-label"><span>Installing...</span><span id="installPercent">0%</span></div>
                                <div class="progress-bar-bg"><div class="progress-bar-fill" id="installFill" style="width:0%;"></div></div>
                            </div>
                            <p id="installStatus" style="font-size:13px;color:var(--text-muted);margin-top:8px;">Preparing installation...</p>
                        </div>

                        <div style="margin-top:24px;">
                            <button id="installBtn" class="btn btn-success btn-lg btn-block"
                                    onclick="startInstall(<%= update.getUpdateId() %>)">
                                ⚙️ Start Installation
                            </button>
                        </div>

                        <form id="installForm" action="<%= request.getContextPath() %>/installUpdate" method="post" style="display:none;">
                            <input type="hidden" name="updateId" value="<%= update.getUpdateId() %>">
                        </form>
                    </div>
                </div>

                <div>
                    <div class="card">
                        <div class="card-header"><h3>📦 Package Info</h3></div>
                        <div class="card-body">
                            <table class="table">
                                <tr><td class="text-muted">Version</td><td><span class="badge badge-primary">v<%= update.getVersion() %></span></td></tr>
                                <tr><td class="text-muted">Name</td><td><%= update.getUpdateName() %></td></tr>
                                <tr><td class="text-muted">Type</td><td><span class="badge badge-<%= "Critical".equals(update.getUpdateType()) ? "danger" : "info" %>"><%= update.getUpdateType() %></span></td></tr>
                                <tr><td class="text-muted">Size</td><td><%= update.getFileSize() %></td></tr>
                                <tr><td class="text-muted">Released</td><td><%= update.getReleaseDate() %></td></tr>
                            </table>
                        </div>
                    </div>
                    <div class="card">
                        <div class="card-header"><h3>⚠️ Important</h3></div>
                        <div class="card-body">
                            <div class="alert alert-warning" style="margin:0;">
                                <p style="font-size:13px;">⚠️ Do not close this window during installation. The process will complete automatically.</p>
                            </div>
                        </div>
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
