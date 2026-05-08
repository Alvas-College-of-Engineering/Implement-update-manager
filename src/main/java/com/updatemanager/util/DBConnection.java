package com.updatemanager.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * DBConnection.java
 * Utility class for establishing MySQL database connection using JDBC.
 */
public class DBConnection {

    private static final String URL      = "jdbc:mysql://localhost:3306/update_manager_db?useSSL=false&serverTimezone=UTC";
    private static final String USER     = "root";
    private static final String PASSWORD = "";
    private static final String DRIVER   = "com.mysql.cj.jdbc.Driver";

    /**
     * Returns a new JDBC Connection to the MySQL database.
     */
    public static Connection getConnection() throws SQLException {
        try {
            Class.forName(DRIVER);
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found. Add mysql-connector-java.jar to WEB-INF/lib.", e);
        }
    }

    /**
     * Safely closes a Connection object.
     */
    public static void closeConnection(Connection conn) {
        if (conn != null) {
            try { conn.close(); }
            catch (SQLException e) { System.err.println("Error closing connection: " + e.getMessage()); }
        }
    }
}
