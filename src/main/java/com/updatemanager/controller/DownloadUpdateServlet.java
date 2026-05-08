package com.updatemanager.controller;

import com.updatemanager.dao.UpdateDAO;
import com.updatemanager.model.Update;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
/**
 * DownloadUpdateServlet.java - Simulates downloading a selected update.
 * URL: /downloadUpdate
 */
public class DownloadUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UpdateDAO updateDAO = new UpdateDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
        }

        Update update = null;
        String idParam = request.getParameter("updateId");
        if (idParam != null && !idParam.isEmpty()) {
            try { update = updateDAO.getUpdateById(Integer.parseInt(idParam)); }
            catch (NumberFormatException e) { request.setAttribute("error", "Invalid update ID."); }
        }
        if (update == null) update = updateDAO.getLatestAvailableUpdate();

        request.setAttribute("update", update);
        request.getRequestDispatcher("/download.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
        }

        String idParam = request.getParameter("updateId");
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/checkUpdates"); return;
        }

        try {
            Update update = updateDAO.getUpdateById(Integer.parseInt(idParam));
            if (update != null) {
                session.setAttribute("downloadedUpdate", update);
                request.setAttribute("update", update);
                request.setAttribute("downloadComplete", true);
                request.getRequestDispatcher("/download.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/checkUpdates");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/checkUpdates");
        }
    }
}
