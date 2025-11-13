-- Student Management Database Project
-- Author: Sadhana K
-- Description: A simple SQL project to manage students, courses, and enrollments.

-- 1. Create Database
CREATE DATABASE StudentManagement;

-- 2. Use the Database
USE StudentManagement;

-- 3. Create Table: Students
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender CHAR(1),
    dob DATE,
    email VARCHAR(100),
    phone VARCHAR(15)
);

-- 4. Create Table: Courses
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    department VARCHAR(50),
    credits INT
);

-- 5. Create Table: Enrollments
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 6. Insert Sample Data into Students
INSERT INTO Students (first_name, last_name, gender, dob, email, phone) VALUES
('Arun', 'Kumar', 'M', '2002-05-12', 'arun.kumar@gmail.com', '9876543210'),
('Priya', 'R', 'F', '2003-03-20', 'priya.r@gmail.com', '9876501234'),
('Suresh', 'B', 'M', '2001-11-02', 'suresh.b@gmail.com', '9988776655');

-- 7. Insert Sample Data into Courses
INSERT INTO Courses (course_name, department, credits) VALUES
('Database Systems', 'IT', 4),
('Operating Systems', 'CSE', 3),
('Software Engineering', 'IT', 3);

-- 8. Insert Sample Data into Enrollments
INSERT INTO Enrollments (student_id, course_id, enrollment_date, grade) VALUES
(1, 1, '2024-06-15', 'A'),
(2, 2, '2024-06-16', 'B'),
(3, 3, '2024-06-17', 'A');

-- 9. Display all Students and their Enrolled Courses
SELECT s.first_name, s.last_name, c.course_name, e.grade
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- 10. Count total students in each course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- End of Project
