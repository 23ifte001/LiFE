CREATE DATABASE nmr_school;
USE nmr_school;

CREATE TABLE users(
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100),
 email VARCHAR(100),
 password VARCHAR(255),
 role VARCHAR(20)
);

CREATE TABLE pages(
 id INT AUTO_INCREMENT PRIMARY KEY,
 title VARCHAR(100),
 slug VARCHAR(50),
 content TEXT
);

CREATE TABLE gallery(
 id INT AUTO_INCREMENT PRIMARY KEY,
 image VARCHAR(255)
);

CREATE TABLE admissions(
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100),
 class VARCHAR(20),
 status VARCHAR(20)
);

CREATE TABLE students(
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100),
 class VARCHAR(20)
);

CREATE TABLE exams(
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100),
 class VARCHAR(20),
 date DATE
);

CREATE TABLE attendance(
 id INT AUTO_INCREMENT PRIMARY KEY,
 student_id INT,
 date DATE,
 present BOOLEAN
);

CREATE TABLE events(
 id INT AUTO_INCREMENT PRIMARY KEY,
 title VARCHAR(100),
 date DATE,
 description TEXT
);
CREATE TABLE notices (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



INSERT INTO users (name, email, password, role)
VALUES (
  'Admin',
  'admin@nmr.com',
  '$2b$10$CwTycUXWue0Thq9StjUM0uJ8K3Vn1Zb1V0uZC2f9sLZ9fXK1J0O8e',
  'admin'
);
