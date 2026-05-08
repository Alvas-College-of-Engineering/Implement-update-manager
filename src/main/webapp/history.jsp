<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.updatemanager.model.InstalledUpdate, java.util.List" %>
<%
    List<InstalledUpdate> historyList   = (List<InstalledUpdate>) request.getAttribute("historyList");
    int                   totalInstalled= (Integer) request.getAttribute("totalInstalled");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update History - Update Manager System</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<div class="app-wrapper">
    <%@ include file="navbar.jsp" %>
    <div class="main-content">
        <div class="topbar">
            <div class="topbar-title"><h1>📋 Update History</h1><p>Complete log of all installed updates</p></div>
            <div class="topbar-actions"><a href="<%= request.getContextPath() %>/dashboard" class="btn btn-outline btn-sm">← Dashboard</a></div>
        </div>
        <div class="page-content">

            <div class="stats-grid" style="grid-template-columns:repeat(3,1fr);margin-bottom:24px;">
                <div class="stat-card"><div class="stat-icon green">✅</div><div class="stat-info"><div class="stat-value"><%= totalInstalled %></div><div class="stat-label">Total Installed</div></div></div>
                <div class="stat-card"><div class="stat-icon blue">📦</div><div class="stat-info"><div class="stat-value"><%= historyList != null ? historyList.size() : 0 %></div><div class="stat-label">History Records</div></div></div>
                <div class="stat-card"><div class="stat-icon cyan">🕐</div><div class="stat-info">
                    <div class="stat-value"><% if (historyList != null && !historyList.isEmpty()) { String d = historyList.get(0).getInstallDate(); out.print(d != null ? d.substring(0,10) : "—"); } else { %>—<% } %></div>
                    <div class="stat-label">Last Installation</div>
                </div></div>
            </div>

            <div class="card">
                <div class="card-header">
                    <h3>📋 Installation History</h3>
                    <input type="text" id="historySearch" class="form-control" style="width:220px;"
                           placeholder="🔍 Search history..." onkeyup="filterTable('historySearch','historyTable')">
                </div>
                <div class="card-body" style="padding:0;">
                    <% if (historyList == null || historyList.isEmpty()) { %>
                    <div style="text-align:center;padding:60px;">
                        <div style="font-size:60px;">📭</div>
                        <h3 class="mt-2">No Installation History</h3>
                        <p class="text-muted mt-1">No updates have been installed yet.</p>
                        <a href="<%= request.getContextPath() %>/checkUpdates" class="btn btn-primary mt-2">🔍 Check for Updates</a>
                    </div>
                    <% } else { %>
                    <div class="table-responsive">
                        <table class="table" id="historyTable">
                            <thead><tr><th>#</th><th>Version</th><th>Update Name</th><th>Type</th><th>File Size</th><th>Install Date</th><th>Installed By</th><th>Status</th></tr></thead>
                            <tbody>
                                <% int sno=1; for (InstalledUpdate iu : historyList) {
                                   String uType = iu.getUpdateType(); %>
                                <tr>
                                    <td><%= sno++ %></td>
                                    <td><span class="badge badge-primary">v<%= iu.getVersion() %></span></td>
                                    <td><strong><%= iu.getUpdateName() != null ? iu.getUpdateName() : "—" %></strong></td>
                                    <td><span class="badge <%= "Critical".equals(uType) ? "badge-danger" : "Major".equals(uType) ? "badge-warning" : "badge-info" %>"><%= uType != null ? uType : "—" %></span></td>
                                    <td><%= iu.getFileSize() != null ? iu.getFileSize() : "—" %></td>
                                    <td><%= iu.getInstallDate() != null ? iu.getInstallDate() : "—" %></td>
                                    <td>
                                        <span style="display:inline-flex;align-items:center;gap:6px;">
                                            <span style="width:24px;height:24px;background:var(--primary-light);color:var(--primary);border-radius:50%;display:inline-flex;align-items:center;justify-content:center;font-size:11px;font-weight:700;">
                                                <%= iu.getInstalledBy() != null && iu.getInstalledBy().length() > 0 ? String.valueOf(iu.getInstalledBy().charAt(0)).toUpperCase() : "?" %>
                                            </span>
                                            <%= iu.getInstalledBy() != null ? iu.getInstalledBy() : "—" %>
                                        </span>
                                    </td>
                                    <td><span class="badge <%= "Success".equals(iu.getInstallationStatus()) ? "badge-success" : "badge-danger" %>"><%= iu.getInstallationStatus() %></span></td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                    <% } %>
                </div>
            </div>

        </div>
        <%@ include file="footer.jsp" %>
    </div>
</div>
<script src="<%= request.getContextPath() %>/js/main.js"></script>
</body>
</html>