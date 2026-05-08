package com.updatemanager.controller;

import com.updatemanager.dao.InstallDAO;
import com.updatemanager.dao.UpdateDAO;
import com.updatemanager.model.InstalledUpdate;
import com.updatemanager.model.Update;
import com.updatemanager.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * InstallUpdateServlet.java - Handles installation of a downloaded update.
 * URL: /installUpdate
 */
public class InstallUpdateServlet extends HttpServlet {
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
        Update downloadedUpdate = (Update) session.getAttribute("downloadedUpdate");
        if (downloadedUpdate == null) {
            response.sendRedirect(request.getContextPath() + "/checkUpdates"); return;
        }
        request.setAttribute("update", downloadedUpdate);
        request.getRequestDispatcher("/install.jsp").forward(request, response);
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
            int    updateId  = Integer.parseInt(idParam);
            Update update    = updateDAO.getUpdateById(updateId);
            User   loggedUser= (User) session.getAttribute("loggedUser");

            if (update == null) {
                request.setAttribute("error", "Update not found.");
                request.getRequestDispatcher("/install.jsp").forward(request, response); return;
            }
            if (installDAO.isAlreadyInstalled(updateId)) {
                request.setAttribute("error", "This update is already installed.");
                request.setAttribute("update", update);
                request.getRequestDispatcher("/install.jsp").forward(request, response); return;
            }

            InstalledUpdate iu = new InstalledUpdate();
            iu.setUpdateId(updateId);
            iu.setVersion(update.getVersion());
            iu.setInstallationStatus("Success");
            iu.setInstalledBy(loggedUser.getUsername());

            boolean recorded = installDAO.recordInstallation(iu);
            boolean marked   = updateDAO.markAsInstalled(updateId);

            if (recorded && marked) {
                session.removeAttribute("downloadedUpdate");
                request.setAttribute("success", "Version " + update.getVersion() + " installed successfully!");
                request.setAttribute("update",  update);
                request.setAttribute("installComplete", true);
            } else {
                request.setAttribute("error", "Installation failed. Please try again.");
                request.setAttribute("update", update);
            }
            request.getRequestDispatcher("/install.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/checkUpdates");
        }
    }
}
