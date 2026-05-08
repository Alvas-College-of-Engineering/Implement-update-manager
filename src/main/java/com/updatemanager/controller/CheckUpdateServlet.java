package com.updatemanager.controller;

import com.updatemanager.dao.UpdateDAO;
import com.updatemanager.model.Update;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * CheckUpdateServlet.java - Checks for available updates and compares versions.
 * URL: /checkUpdates
 */
public class CheckUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UpdateDAO updateDAO = new UpdateDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
        }

        Update       currentVersion  = updateDAO.getCurrentInstalledVersion();
        Update       latestAvailable = updateDAO.getLatestAvailableUpdate();
        List<Update> availableUpdates= updateDAO.getAvailableUpdates();

        String checkResult, checkClass;
        if (latestAvailable == null) {
            checkResult = "✔ Your system is up to date. No updates available.";
            checkClass  = "success";
        } else if ("Critical".equalsIgnoreCase(latestAvailable.getUpdateType())) {
            checkResult = "⚠ Critical Update Available! Version " + latestAvailable.getVersion() + " — Install immediately.";
            checkClass  = "danger";
        } else {
            checkResult = "↑ Update Available: Version " + latestAvailable.getVersion() + " is ready to download.";
            checkClass  = "warning";
        }

        request.setAttribute("currentVersion",   currentVersion);
        request.setAttribute("latestAvailable",  latestAvailable);
        request.setAttribute("availableUpdates", availableUpdates);
        request.setAttribute("checkResult",      checkResult);
        request.setAttribute("checkClass",       checkClass);

        request.getRequestDispatcher("/checkUpdates.jsp").forward(request, response);
    }
}
