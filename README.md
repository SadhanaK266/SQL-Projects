📘 Student Management System (SQL Project)

👩‍💻 Developed by: *Sadhana K*

🗂️ Overview

This project demonstrates my ability to design and implement a **relational database system** using **Structured Query Language (SQL)**.
The goal was to create a **Student Management System** that efficiently handles student, course, and enrollment data with strong relationships, normalization, and optimized queries.
It reflects my understanding of **database design, data retrieval, and relational integrity** — key skills in backend and data-driven application development.

---

🧩 Key Features

* **Database Design:** Created normalized schemas with tables for students, courses, and enrollments.
* **Relationship Management:** Implemented **primary** and **foreign keys** to maintain referential integrity.
* **CRUD Operations:** Inserted, updated, and deleted data in a structured way.
* **Query Optimization:** Used `JOIN`, `GROUP BY`, and aggregate functions to generate meaningful reports.
* **Real-World Scenario:** Simulates how educational institutions manage course registrations and student progress.

---

🛠️ Technologies & Tools

* **SQL (Structured Query Language)**
* **MySQL / Oracle / PostgreSQL** (compatible syntax)
* **GitHub** – version control and project documentation

---

📊 Sample Queries

```sql
-- Display student details with enrolled courses and grades
SELECT s.first_name, s.last_name, c.course_name, e.grade
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- Count of students enrolled in each course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;
```

---

🎯 Learning Outcomes

Through this project, I gained hands-on experience in:

* Designing normalized databases (1NF to 3NF)
* Implementing relational models and constraints
* Writing efficient SQL queries for data analytics
* Managing structured data for business applications
* Documenting and version-controlling database projects via GitHub

---

🔗 Repository Link

➡️ [https://github.com/SadhanaK266/SQL-Projects](https://github.com/SadhanaK266/SQL-Projects)

---
