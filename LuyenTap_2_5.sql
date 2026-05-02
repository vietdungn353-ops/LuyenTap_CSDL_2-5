CREATE DATABASE edu_pro_3;
USE edu_pro_3;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0)
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT CHECK (credits > 0),
    tuition_fee DECIMAL(10,2) CHECK (tuition_fee >= 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender ENUM('Male','Female','Other')
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    date DATE,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (full_name, salary) VALUES
('Nguyen Van A - IT', 1000),
('Tran Thi B - Business', 1200),
('Le Van C - IT', 1100);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('SQL Basics', 1, 3, 500),
('Web Development', 1, 4, 700),
('Marketing 101', 2, 3, 600),
('Data Analysis', 3, 4, 800),
('AI Intro', 3, 5, 1000),
('Unassigned Course', NULL, 2, 300);

INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Student 1', '2000-01-01', 'Male'),
('Student 2', '2001-02-02', 'Female'),
('Student 3', '2000-03-03', 'Male'),
('Student 4', '2001-04-04', 'Female'),
('Student 5', '2000-05-05', 'Male'),
('Student 6', '2001-06-06', 'Female'),
('Student 7', '2000-07-07', 'Male'),
('Student 8', '2001-08-08', 'Female'),
('Student 9', '2000-09-09', 'Male'),
('Student 10', '2001-10-10', 'Female');

INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1,1,'2024-01-01',8),
(2,1,'2024-01-02',7),
(3,2,'2024-01-03',9),
(4,2,'2024-01-04',6),
(5,3,'2024-01-05',8.5),
(6,3,'2024-01-06',7.5),
(7,4,'2024-01-07',9),
(8,4,'2024-01-08',NULL), 
(9,5,'2024-01-09',8),
(10,5,'2024-01-10',NULL), 
(1,2,'2024-01-11',7),
(2,3,'2024-01-12',6),
(3,4,'2024-01-13',8),
(4,5,'2024-01-14',9),
(5,1,'2024-01-15',7.5);

set SQL_SAFE_UPDATES = 0;
UPDATE teachers
SET salary = salary * 1.10
WHERE full_name LIKE '%IT%';

SELECT c.course_name, t.full_name AS teacher_name
FROM courses c
LEFT JOIN teachers t 
ON c.teacher_id = t.id;

SELECT *
FROM students
WHERE YEAR(date_of_birth) = 2005;

SELECT 
    s.full_name,
    s.id AS student_id,
    e.score
FROM enrollments e
JOIN students s 
    ON e.student_id = s.id
JOIN courses c 
    ON e.course_id = c.id
WHERE c.course_name = 'Web Development'
ORDER BY e.score DESC;

SELECT 
    s.full_name AS student_name,
    c.course_name,
    t.full_name AS teacher_name
FROM enrollments e
JOIN students s 
    ON e.student_id = s.id
JOIN courses c 
    ON e.course_id = c.id
LEFT JOIN teachers t 
    ON c.teacher_id = t.id;
    
SELECT 
    t.full_name AS teacher_name,
    COUNT(c.id) AS total_courses
FROM teachers t
LEFT JOIN courses c 
    ON t.id = c.teacher_id
GROUP BY t.id, t.full_name;

SELECT 
    c.course_name,
    COUNT(e.id) * c.tuition_fee AS total_revenue
FROM courses c
LEFT JOIN enrollments e 
    ON c.id = e.course_id
GROUP BY c.id, c.course_name, c.tuition_fee;

SELECT 
    s.full_name,
    COUNT(e.course_id) AS total_courses
FROM enrollments e
JOIN students s 
    ON e.student_id = s.id
GROUP BY s.id, s.full_name, YEAR(e.date)
HAVING COUNT(e.course_id) >= 3;

SELECT 
    c.course_name,
    AVG(e.score) AS avg_score
FROM courses c
JOIN enrollments e 
    ON c.id = e.course_id
GROUP BY c.id, c.course_name
HAVING AVG(e.score) < 5.0;