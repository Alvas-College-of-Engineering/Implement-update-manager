<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.updatemanager.model.Update, com.updatemanager.model.User, java.util.List" %>
<%
    List<Update> allUpdates   = (List<Update>) request.getAttribute("allUpdates");
    List<User>   allUsers     = (List<User>)   request.getAttribute("allUsers");
    int installedCount = request.getAttribute("installedCount") != null ? (Integer)request.getAttribute("installedCount") : 0;
    int availableCount = request.getAttribute("availableCount") != null ? (Integer)request.getAttribute("availableCount") : 0;
    int totalUpdates   = request.getAttribute("totalUpdates")   != null ? (Integer)request.getAttribute("totalUpdates")   : 0;
    String success     = (String) request.getAttribute("success");
    String error       = (String) request.getAttribute("error");
    Update editUpdate  = (Update) request.getAttribute("editUpdate");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Panel - Update Manager System</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<div class="app-wrapper">
    <%@ include file="navbar.jsp" %>
    <div class="main-content">
        <div class="topbar">
            <div class="topbar-title"><h1>🛡️ Admin Panel</h1><p>Manage updates, versions, and system settings</p></div>
            <div class="topbar-actions">
                <button class="btn btn-primary btn-sm" onclick="document.getElementById('addModal').style.display='flex'">➕ Add New Update</button>
            </div>
        </div>
        <div class="page-content">

            <% if (success != null) { %><div class="alert alert-success">✔ <%= success %></div><% } %>
            <% if (error   != null) { %><div class="alert alert-danger">⚠ <%= error %></div><% } %>

            <!-- Stats -->
            <div class="stats-grid" style="grid-template-columns:repeat(4,1fr);">
                <div class="stat-card"><div class="stat-icon blue">📦</div><div class="stat-info"><div class="stat-value"><%= totalUpdates %></div><div class="stat-label">Total Updates</div></div></div>
                <div class="stat-card"><div class="stat-icon green">✅</div><div class="stat-info"><div class="stat-value"><%= installedCount %></div><div class="stat-label">Installed</div></div></div>
                <div class="stat-card"><div class="stat-icon yellow">🔔</div><div class="stat-info"><div class="stat-value"><%= availableCount %></div><div class="stat-label">Available</div></div></div>
                <div class="stat-card"><div class="stat-icon cyan">👥</div><div class="stat-info"><div class="stat-value"><%= allUsers != null ? allUsers.size() : 0 %></div><div class="stat-label">Total Users</div></div></div>
            </div>

            <!-- Updates Table -->
            <div class="card">
                <div class="card-header">
                    <h3>📋 Manage Updates</h3>
                    <input type="text" id="adminSearch" class="form-control" style="width:220px;"
                           placeholder="🔍 Search..." onkeyup="filterTable('adminSearch','adminTable')">
                </div>
                <div class="card-body" style="padding:0;">
                    <div class="table-responsive">
                        <table class="table" id="adminTable">
                            <thead><tr><th>#</th><th>Version</th><th>Update Name</th><th>Type</th><th>Release Date</th><th>File Size</th><th>Status</th><th>Actions</th></tr></thead>
                            <tbody>
                                <% if (allUpdates != null) { int sno=1; for (Update u : allUpdates) {
                                   String dEsc = u.getDescription() != null ? u.getDescription().replace("'","\\'").replace("\n"," ") : ""; %>
                                <tr>
                                    <td><%= sno++ %></td>
                                    <td><span class="badge badge-primary">v<%= u.getVersion() %></span></td>
                                    <td><strong><%= u.getUpdateName() %></strong></td>
                                    <td><span class="badge <%= "Critical".equals(u.getUpdateType()) ? "badge-danger" : "Major".equals(u.getUpdateType()) ? "badge-warning" : "badge-info" %>"><%= u.getUpdateType() %></span></td>
                                    <td><%= u.getReleaseDate() %></td>
                                    <td><%= u.getFileSize() %></td>
                                    <td><span class="badge <%= "Installed".equals(u.getStatus()) ? "badge-success" : "badge-warning" %>"><%= u.getStatus() %></span></td>
                                    <td>
                                        <div style="display:flex;gap:6px;">
                                            <button class="btn btn-warning btn-sm"
                                                onclick="populateEditForm('<%= u.getUpdateId() %>','<%= u.getVersion() %>','<%= u.getUpdateName().replace("'","\\'") %>','<%= dEsc %>','<%= u.getReleaseDate() %>','<%= u.getFileSize() %>','<%= u.getUpdateType() %>','<%= u.getStatus() %>')">
                                                ✏️ Edit
                                            </button>
                                            <button class="btn btn-danger btn-sm"
                                                onclick="confirmDelete(<%= u.getUpdateId() %>,'<%= u.getUpdateName().replace("'","\\'") %>')">
                                                🗑️ Delete
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                                <% } } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Users Table -->
            <div class="card">
                <div class="card-header"><h3>👥 Registered Users</h3></div>
                <div class="card-body" style="padding:0;">
                    <div class="table-responsive">
                        <table class="table">
                            <thead><tr><th>#</th><th>Full Name</th><th>Username</th><th>Email</th><th>Role</th><th>Registered</th></tr></thead>
                            <tbody>
                                <% if (allUsers != null) { int usno=1; for (User u : allUsers) { %>
                                <tr>
                                    <td><%= usno++ %></td>
                                    <td>
                                        <span style="display:inline-flex;align-items:center;gap:8px;">
                                            <span style="width:30px;height:30px;background:var(--primary-light);color:var(--primary);border-radius:50%;display:inline-flex;align-items:center;justify-content:center;font-size:12px;font-weight:700;"><%= u.getFullname().charAt(0) %></span>
                                            <%= u.getFullname() %>
                                        </span>
                                    </td>
                                    <td><%= u.getUsername() %></td>
                                    <td><%= u.getEmail() %></td>
                                    <td><span class="badge <%= "admin".equals(u.getRole()) ? "badge-danger" : "badge-info" %>"><%= u.getRole().toUpperCase() %></span></td>
                                    <td><%= u.getCreatedAt() != null ? u.getCreatedAt().substring(0,10) : "—" %></td>
                                </tr>
                                <% } } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

        </div>
        <%@ include file="footer.jsp" %>
    </div>
