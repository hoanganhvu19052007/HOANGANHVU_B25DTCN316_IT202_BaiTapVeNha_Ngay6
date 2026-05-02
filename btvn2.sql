CREATE DATABASE edupro;

USE edupro;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(12,2) NOT NULL CHECK (salary > 0)
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT NULL,
    credits INT NOT NULL CHECK (credits > 0),
    tuition_fee DECIMAL(12,2) NOT NULL CHECK (tuition_fee > 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE NOT NULL,
    score DECIMAL(4,1) NULL CHECK (score >= 0 AND score <= 10),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (full_name, salary) VALUES
('Nguyen Van A', 15000000),
('Tran Thi B', 18000000),
('Le Van C', 20000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('IT Fundamentals', 1, 3, 3000000),
('Database Systems', 1, 4, 3500000),
('Web Development', 2, 3, 3200000),
('Data Science', 3, 4, 4000000),
('Computer Networks', 2, 3, 3300000),
('AI Introduction', NULL, 4, 4500000); 

INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Student 1', '2003-01-10', 'Male'),
('Student 2', '2004-02-15', 'Female'),
('Student 3', '2003-03-20', 'Male'),
('Student 4', '2002-04-25', 'Female'),
('Student 5', '2003-05-30', 'Male'),
('Student 6', '2004-06-12', 'Female'),
('Student 7', '2002-07-18', 'Male'),
('Student 8', '2003-08-22', 'Female'),
('Student 9', '2004-09-05', 'Male'),
('Student 10', '2003-10-11', 'Female');

INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1, 1, '2024-01-10', 8.5),
(2, 1, '2024-01-11', 7.0),
(3, 2, '2024-01-12', 9.0),
(4, 2, '2024-01-13', 6.5),
(5, 3, '2024-01-14', 8.0),
(6, 3, '2024-01-15', 7.5),
(7, 4, '2024-01-16', 9.2),
(8, 4, '2024-01-17', 8.8),
(9, 5, '2024-01-18', 6.0),
(10, 5, '2024-01-19', 7.8),
(1, 6, '2024-01-20', NULL),  
(2, 6, '2024-01-21', NULL),  
(3, 3, '2024-01-22', 8.3),
(4, 4, '2024-01-23', 9.1),
(5, 2, '2024-01-24', 7.4);

UPDATE teachers
SET salary = salary * 1.10
WHERE id IN (
    SELECT teacher_id
    FROM courses
    WHERE course_name LIKE '%IT%' AND teacher_id IS NOT NULL
);

SELECT 
    c.id AS course_id,
    c.course_name,
    t.full_name AS teacher_name
FROM courses c
LEFT JOIN teachers t ON c.teacher_id = t.id;

SELECT *
FROM students
WHERE YEAR(date_of_birth) = 2005;

SELECT 
    s.id AS student_id,
    s.full_name AS student_name,
    e.score
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Web Development'
ORDER BY e.score DESC;

SELECT 
    s.full_name AS student_name,
    c.course_name,
    t.full_name AS teacher_name
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
LEFT JOIN teachers t ON c.teacher_id = t.id;

SELECT 
    t.full_name AS teacher_name,
    COUNT(c.id) AS total_courses
FROM teachers t
LEFT JOIN courses c ON t.id = c.teacher_id
GROUP BY t.id, t.full_name;

SELECT 
    c.course_name,
    COUNT(e.id) AS total_enrollments,
    c.tuition_fee,
    (COUNT(e.id) * c.tuition_fee) AS total_revenue
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.course_name, c.tuition_fee;

SELECT 
    s.full_name,
    COUNT(e.course_id) AS total_courses
FROM enrollments e
JOIN students s ON e.student_id = s.id
GROUP BY s.id, s.full_name
HAVING COUNT(e.course_id) >= 3;

SELECT 
    c.course_name,
    AVG(e.score) AS avg_score
FROM courses c
JOIN enrollments e ON c.id = e.course_id
WHERE e.score IS NOT NULL
GROUP BY c.id, c.course_name
HAVING AVG(e.score) < 5.0;
