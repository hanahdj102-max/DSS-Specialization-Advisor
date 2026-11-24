
CREATE DATABASE IF NOT EXISTS dss_speciality CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE dss_speciality;
CREATE TABLE admins (id INT AUTO_INCREMENT PRIMARY KEY, username VARCHAR(60) UNIQUE NOT NULL, password_hash VARCHAR(255) NOT NULL);
-- Default admin credentials: admin / admin123 (change after first login)
INSERT INTO admins(username,password_hash) VALUES('admin','$2y$10$92IXUNpkjO0rOQ9aVvJ4fE6r8yT4jK3n5q6v7w8x9y0zA1B2C3D4E');
CREATE TABLE students (
 id INT AUTO_INCREMENT PRIMARY KEY, student_number VARCHAR(40) UNIQUE NOT NULL,
 full_name VARCHAR(120) NOT NULL, email VARCHAR(150), status ENUM('pending','approved','rejected') DEFAULT 'pending',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE specialities (id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(120) NOT NULL UNIQUE,description TEXT);
CREATE TABLE criteria (id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(120) NOT NULL UNIQUE,criterion_type ENUM('max','min') NOT NULL,weight DECIMAL(5,2) NOT NULL);
CREATE TABLE evaluations (id INT AUTO_INCREMENT PRIMARY KEY,student_id INT NOT NULL,speciality_id INT NOT NULL,criterion_id INT NOT NULL,value DECIMAL(4,2) NOT NULL,
 UNIQUE(student_id,speciality_id,criterion_id),FOREIGN KEY(student_id) REFERENCES students(id) ON DELETE CASCADE,
 FOREIGN KEY(speciality_id) REFERENCES specialities(id) ON DELETE CASCADE,FOREIGN KEY(criterion_id) REFERENCES criteria(id) ON DELETE CASCADE);
INSERT INTO specialities(name,description) VALUES
('Artificial Intelligence','Artificial Intelligence and intelligent systems'),('Cybersecurity','Information and system security'),
('Data Science','Data analysis and data-driven systems'),('Information Systems and Software Engineering','Software and information systems');
INSERT INTO criteria(name,criterion_type,weight) VALUES
('Programming','max',0.20),('Mathematics','max',0.15),('Alignment with competencies','max',0.20),
('Career opportunities','max',0.20),('Difficulty','min',0.10),('Personal interest','max',0.15);