</div>

<!-- ADD MODAL -->
<div class="modal-overlay" id="addModal">
    <div class="modal-box">
        <div class="modal-header">
            <h3>➕ Add New Update</h3>
            <button class="close-btn" onclick="document.getElementById('addModal').style.display='none'">✕</button>
        </div>
        <form action="<%= request.getContextPath() %>/admin" method="post" onsubmit="return validateUpdateForm()">
            <input type="hidden" name="action" value="add">
            <div class="form-group"><label>Version *</label><input type="text" id="version" name="version" class="form-control" placeholder="e.g. 3.1.0" required></div>
            <div class="form-group"><label>Update Name *</label><input type="text" id="updateName" name="updateName" class="form-control" placeholder="e.g. Security Patch" required></div>
            <div class="form-group"><label>Description</label><textarea name="description" class="form-control" placeholder="Describe what this update includes..."></textarea></div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:14px;">
                <div class="form-group"><label>Release Date</label><input type="date" name="releaseDate" class="form-control"></div>
                <div class="form-group"><label>File Size</label><input type="text" name="fileSize" class="form-control" placeholder="e.g. 12.5 MB"></div>
            </div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:14px;">
                <div class="form-group"><label>Update Type</label>
                    <select name="updateType" class="form-control"><option value="Major">Major</option><option value="Minor">Minor</option><option value="Patch">Patch</option><option value="Critical">Critical</option></select>
                </div>
                <div class="form-group"><label>Status</label>
                    <select name="status" class="form-control"><option value="Available">Available</option><option value="Installed">Installed</option></select>
                </div>
            </div>
            <div style="display:flex;gap:10px;justify-content:flex-end;margin-top:8px;">
                <button type="button" class="btn btn-secondary" onclick="document.getElementById('addModal').style.display='none'">Cancel</button>
                <button type="submit" class="btn btn-primary">➕ Add Update</button>
            </div>
        </form>
    </div>
</div>

<!-- EDIT MODAL -->
<div class="modal-overlay" id="editModal">
    <div class="modal-box">
        <div class="modal-header">
            <h3>✏️ Edit Update</h3>
            <button class="close-btn" onclick="closeEditModal()">✕</button>
        </div>
        <form action="<%= request.getContextPath() %>/admin" method="post">
            <input type="hidden" name="action" value="edit">
            <input type="hidden" id="editUpdateId" name="updateId">
            <div class="form-group"><label>Version *</label><input type="text" id="editVersion" name="version" class="form-control" required></div>
            <div class="form-group"><label>Update Name *</label><input type="text" id="editUpdateName" name="updateName" class="form-control" required></div>
            <div class="form-group"><label>Description</label><textarea id="editDescription" name="description" class="form-control"></textarea></div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:14px;">
                <div class="form-group"><label>Release Date</label><input type="date" id="editReleaseDate" name="releaseDate" class="form-control"></div>
                <div class="form-group"><label>File Size</label><input type="text" id="editFileSize" name="fileSize" class="form-control"></div>
            </div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:14px;">
                <div class="form-group"><label>Update Type</label>
                    <select id="editUpdateType" name="updateType" class="form-control"><option value="Major">Major</option><option value="Minor">Minor</option><option value="Patch">Patch</option><option value="Critical">Critical</option></select>
                </div>
                <div class="form-group"><label>Status</label>
                    <select id="editStatus" name="status" class="form-control"><option value="Available">Available</option><option value="Installed">Installed</option></select>
                </div>
            </div>
            <div style="display:flex;gap:10px;justify-content:flex-end;margin-top:8px;">
                <button type="button" class="btn btn-secondary" onclick="closeEditModal()">Cancel</button>
                <button type="submit" class="btn btn-warning">✏️ Save Changes</button>
            </div>
        </form>
    </div>
</div>

<script src="<%= request.getContextPath() %>/js/main.js"></script>
<% if (editUpdate != null) { %>
<script>
window.onload = function() {
    populateEditForm(
        '<%= editUpdate.getUpdateId() %>',
        '<%= editUpdate.getVersion() %>',
        '<%= editUpdate.getUpdateName().replace("'","\\'") %>',
        '<%= editUpdate.getDescription() != null ? editUpdate.getDescription().replace("'","\\'").replace("\n"," ") : "" %>',
        '<%= editUpdate.getReleaseDate() %>',
        '<%= editUpdate.getFileSize() %>',
        '<%= editUpdate.getUpdateType() %>',
        '<%= editUpdate.getStatus() %>'
    );
};
</script>
<% } %>
</body>
</html>
