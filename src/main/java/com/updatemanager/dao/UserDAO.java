package com.updatemanager.dao;

import com.updatemanager.model.User;
import com.updatemanager.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * UserDAO.java - Data Access Object for User operations.
 * Handles all CRUD operations for the 'users' table.
 */
public class UserDAO {

    /** Validates login credentials. Returns User if valid, null otherwise. */
    public User validateLogin(String username, String password) {
        String sql = "SELECT * FROM users WHERE username = ? AND password = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) {
            System.err.println("UserDAO.validateLogin: " + e.getMessage());
        } finally { DBConnection.closeConnection(conn); }
        return null;
    }

    /** Registers a new user. Returns true if successful. */
    public boolean registerUser(User user) {
        String sql = "INSERT INTO users (fullname, email, username, password, role) VALUES (?, ?, ?, ?, 'user')";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user.getFullname());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getUsername());
            ps.setString(4, user.getPassword());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("UserDAO.registerUser: " + e.getMessage());
            return false;
        } finally { DBConnection.closeConnection(conn); }
    }

    /** Checks if a username already exists. */
    public boolean usernameExists(String username) {
        String sql = "SELECT id FROM users WHERE username = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            return ps.executeQuery().next();
        } catch (SQLException e) {
            System.err.println("UserDAO.usernameExists: " + e.getMessage());
            return false;
        } finally { DBConnection.closeConnection(conn); }
    }

    /** Checks if an email already exists. */
    public boolean emailExists(String email) {
        String sql = "SELECT id FROM users WHERE email = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            return ps.executeQuery().next();
        } catch (SQLException e) {
            System.err.println("UserDAO.emailExists: " + e.getMessage());
            return false;
        } finally { DBConnection.closeConnection(conn); }
    }

    /** Returns all users. */
    public List<User> getAllUsers() {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users ORDER BY id";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            ResultSet rs = conn.prepareStatement(sql).executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            System.err.println("UserDAO.getAllUsers: " + e.getMessage());
        } finally { DBConnection.closeConnection(conn); }
        return list;
    }

    private User mapRow(ResultSet rs) throws SQLException {
        User u = new User();
        u.setId(rs.getInt("id"));
        u.setFullname(rs.getString("fullname"));
        u.setEmail(rs.getString("email"));
        u.setUsername(rs.getString("username"));
        u.setPassword(rs.getString("password"));
        u.setRole(rs.getString("role"));
        u.setCreatedAt(rs.getString("created_at"));
        return u;
    }
}
