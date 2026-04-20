-- CITCS HUB Database Schema for MySQL
-- Run this in phpMyAdmin or MySQL command line

-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS citcs;
USE citcs;

-- Gallery Table
CREATE TABLE IF NOT EXISTS gallery (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    image_path VARCHAR(255) NOT NULL,
    event_date DATE,
    category VARCHAR(100),
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample data for testing
INSERT INTO gallery (title, description, image_path, event_date, category, created_by) VALUES
('Excellence Award Ceremony', 'CITCS students receiving the regional IT competition trophy.', 'achievement-1.jpg', NULL, NULL, NULL),
('HackGov 2026', 'Teams competing in the national hackathon event.', 'achievement-2.jpg', NULL, NULL, NULL),
('Research Symposium', 'Faculty presenting innovative research findings.', 'achievement-3.jpg', NULL, NULL, NULL),
('Campus Life', 'A vibrant day at the CITCS building.', 'hero-bg.jpg', NULL, NULL, NULL),
('Graduation Day', 'Celebrating academic milestones together.', 'achievement-1.jpg', NULL, NULL, NULL),
('Tech Summit', 'Industry leaders sharing insights with students.', 'achievement-2.jpg', NULL, NULL, NULL);

-- Achievements Table (for homepage carousel)
CREATE TABLE IF NOT EXISTS achievements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    image VARCHAR(255) NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample achievements data
INSERT INTO achievements (image, title, description) VALUES
('achievement-1.jpg', 'CITCS Excellence Award 2026', 'Students celebrate winning the regional IT competition championship.'),
('achievement-2.jpg', 'HackGov 2026 Champions', 'CITCS teams dominated the national hackathon with innovative solutions.'),
('achievement-3.jpg', 'Research Symposium Success', 'Faculty and students presented groundbreaking thesis work at the annual symposium.');

-- Users Table (for future admin panel)
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('super_admin','admin','editor','faculty','student') DEFAULT 'student',
    program ENUM('BSIT','BSOA') NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Announcements Table
CREATE TABLE IF NOT EXISTS announcements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    summary TEXT,
    content LONGTEXT NOT NULL,
    image_path VARCHAR(255),
    status ENUM('draft','published','archived') DEFAULT 'draft',
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL
);

-- Research & Thesis Table
CREATE TABLE IF NOT EXISTS research (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    abstract LONGTEXT NOT NULL,
    methodology LONGTEXT,
    program ENUM('BSIT','BSOA') NOT NULL,
    role ENUM('faculty','student') NOT NULL,
    research_type ENUM('capstone','thesis') NOT NULL,
    year YEAR NOT NULL,
    approval_status ENUM('pending','approved','rejected') DEFAULT 'pending',
    adviser_panel VARCHAR(255),
    students TEXT,
    file_path VARCHAR(255),
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL
);

-- Organizational Structure Tables
-- DEPRECATED: organization_sections and organization_members are no longer used
-- CREATE TABLE IF NOT EXISTS organization_sections (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     section_name VARCHAR(255) NOT NULL,
--     description TEXT,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
--     updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
-- );

-- CREATE TABLE IF NOT EXISTS organization_members (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     section_id INT,
--     position VARCHAR(255) NOT NULL,
--     user_id INT,
--     profile_image VARCHAR(255),
--     description TEXT,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
--     updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
--     FOREIGN KEY (section_id) REFERENCES organization_sections(id) ON DELETE CASCADE,
--     FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
-- );

-- New officers table
CREATE TABLE IF NOT EXISTS organization_officers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    position VARCHAR(255) NOT NULL,
    description TEXT,
    organization_assigned VARCHAR(100) NOT NULL,
    image_path VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Extension Activities Table
CREATE TABLE IF NOT EXISTS extensions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description LONGTEXT NOT NULL,
    image_path VARCHAR(255),
    event_date DATE,
    category VARCHAR(100),
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL
);

-- Activity Logs Table
CREATE TABLE IF NOT EXISTS activity_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    action VARCHAR(255) NOT NULL,
    module VARCHAR(255) NOT NULL,
    details TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Settings Table
CREATE TABLE IF NOT EXISTS settings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    `key` VARCHAR(255) NOT NULL UNIQUE,
    value TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create indexes for better performance
CREATE INDEX idx_gallery_created_at ON gallery(created_at);
CREATE INDEX idx_announcements_status ON announcements(status);
CREATE INDEX idx_research_program ON research(program);
CREATE INDEX idx_research_role ON research(role);
CREATE INDEX idx_research_year ON research(year);
CREATE INDEX idx_extensions_category ON extensions(category);

-- Organizations Table
CREATE TABLE IF NOT EXISTS organizations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    position VARCHAR(255) NOT NULL,
    profile_image VARCHAR(255),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
