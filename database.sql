-- Live Project Tracking & Management System
-- Database Schema
-- Version: 1.3

-- Create Database
CREATE DATABASE IF NOT EXISTS project_tracker;
USE project_tracker;

-- ============================================
-- USERS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    role ENUM('admin', 'manager', 'team_lead', 'member') DEFAULT 'member',
    avatar VARCHAR(255) DEFAULT NULL,
    status ENUM('active', 'inactive') DEFAULT 'active',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ============================================
-- GEOPOLITICAL ZONES TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS geopolitical_zones (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- STATES TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS states (
    id INT PRIMARY KEY AUTO_INCREMENT,
    zone_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    capital VARCHAR(100),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (zone_id) REFERENCES geopolitical_zones(id) ON DELETE CASCADE
);

-- ============================================
-- LOCAL GOVERNMENTS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS local_governments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    state_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (state_id) REFERENCES states(id) ON DELETE CASCADE
);

-- ============================================
-- WARDS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS wards (
    id INT PRIMARY KEY AUTO_INCREMENT,
    lga_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (lga_id) REFERENCES local_governments(id) ON DELETE CASCADE
);

-- ============================================
-- PROJECT CATEGORIES TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS project_categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255),
    icon VARCHAR(50),
    color VARCHAR(20),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- PROJECTS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS projects (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INT NOT NULL,
    category_id INT,
    start_date DATE,
    end_date DATE,
    status ENUM('planning', 'active', 'on_hold', 'completed', 'cancelled') DEFAULT 'planning',
    
    -- Geographic Fields
    zone_id INT,
    state_id INT,
    lga_id INT,
    ward_id INT,
    location_address VARCHAR(255),
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    
    -- Status Indicators
    progress INT DEFAULT 0,
    map_marker_color VARCHAR(20) DEFAULT '#3388ff',
    
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (owner_id) REFERENCES users(id),
    FOREIGN KEY (category_id) REFERENCES project_categories(id),
    FOREIGN KEY (zone_id) REFERENCES geopolitical_zones(id),
    FOREIGN KEY (state_id) REFERENCES states(id),
    FOREIGN KEY (lga_id) REFERENCES local_governments(id),
    FOREIGN KEY (ward_id) REFERENCES wards(id)
);

-- ============================================
-- PROJECT BUDGETS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS project_budgets (
    id INT PRIMARY KEY AUTO_INCREMENT,
    project_id INT NOT NULL UNIQUE,
    total_budget DECIMAL(15,2) DEFAULT 0.00,
    labor_budget DECIMAL(15,2) DEFAULT 0.00,
    material_budget DECIMAL(15,2) DEFAULT 0.00,
    other_budget DECIMAL(15,2) DEFAULT 0.00,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE
);

-- ============================================
-- PROJECT MEMBERS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS project_members (
    id INT PRIMARY KEY AUTO_INCREMENT,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    joined_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_member (project_id, user_id)
);

-- ============================================
-- TASKS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS tasks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    project_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority ENUM('low', 'medium', 'high', 'urgent') DEFAULT 'medium',
    status ENUM('todo', 'in_progress', 'review', 'completed') DEFAULT 'todo',
    assigned_to INT,
    created_by INT NOT NULL,
    start_date DATE,
    due_date DATE,
    completed_at DATETIME DEFAULT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE,
    FOREIGN KEY (created_by) REFERENCES users(id),
    FOREIGN KEY (assigned_to) REFERENCES users(id) ON DELETE SET NULL
);

-- ============================================
-- TIME LOGS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS time_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    task_id INT NOT NULL,
    user_id INT NOT NULL,
    hours DECIMAL(5,2) NOT NULL,
    description TEXT,
    logged_date DATE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES tasks(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- ============================================
-- ACTIVE TIMERS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS active_timers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    task_id INT NOT NULL,
    user_id INT NOT NULL,
    start_time DATETIME NOT NULL,
    description VARCHAR(255),
    FOREIGN KEY (task_id) REFERENCES tasks(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id),
    UNIQUE KEY unique_timer (task_id, user_id)
);

