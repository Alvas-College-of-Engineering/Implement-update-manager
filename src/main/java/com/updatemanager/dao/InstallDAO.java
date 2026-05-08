package com.updatemanager.dao;

import com.updatemanager.model.InstalledUpdate;
import com.updatemanager.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * InstallDAO.java - Data Access Object for InstalledUpdate operations.
 * Handles all operations for the 'installed_updates' table.
 */
public class InstallDAO {

    /** Records a new installation. */
    public boolean recordInstallation(InstalledUpdate iu) {
        String sql = "INSERT INTO installed_updates (update_id, version, installation_status, installed_by) VALUES (?,?,?,?)";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, iu.getUpdateId());
            ps.setString(2, iu.getVersion());
            ps.setString(3, iu.getInstallationStatus());
            ps.setString(4, iu.getInstalledBy());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("InstallDAO.recordInstallation: " + e.getMessage());
            return false;
        } finally { DBConnection.closeConnection(conn); }
    }

    /** Returns full installation history joined with update details. */
    public List<InstalledUpdate> getAllInstallationHistory() {
        List<InstalledUpdate> list = new ArrayList<>();
        String sql = "SELECT iu.*, u.update_name, u.update_type, u.file_size " +
                     "FROM installed_updates iu " +
                     "JOIN updates u ON iu.update_id = u.update_id " +
                     "ORDER BY iu.install_date DESC";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            ResultSet rs = conn.prepareStatement(sql).executeQuery();
            while (rs.next()) {
                InstalledUpdate iu = mapRow(rs);
                iu.setUpdateName(rs.getString("update_name"));
                iu.setUpdateType(rs.getString("update_type"));
                iu.setFileSize(rs.getString("file_size"));
                list.add(iu);
            }
        } catch (SQLException e) {
            System.err.println("InstallDAO.getAllInstallationHistory: " + e.getMessage());
        } finally { DBConnection.closeConnection(conn); }
        return list;
    }

    /** Count of successfully installed updates. */
    public int countInstalledUpdates() {
        String sql = "SELECT COUNT(*) FROM installed_updates WHERE installation_status = 'Success'";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            ResultSet rs = conn.prepareStatement(sql).executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("InstallDAO.countInstalledUpdates: " + e.getMessage());
        } finally { DBConnection.closeConnection(conn); }
        return 0;
    }

    /** Checks if a specific update is already installed. */
    public boolean isAlreadyInstalled(int updateId) {
        String sql = "SELECT install_id FROM installed_updates WHERE update_id = ? AND installation_status = 'Success'";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, updateId);
            return ps.executeQuery().next();
        } catch (SQLException e) {
            System.err.println("InstallDAO.isAlreadyInstalled: " + e.getMessage());
            return false;
        } finally { DBConnection.closeConnection(conn); }
    }

    private InstalledUpdate mapRow(ResultSet rs) throws SQLException {
        InstalledUpdate iu = new InstalledUpdate();
        iu.setInstallId(rs.getInt("install_id"));
        iu.setUpdateId(rs.getInt("update_id"));
        iu.setVersion(rs.getString("version"));
        iu.setInstallDate(rs.getString("install_date"));
        iu.setInstallationStatus(rs.getString("installation_status"));
        iu.setInstalledBy(rs.getString("installed_by"));
        return iu;
    }
}
