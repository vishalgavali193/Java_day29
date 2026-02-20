CREATE DATABASE join_practice;
USE join_practice;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT
);
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    dept_id INT
);
CREATE TABLE enrollments (
    enroll_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

INSERT INTO students VALUES
(1, 'Amit', 1),
(2, 'Ravi', 2),
(3, 'Priya', 1),
(4, 'Sneha', NULL);
INSERT INTO courses VALUES
(101, 'Java', 1),
(102, 'Python', 2),
(103, 'DBMS', 1),
(104, 'AI', 3);
INSERT INTO enrollments VALUES
(1, 1, 101, 85),
(2, 1, 103, 78),
(3, 2, 102, 90),
(4, 3, 101, 88);
INSERT INTO departments VALUES
(1, 'Computer'),
(2, 'IT'),
(3, 'AI');

select * from departments;

-- Inner join
SELECT s.name, c.course_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

SELECT s.name, c.course_name, e.marks
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- left join
SELECT s.name, c.course_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id;

SELECT s.name, d.dept_name
FROM students s
LEFT JOIN departments d ON s.dept_id = d.dept_id;

-- Show all courses with number of students enrolled
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Students who are NOT enrolled in any course
SELECT s.name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.student_id IS NULL;

-- full join
SELECT s.name, c.course_name, e.marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.marks > 80;

SELECT d.dept_name, AVG(e.marks) AS avg_marks
FROM departments d
JOIN students s ON d.dept_id = s.dept_id
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY d.dept_name;

-- FULL OUTER JOIN

SELECT s.name, c.course_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id

UNION

SELECT s.name, c.course_name
FROM students s
RIGHT JOIN enrollments e ON s.student_id = e.student_id
RIGHT JOIN courses c ON e.course_id = c.course_id;

-- cross join

SELECT s.name, c.course_name
FROM students s
CROSS JOIN courses c;

-- view
CREATE VIEW student_course_marks AS
SELECT s.student_id,
       s.name,
       c.course_name,
       e.marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

SELECT * FROM student_course_marks;

CREATE VIEW student_department AS
SELECT s.student_id,
       s.name,
       d.dept_name
FROM students s
LEFT JOIN departments d ON s.dept_id = d.dept_id;

SELECT * FROM student_department;

-- task
-- Display employees earning more than the average salary of their department.
-- Show departments having no employees.
-- Display employee name along with their manager name (Self Join).
-- Show highest paid employee in each department.














