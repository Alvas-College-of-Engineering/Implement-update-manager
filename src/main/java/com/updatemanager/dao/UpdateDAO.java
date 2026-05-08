package com.updatemanager.dao;

import com.updatemanager.model.Update;
import com.updatemanager.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * UpdateDAO.java - Data Access Object for Update operations.
 * Handles all CRUD operations for the 'updates' table.
 */
public class UpdateDAO {

    /** Returns all updates ordered by newest first. */
    public List<Update> getAllUpdates() {
        List<Update> list = new ArrayList<>();
        String sql = "SELECT * FROM updates ORDER BY update_id DESC";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            ResultSet rs = conn.prepareStatement(sql).executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            System.err.println("UpdateDAO.getAllUpdates: " + e.getMessage());
        } finally { DBConnection.closeConnection(conn); }
        return list;
    }

    /** Returns only updates with status = 'Available'. */
    public List<Update> getAvailableUpdates() {
        List<Update> list = new ArrayList<>();
        String sql = "SELECT * FROM updates WHERE status = 'Available' ORDER BY update_id DESC";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            ResultSet rs = conn.prepareStatement(sql).executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            System.err.println("UpdateDAO.getAvailableUpdates: " + e.getMessage());
        } finally { DBConnection.closeConnection(conn); }
        return list;
    }

    /** Returns a single update by ID. */
    public Update getUpdateById(int updateId) {
        String sql = "SELECT * FROM updates WHERE update_id = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, updateId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) {
            System.err.println("UpdateDAO.getUpdateById: " + e.getMessage());
        } finally { DBConnection.closeConnection(conn); }
        return null;
    }

    /** Returns the latest available update (highest update_id with status Available). */
    public Update getLatestAvailableUpdate() {
        String sql = "SELECT * FROM updates WHERE status = 'Available' ORDER BY update_id DESC LIMIT 1";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            ResultSet rs = conn.prepareStatement(sql).executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) {
            System.err.println("UpdateDAO.getLatestAvailableUpdate: " + e.getMessage());
        } finally { DBConnection.closeConnection(conn); }
        return null;
    }

    /** Returns the latest installed version. */
    public Update getCurrentInstalledVersion() {
        String sql = "SELECT * FROM updates WHERE status = 'Installed' ORDER BY update_id DESC LIMIT 1";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            ResultSet rs = conn.prepareStatement(sql).executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) {
            System.err.println("UpdateDAO.getCurrentInstalledVersion: " + e.getMessage());
        } finally { DBConnection.closeConnection(conn); }
        return null;
    }

    /** Inserts a new update record. */
    public boolean addUpdate(Update u) {
        String sql = "INSERT INTO updates (version, update_name, description, release_date, file_size, update_type, status) VALUES (?,?,?,?,?,?,?)";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, u.getVersion());
            ps.setString(2, u.getUpdateName());
            ps.setString(3, u.getDescription());
            ps.setString(4, u.getReleaseDate());
            ps.setString(5, u.getFileSize());
            ps.setString(6, u.getUpdateType());
            ps.setString(7, u.getStatus());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("UpdateDAO.addUpdate: " + e.getMessage());
            return false;
        } finally { DBConnection.closeConnection(conn); }
    }

    /** Updates an existing update record. */
    public boolean editUpdate(Update u) {
        String sql = "UPDATE updates SET version=?, update_name=?, description=?, release_date=?, file_size=?, update_type=?, status=? WHERE update_id=?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, u.getVersion());
            ps.setString(2, u.getUpdateName());
            ps.setString(3, u.getDescription());
            ps.setString(4, u.getReleaseDate());
            ps.setString(5, u.getFileSize());
            ps.setString(6, u.getUpdateType());
            ps.setString(7, u.getStatus());
            ps.setInt(8, u.getUpdateId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("UpdateDAO.editUpdate: " + e.getMessage());
            return false;
        } finally { DBConnection.closeConnection(conn); }
    }

    /** Deletes an update by ID. */
    public boolean deleteUpdate(int updateId) {
        String sql = "DELETE FROM updates WHERE update_id = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, updateId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("UpdateDAO.deleteUpdate: " + e.getMessage());
            return false;
        } finally { DBConnection.closeConnection(conn); }
    }

    /** Marks an update as Installed. */
    public boolean markAsInstalled(int updateId) {
        String sql = "UPDATE updates SET status = 'Installed' WHERE update_id = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, updateId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("UpdateDAO.markAsInstalled: " + e.getMessage());
            return false;
        } finally { DBConnection.closeConnection(conn); }
    }

    /** Count of available updates. */
    public int countAvailableUpdates() {
        String sql = "SELECT COUNT(*) FROM updates WHERE status = 'Available'";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            ResultSet rs = conn.prepareStatement(sql).executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("UpdateDAO.countAvailableUpdates: " + e.getMessage());
        } finally { DBConnection.closeConnection(conn); }
        return 0;
    }

    /** Count of critical available updates. */
    public int countCriticalUpdates() {
        String sql = "SELECT COUNT(*) FROM updates WHERE status = 'Available' AND update_type = 'Critical'";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            ResultSet rs = conn.prepareStatement(sql).executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("UpdateDAO.countCriticalUpdates: " + e.getMessage());
        } finally { DBConnection.closeConnection(conn); }
        return 0;
    }

    private Update mapRow(ResultSet rs) throws SQLException {
        Update u = new Update();
        u.setUpdateId(rs.getInt("update_id"));
        u.setVersion(rs.getString("version"));
        u.setUpdateName(rs.getString("update_name"));
        u.setDescription(rs.getString("description"));
        u.setReleaseDate(rs.getString("release_date"));
        u.setFileSize(rs.getString("file_size"));
        u.setUpdateType(rs.getString("update_type"));
        u.setStatus(rs.getString("status"));
        u.setCreatedAt(rs.getString("created_at"));
        return u;
    }
}
