package com.updatemanager.controller;

import com.updatemanager.dao.InstallDAO;
import com.updatemanager.dao.UpdateDAO;
import com.updatemanager.model.Update;
import com.updatemanager.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
/**
 * DashboardServlet.java - Loads dashboard statistics for the logged-in user.
 * URL: /dashboard
 */
public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UpdateDAO  updateDAO  = new UpdateDAO();
    private InstallDAO installDAO = new InstallDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
        }

        User   loggedUser      = (User)   session.getAttribute("loggedUser");
        Update currentVersion  = updateDAO.getCurrentInstalledVersion();
        Update latestAvailable = updateDAO.getLatestAvailableUpdate();
        int    installedCount  = installDAO.countInstalledUpdates();
        int    availableCount  = updateDAO.countAvailableUpdates();
        int    criticalCount   = updateDAO.countCriticalUpdates();

        String updateStatus, statusClass;
        if (criticalCount > 0) {
            updateStatus = "Critical Update Available!";
            statusClass  = "danger";
        } else if (availableCount > 0) {
            updateStatus = "Updates Available (" + availableCount + ")";
            statusClass  = "warning";
        } else {
            updateStatus = "System is Up to Date";
            statusClass  = "success";
        }

        request.setAttribute("loggedUser",      loggedUser);
        request.setAttribute("currentVersion",  currentVersion);
        request.setAttribute("latestAvailable", latestAvailable);
        request.setAttribute("installedCount",  installedCount);
        request.setAttribute("availableCount",  availableCount);
        request.setAttribute("criticalCount",   criticalCount);
        request.setAttribute("updateStatus",    updateStatus);
        request.setAttribute("statusClass",     statusClass);

        request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
    }
}
