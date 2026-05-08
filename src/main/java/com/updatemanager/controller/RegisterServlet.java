package com.updatemanager.controller;

import com.updatemanager.dao.UserDAO;
import com.updatemanager.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * RegisterServlet.java - Handles new user registration.
 * URL: /register
 */
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String fullname = request.getParameter("fullname");
        String email    = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirm  = request.getParameter("confirmPassword");

        if (fullname == null || fullname.trim().isEmpty() ||
            email    == null || email.trim().isEmpty()    ||
            username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            forwardBack(request, response, fullname, email, username); return;
        }
        if (!password.equals(confirm)) {
            request.setAttribute("error", "Passwords do not match.");
            forwardBack(request, response, fullname, email, username); return;
        }
        if (password.length() < 6) {
            request.setAttribute("error", "Password must be at least 6 characters.");
            forwardBack(request, response, fullname, email, username); return;
        }
        if (userDAO.usernameExists(username.trim())) {
            request.setAttribute("error", "Username '" + username + "' is already taken.");
            forwardBack(request, response, fullname, email, username); return;
        }
        if (userDAO.emailExists(email.trim())) {
            request.setAttribute("error", "Email '" + email + "' is already registered.");
            forwardBack(request, response, fullname, email, username); return;
        }

        User user = new User();
        user.setFullname(fullname.trim());
        user.setEmail(email.trim());
        user.setUsername(username.trim());
        user.setPassword(password.trim());

        if (userDAO.registerUser(user)) {
            request.setAttribute("success", "Registration successful! You can now login.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Registration failed. Please try again.");
            forwardBack(request, response, fullname, email, username);
        }
    }

    private void forwardBack(HttpServletRequest req, HttpServletResponse res,
                             String fullname, String email, String username)
            throws ServletException, IOException {
        req.setAttribute("fullname", fullname);
        req.setAttribute("email",    email);
        req.setAttribute("username", username);
        req.getRequestDispatcher("/register.jsp").forward(req, res);
    }
}
