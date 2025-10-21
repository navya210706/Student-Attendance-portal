-- Complete Database Schema for Enhanced Attendance Portal
-- Run this script in your MySQL database (phpMyAdmin or MySQL command line)

-- Create database
CREATE DATABASE IF NOT EXISTS attendance_portal;
USE attendance_portal;

-- Drop existing tables if they exist (for clean setup)
DROP TABLE IF EXISTS attendance_record;
DROP TABLE IF EXISTS attendance_session;
DROP TABLE IF EXISTS student_registration;
DROP TABLE IF EXISTS attendance_statistics;
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS admin;

-- Admin table
CREATE TABLE admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Student table (enhanced with profile information)
CREATE TABLE student (
    id INT AUTO_INCREMENT PRIMARY KEY,
    roll VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NULL,
    phone VARCHAR(20) NULL,
    department VARCHAR(50) NULL,
    year_of_study INT NULL,
    password_hash VARCHAR(255) NOT NULL,
    profile_picture VARCHAR(255) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Student registration table for tracking active registrations
CREATE TABLE student_registration (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_roll VARCHAR(50) NOT NULL,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('active', 'inactive') DEFAULT 'active',
    FOREIGN KEY (student_roll) REFERENCES student(roll) ON DELETE CASCADE,
    UNIQUE KEY unique_student_registration (student_roll)
);

-- Attendance session table
CREATE TABLE attendance_session (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(50) NOT NULL,
    expires_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_code (code),
    INDEX idx_expires (expires_at)
);

-- Attendance record table
CREATE TABLE attendance_record (
    id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT NOT NULL,
    student_roll VARCHAR(50) NOT NULL,
    marked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (session_id) REFERENCES attendance_session(id) ON DELETE CASCADE,
    UNIQUE KEY unique_session_student (session_id, student_roll),
    INDEX idx_student_roll (student_roll),
    INDEX idx_marked_at (marked_at)
);

-- Attendance statistics table for monthly tracking
CREATE TABLE attendance_statistics (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_roll VARCHAR(50) NOT NULL,
    month_year VARCHAR(7) NOT NULL, -- Format: YYYY-MM
    total_classes INT DEFAULT 0,
    attended_classes INT DEFAULT 0,
    attendance_percentage DECIMAL(5,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (student_roll) REFERENCES student(roll) ON DELETE CASCADE,
    UNIQUE KEY unique_student_month (student_roll, month_year)
);

-- Create indexes for better performance
CREATE INDEX idx_attendance_stats_student ON attendance_statistics(student_roll);
CREATE INDEX idx_attendance_stats_month ON attendance_statistics(month_year);
CREATE INDEX idx_student_profile ON student(roll, full_name);

-- Insert default admin user (username: admin, password: admin123)
INSERT INTO admin (username, password_hash) VALUES 
('admin', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/8Kz8KzK');

-- Insert sample students for testing (password: student123)
INSERT INTO student (roll, full_name, email, phone, department, year_of_study, password_hash) VALUES 
('STU001', 'John Doe', 'john.doe@email.com', '1234567890', 'Computer Science', 2, '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/8Kz8KzK'),
('STU002', 'Jane Smith', 'jane.smith@email.com', '0987654321', 'Information Technology', 3, '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/8Kz8KzK'),
('STU003', 'Mike Johnson', 'mike.johnson@email.com', '1122334455', 'Electronics', 1, '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/8Kz8KzK');

-- Register sample students
INSERT INTO student_registration (student_roll, status) VALUES 
('STU001', 'active'),
('STU002', 'active'),
('STU003', 'active');

-- Show table structure
DESCRIBE admin;
DESCRIBE student;
DESCRIBE student_registration;
DESCRIBE attendance_session;
DESCRIBE attendance_record;
DESCRIBE attendance_statistics;

-- Show sample data
SELECT 'Admin Users:' as info;
SELECT * FROM admin;

SELECT 'Registered Students:' as info;
SELECT s.roll, s.full_name, s.department, s.year_of_study, sr.status 
FROM student s 
JOIN student_registration sr ON s.roll = sr.student_roll 
WHERE sr.status = 'active';
