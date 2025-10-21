-- Database Schema Updates for Enhanced Attendance Portal

-- Add profile picture column to student table
ALTER TABLE student ADD COLUMN profile_picture VARCHAR(255) NULL;
ALTER TABLE student ADD COLUMN full_name VARCHAR(100) NOT NULL DEFAULT '';
ALTER TABLE student ADD COLUMN email VARCHAR(100) NULL;
ALTER TABLE student ADD COLUMN phone VARCHAR(20) NULL;
ALTER TABLE student ADD COLUMN department VARCHAR(50) NULL;
ALTER TABLE student ADD COLUMN year_of_study INT NULL;

-- Create student registration table for tracking registrations
CREATE TABLE student_registration (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_roll VARCHAR(50) NOT NULL,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('active', 'inactive') DEFAULT 'active',
    FOREIGN KEY (student_roll) REFERENCES student(roll) ON DELETE CASCADE,
    UNIQUE KEY unique_student_registration (student_roll)
);

-- Add attendance statistics table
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
