-- 🎓 Student Result Management System

CREATE DATABASE student_result_db;
USE student_result_db;

-- Create tables
CREATE TABLE students (
  student_id INT PRIMARY KEY AUTO_INCREMENT,
  student_name VARCHAR(100) NOT NULL,
  department VARCHAR(50)
);

CREATE TABLE subjects (
  subject_id INT PRIMARY KEY AUTO_INCREMENT,
  subject_name VARCHAR(50) NOT NULL
);

CREATE TABLE marks (
  mark_id INT PRIMARY KEY AUTO_INCREMENT,
  student_id INT,
  subject_id INT,
  marks INT,
  FOREIGN KEY (student_id) REFERENCES students(student_id),
  FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);

-- Insert sample data
INSERT INTO students (student_name, department) VALUES
('Deepika', 'Computer Science'),
('Arun', 'Information Technology'),
('Priya', 'Electronics');

INSERT INTO subjects (subject_name) VALUES
('Java'),
('Database'),
('Networking');

INSERT INTO marks (student_id, subject_id, marks) VALUES
(1, 1, 85), (1, 2, 78), (1, 3, 90),
(2, 1, 60), (2, 2, 55), (2, 3, 72),
(3, 1, 92), (3, 2, 88), (3, 3, 95);

-- View each student's total marks, average, and grade
SELECT 
  s.student_name,
  s.department,
  SUM(m.marks) AS total_marks,
  ROUND(AVG(m.marks), 2) AS average,
  CASE
    WHEN AVG(m.marks) >= 90 THEN 'A+'
    WHEN AVG(m.marks) >= 80 THEN 'A'
    WHEN AVG(m.marks) >= 70 THEN 'B'
    WHEN AVG(m.marks) >= 60 THEN 'C'
    ELSE 'Fail'
  END AS grade
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.student_id;

-- Find top scoring student
SELECT 
  s.student_name, 
  SUM(m.marks) AS total_marks
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.student_id
ORDER BY total_marks DESC
LIMIT 1;

-- View subject-wise marks for each student
SELECT 
  s.student_name,
  sub.subject_name,
  m.marks
FROM marks m
JOIN students s ON m.student_id = s.student_id
JOIN subjects sub ON m.subject_id = sub.subject_id
ORDER BY s.student_name;

-- Find average marks per subject
SELECT 
  sub.subject_name,
  ROUND(AVG(m.marks), 2) AS avg_marks
FROM marks m
JOIN subjects sub ON m.subject_id = sub.subject_id
GROUP BY sub.subject_name;
