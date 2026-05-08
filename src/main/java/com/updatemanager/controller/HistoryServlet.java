package com.updatemanager.controller;

import com.updatemanager.dao.InstallDAO;
import com.updatemanager.model.InstalledUpdate;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * HistoryServlet.java - Displays the update installation history.
 * URL: /history
 */
public class HistoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private InstallDAO installDAO = new InstallDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
        }

        List<InstalledUpdate> historyList  = installDAO.getAllInstallationHistory();
        int                   totalInstalled = installDAO.countInstalledUpdates();

        request.setAttribute("historyList",    historyList);
        request.setAttribute("totalInstalled", totalInstalled);
        request.getRequestDispatcher("/history.jsp").forward(request, response);
    }
}
