-- ============================================================
-- UPDATE MANAGER SYSTEM - Complete SQL Script
-- Database: update_manager_db
-- Author: Radhika Maruti Raikar (4AL23CS115)
-- ============================================================

CREATE DATABASE IF NOT EXISTS update_manager_db;
USE update_manager_db;

DROP TABLE IF EXISTS installed_updates;
DROP TABLE IF EXISTS updates;
DROP TABLE IF EXISTS users;

-- ============================================================
-- TABLE: users
-- ============================================================
CREATE TABLE users (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    fullname   VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    username   VARCHAR(50)  NOT NULL UNIQUE,
    password   VARCHAR(100) NOT NULL,
    role       VARCHAR(20)  DEFAULT 'user',
    created_at TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE: updates
-- ============================================================
CREATE TABLE updates (
    update_id   INT PRIMARY KEY AUTO_INCREMENT,
    version     VARCHAR(20)  NOT NULL,
    update_name VARCHAR(100) NOT NULL,
    description TEXT,
    release_date DATE        NOT NULL,
    file_size   VARCHAR(20),
    update_type VARCHAR(50),
    status      VARCHAR(50)  DEFAULT 'Available',
    created_at  TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE: installed_updates
-- ============================================================
CREATE TABLE installed_updates (
    install_id          INT PRIMARY KEY AUTO_INCREMENT,
    update_id           INT         NOT NULL,
    version             VARCHAR(20) NOT NULL,
    install_date        TIMESTAMP   DEFAULT CURRENT_TIMESTAMP,
    installation_status VARCHAR(50) DEFAULT 'Success',
    installed_by        VARCHAR(50),
    FOREIGN KEY (update_id) REFERENCES updates(update_id) ON DELETE CASCADE
);

-- ============================================================
-- SAMPLE USERS  (password stored as plain text for demo)
-- ============================================================
INSERT INTO users (fullname, email, username, password, role) VALUES
('Admin User',       'admin@updatemanager.com', 'admin',   'admin123', 'admin'),
('Radhika Raikar',   'radhika@example.com',     'radhika', 'user123',  'user'),
('Arjun Sharma',     'arjun@example.com',       'arjun',   'user123',  'user'),
('Priya Nair',       'priya@example.com',       'priya',   'user123',  'user'),
('Kiran Patil',      'kiran@example.com',       'kiran',   'user123',  'user');

-- ============================================================
-- SAMPLE UPDATES
-- ============================================================
INSERT INTO updates (version, update_name, description, release_date, file_size, update_type, status) VALUES
('1.0.0', 'Initial Release',          'First stable release of Update Manager System with core features.',                   '2024-01-15', '12.5 MB', 'Major',    'Installed'),
('1.1.0', 'Security Patch',           'Critical security vulnerability fixes and performance improvements.',                  '2024-02-10', '5.2 MB',  'Critical', 'Installed'),
('1.2.0', 'UI Enhancement',           'Redesigned dashboard with modern UI components and better responsiveness.',            '2024-03-05', '8.7 MB',  'Minor',    'Installed'),
('1.3.0', 'Database Optimization',    'Optimized database queries for faster data retrieval and reduced load times.',         '2024-04-20', '6.1 MB',  'Minor',    'Installed'),
('1.4.0', 'Bug Fix Release',          'Fixed multiple reported bugs including login issues and session timeout problems.',    '2024-05-15', '4.3 MB',  'Patch',    'Installed'),
('2.0.0', 'Major Feature Update',     'Introduced Admin Panel, Update History module, and advanced CRUD operations.',        '2024-07-01', '22.8 MB', 'Major',    'Available'),
('2.1.0', 'Performance Boost',        'Significant performance improvements with caching and optimized servlet handling.',    '2024-08-12', '9.4 MB',  'Minor',    'Available'),
('2.2.0', 'Mobile Responsive Update', 'Full mobile responsiveness added with CSS media queries and touch support.',           '2024-09-18', '7.6 MB',  'Minor',    'Available'),
('2.3.0', 'Critical Security Update', 'Urgent patch for SQL injection vulnerability and XSS protection enhancements.',       '2024-10-25', '3.8 MB',  'Critical', 'Available'),
('3.0.0', 'Next Generation Release',  'Complete rewrite with microservices architecture, REST APIs, and cloud integration.', '2025-01-01', '45.2 MB', 'Major',    'Available');

-- ============================================================
-- SAMPLE INSTALLED UPDATES
-- ============================================================
INSERT INTO installed_updates (update_id, version, install_date, installation_status, installed_by) VALUES
(1, '1.0.0', '2024-01-16 10:30:00', 'Success', 'admin'),
(2, '1.1.0', '2024-02-11 14:15:00', 'Success', 'admin'),
(3, '1.2.0', '2024-03-06 09:45:00', 'Success', 'radhika'),
(4, '1.3.0', '2024-04-21 16:20:00', 'Success', 'admin'),
(5, '1.4.0', '2024-05-16 11:00:00', 'Success', 'arjun');

-- Verify
SELECT 'Users:'          AS info, COUNT(*) AS count FROM users
UNION ALL
SELECT 'Updates:',        COUNT(*) FROM updates
UNION ALL
SELECT 'Installed:',      COUNT(*) FROM installed_updates;
