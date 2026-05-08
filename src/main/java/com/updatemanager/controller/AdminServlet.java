package com.updatemanager.controller;

import com.updatemanager.dao.InstallDAO;
import com.updatemanager.dao.UpdateDAO;
import com.updatemanager.dao.UserDAO;
import com.updatemanager.model.Update;
import com.updatemanager.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

/**
 * AdminServlet.java - Handles all Admin Panel operations (full CRUD for updates).
 * URL: /admin
 */
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UpdateDAO  updateDAO  = new UpdateDAO();
    private InstallDAO installDAO = new InstallDAO();
    private UserDAO    userDAO    = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdmin(request, response)) return;

        String action  = request.getParameter("action");
        String idParam = request.getParameter("id");

        if ("delete".equals(action) && idParam != null) {
            try {
                boolean deleted = updateDAO.deleteUpdate(Integer.parseInt(idParam));
                request.setAttribute(deleted ? "success" : "error",
                                     deleted ? "Update deleted successfully."
                                             : "Failed to delete update.");
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Invalid update ID.");
            }
        } else if ("edit".equals(action) && idParam != null) {
            try {
                request.setAttribute("editUpdate", updateDAO.getUpdateById(Integer.parseInt(idParam)));
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Invalid update ID.");
            }
        }

        loadAdminData(request);
        request.getRequestDispatcher("/admin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdmin(request, response)) return;

        String action = request.getParameter("action");
        if ("add".equals(action)) {
            handleAdd(request, response);
        } else if ("edit".equals(action)) {
            handleEdit(request, response);
        } else {
            loadAdminData(request);
            request.getRequestDispatcher("/admin.jsp").forward(request, response);
        }
    }

    private void handleAdd(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String version    = request.getParameter("version");
        String updateName = request.getParameter("updateName");

        if (version == null || version.trim().isEmpty() ||
            updateName == null || updateName.trim().isEmpty()) {
            request.setAttribute("error", "Version and Update Name are required.");
            loadAdminData(request);
            request.getRequestDispatcher("/admin.jsp").forward(request, response);
            return;
        }

        Update u = buildUpdate(request);
        boolean added = updateDAO.addUpdate(u);
        request.setAttribute(added ? "success" : "error",
                             added ? "Update '" + updateName + "' added successfully."
                                   : "Failed to add update. Please try again.");
        loadAdminData(request);
        request.getRequestDispatcher("/admin.jsp").forward(request, response);
    }

    private void handleEdit(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("updateId");
        if (idParam == null) {
            request.setAttribute("error", "Invalid update data.");
            loadAdminData(request);
            request.getRequestDispatcher("/admin.jsp").forward(request, response);
            return;
        }
        try {
            Update u = buildUpdate(request);
            u.setUpdateId(Integer.parseInt(idParam));
            boolean updated = updateDAO.editUpdate(u);
            request.setAttribute(updated ? "success" : "error",
                                 updated ? "Update modified successfully."
                                         : "Failed to update record.");
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid update ID.");
        }
        loadAdminData(request);
        request.getRequestDispatcher("/admin.jsp").forward(request, response);
    }

    /** Builds an Update object from request parameters. */
    private Update buildUpdate(HttpServletRequest request) {
        Update u = new Update();
        u.setVersion(    nvl(request.getParameter("version")));
        u.setUpdateName( nvl(request.getParameter("updateName")));
        u.setDescription(nvl(request.getParameter("description")));
        u.setReleaseDate(nvl(request.getParameter("releaseDate")));
        u.setFileSize(   nvl(request.getParameter("fileSize")));
        u.setUpdateType( nvl(request.getParameter("updateType"), "Minor"));
        u.setStatus(     nvl(request.getParameter("status"),     "Available"));
        return u;
    }

    /** Loads all data needed for the admin panel. */
    private void loadAdminData(HttpServletRequest request) {
        List<Update> allUpdates = updateDAO.getAllUpdates();
        request.setAttribute("allUpdates",     allUpdates);
        request.setAttribute("allUsers",       userDAO.getAllUsers());
        request.setAttribute("installedCount", installDAO.countInstalledUpdates());
        request.setAttribute("availableCount", updateDAO.countAvailableUpdates());
        request.setAttribute("totalUpdates",   allUpdates.size());
    }

    /** Returns true if session user is admin, otherwise redirects. */
    private boolean isAdmin(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return false;
        }
        User u = (User) session.getAttribute("loggedUser");
        if (!"admin".equals(u.getRole())) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return false;
        }
        return true;
    }

    private String nvl(String s)             { return s != null ? s.trim() : ""; }
    private String nvl(String s, String def) { return (s != null && !s.trim().isEmpty()) ? s.trim() : def; }
}