-- ============================================
-- USER RATES TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS user_rates (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL UNIQUE,
    hourly_rate DECIMAL(10,2) DEFAULT 0.00,
    currency VARCHAR(10) DEFAULT 'NGN',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ============================================
-- NOTIFICATIONS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS notifications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    message TEXT,
    type ENUM('info', 'warning', 'success', 'danger') DEFAULT 'info',
    is_read ENUM('yes', 'no') DEFAULT 'no',
    link VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ============================================
-- COMMENTS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS comments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    task_id INT NOT NULL,
    user_id INT NOT NULL,
    comment TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES tasks(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- ============================================
-- PROJECT IMAGES TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS project_images (
    id INT PRIMARY KEY AUTO_INCREMENT,
    project_id INT NOT NULL,
    filename VARCHAR(255) NOT NULL,
    original_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    file_size INT NOT NULL,
    mime_type VARCHAR(100),
    caption VARCHAR(255),
    uploaded_by INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE,
    FOREIGN KEY (uploaded_by) REFERENCES users(id)
);

-- ============================================
-- SESSIONS TABLE (for persistent login)
-- ============================================
CREATE TABLE IF NOT EXISTS sessions (
    id VARCHAR(128) PRIMARY KEY,
    user_id INT NOT NULL,
    expires_at DATETIME NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ============================================
-- INSERT DEFAULT DATA
-- ============================================

-- Insert Geopolitical Zones
INSERT INTO geopolitical_zones (name, description) VALUES
('North-Central', 'Benue, Kogi, Kwara, Nasarawa, Niger, Plateau States + FCT'),
('North-East', 'Adamawa, Bauchi, Borno, Gombe, Taraba, Yobe States'),
('North-West', 'Jigawa, Kaduna, Kano, Katsina, Kebbi, Sokoto, Zamfara States'),
('South-East', 'Abia, Anambra, Ebonyi, Enugu, Imo States'),
('South-South', 'Akwa Ibom, Bayelsa, Cross River, Delta, Edo, Rivers States'),
('South-West', 'Ekiti, Lagos, Ogun, Ondo, Osun, Oyo States');

-- Insert Project Categories
INSERT INTO project_categories (name, description, icon, color) VALUES
('Infrastructure', 'Roads, bridges, buildings construction', 'bi-building', '#17a2b8'),
('Education', 'Schools, training centers, educational programs', 'bi-book', '#28a745'),
('Health', 'Hospitals, clinics, health programs', 'bi-heart-pulse', '#dc3545'),
('Water', 'Water supply, boreholes, sanitation', 'bi-droplet', '#007bff');

-- Insert Sample States (Sample data - Nigeria has 36 states + FCT)
-- North-Central
INSERT INTO states (zone_id, name, capital) VALUES
(1, 'Abuja (FCT)', 'Abuja'),
(1, 'Benue', 'Makurdi'),
(1, 'Kogi', 'Okene'),
(1, 'Kwara', 'Ilorin'),
(1, 'Nasarawa', 'Lafia'),
(1, 'Niger', 'Minna'),
(1, 'Plateau', 'Jos');

-- North-East
INSERT INTO states (zone_id, name, capital) VALUES
(2, 'Adamawa', 'Yola'),
(2, 'Bauchi', 'Bauchi'),
(2, 'Borno', 'Maiduguri'),
(2, 'Gombe', 'Gombe'),
(2, 'Taraba', 'Jalingo'),
(2, 'Yobe', 'Damaturu');

-- North-West
INSERT INTO states (zone_id, name, capital) VALUES
(3, 'Jigawa', 'Dutse'),
(3, 'Kaduna', 'Kaduna'),
(3, 'Kano', 'Kano'),
(3, 'Katsina', 'Katsina'),
(3, 'Kebbi', 'Birnin Kebbi'),
(3, 'Sokoto', 'Sokoto'),
(3, 'Zamfara', 'Gusau');

-- South-East
INSERT INTO states (zone_id, name, capital) VALUES
(4, 'Abia', 'Umuahia'),
(4, 'Anambra', 'Awka'),
(4, 'Ebonyi', 'Abakaliki'),
(4, 'Enugu', 'Enugu'),
(4, 'Imo', 'Owerri');

-- South-South
INSERT INTO states (zone_id, name, capital) VALUES
(5, 'Akwa Ibom', 'Uyo'),
(5, 'Bayelsa', 'Yenagoa'),
(5, 'Cross River', 'Calabar'),
(5, 'Delta', 'Asaba'),
(5, 'Edo', 'Benin'),
(5, 'Rivers', 'Port Harcourt');

-- South-West
INSERT INTO states (zone_id, name, capital) VALUES
(6, 'Ekiti', 'Ado Ekiti'),
(6, 'Lagos', 'Ikeja'),
(6, 'Ogun', 'Abeokuta'),
(6, 'Ondo', 'Akure'),
(6, 'Osun', 'Oshogbo'),
(6, 'Oyo', 'Ibadan');

-- Insert Sample Local Governments (Sample data for demo)
-- Abuja FCT
INSERT INTO local_governments (state_id, name) VALUES
(1, 'Abaji'),
(1, 'Abuja Municipal'),
(1, 'Bwari'),
(1, 'Gwagwalada'),
(1, 'Kuje'),
(1, 'Kwali');

-- Lagos State
INSERT INTO local_governments (state_id, name) VALUES
(16, 'Agege'),
(16, 'Ajeromi-Ifelodun'),
(16, 'Alimosho'),
(16, 'Amuwo-Odofin'),
(16, 'Apapa'),
(16, 'Badagry'),
(16, 'Epe'),
(16, 'Eti-Osa'),
(16, 'Ibeju-Lekki'),
(16, 'Ifako-Ijaye'),
(16, 'Ikeja'),
(16, 'Ikorodu'),
(16, 'Kosofe'),
(16, 'Lagos Island'),
(16, 'Lagos Mainland'),
(16, 'Mushin'),
(16, 'Ojo'),
(16, 'Oshodi-Isolo'),
(16, 'Shomolu'),
(16, 'Surulere');

-- Add more LGAs for other states
INSERT INTO local_governments (state_id, name) VALUES
-- Benue
(2, 'Ado'),
(2, 'Agatu'),
(2, 'Apa'),
(2, 'Buruku'),
(2, 'Gboko'),
-- Kano
(9, 'Ajingi'),
(9, 'Albasu'),
(9, 'Bagwai'),
(9, 'Bebeji'),
(9, 'Bichi'),
-- Rivers
(21, 'Port Harcourt'),
(21, 'Obio-Akpor'),
(21, 'Okrika'),
(21, 'Ogu-Bolo'),
(21, 'Eleme');

-- Insert Sample Wards
INSERT INTO wards (lga_id, name) VALUES
-- Abuja Municipal Wards
(1, 'Gwagwa'),
(1, 'Kabi'),
(1, 'Kaso'),
(1, 'Piwoyi'),
(1, 'Zub'),
-- Lagos Island Wards
(14, 'Central'),
(14, 'East'),
(14, 'West'),
(14, 'North'),
(14, 'South');

-- Insert Default Admin User (Password: admin123)
INSERT INTO users (username, email, password, full_name, role, status) VALUES
('admin', 'admin@projecttracker.com', '$2y$10$N8BkOE//FxCZympu1z5VtuCd8XKG.kdlFvMEGObzrhYEP213fe3Xe', 'System Administrator', 'admin', 'active');

-- Insert Sample Users
INSERT INTO users (username, email, password, full_name, role, status) VALUES
('manager1', 'manager@projecttracker.com', '$2y$10$N8BkOE//FxCZympu1z5VtuCd8XKG.kdlFvMEGObzrhYEP213fe3Xe', 'John Manager', 'manager', 'active'),
('teamlead1', 'teamlead@projecttracker.com', '$2y$10$N8BkOE//FxCZympu1z5VtuCd8XKG.kdlFvMEGObzrhYEP213fe3Xe', 'Sarah Team Lead', 'team_lead', 'active'),
('member1', 'member@projecttracker.com', '$2y$10$N8BkOE//FxCZympu1z5VtuCd8XKG.kdlFvMEGObzrhYEP213fe3Xe', 'Mike Member', 'member', 'active');

-- Insert User Rates
INSERT INTO user_rates (user_id, hourly_rate) VALUES
(1, 5000.00),  -- Admin
(2, 3500.00),  -- Manager
(3, 2500.00),  -- Team Lead
(4, 1500.00);  -- Member

-- End of Database Schema
