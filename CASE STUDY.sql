CREATE DATABASE college_db;
USE college_db;
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    age INT,
    email VARCHAR(100)
);
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(50),
    credits INT
);
CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
INSERT INTO students (name, department, age, email) VALUES
('Amit', 'CSE', 21, 'amit@gmail.com'),
('Anita', 'ECE', 20, 'anita@gmail.com'),
('Rahul', 'CSE', 22, 'rahul@gmail.com'),
('Sneha', 'EEE', 21, 'sneha@gmail.com'),
('Arjun', 'ECE', 23, 'arjun@gmail.com'),
('Kiran', 'CSE', 20, 'kiran@gmail.com'),
('Divya', 'IT', 21, 'divya@gmail.com'),
('Ravi', 'MECH', 22, 'ravi@gmail.com'),
('Pooja', 'CSE', 21, 'pooja@gmail.com'),
('Ajay', 'ECE', 20, 'ajay@gmail.com');
INSERT INTO courses (course_name, credits) VALUES
('Database Systems', 4),
('Operating Systems', 3),
('Computer Networks', 3),
('Data Structures', 4),
('Machine Learning', 3);
INSERT INTO enrollments (student_id, course_id, marks) VALUES
(1,1,85),
(2,2,78),
(3,1,92),
(4,3,67),
(5,4,88),
(6,5,73),
(7,2,81),
(8,3,55),
(9,4,90),
(10,5,60);
INSERT INTO enrollments (student_id, course_id, marks) VALUES
(1,1,85),
(2,2,78),
(3,1,92),
(4,3,67),
(5,4,88),
(6,5,73),
(7,2,81),
(8,3,55),
(9,4,90),
(10,5,60);
SELECT * FROM students;
SELECT name, department FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;
SELECT * FROM students
WHERE department='CSE';
SELECT * FROM students
WHERE age > 20;
SELECT * FROM enrollments
WHERE marks > 80;
SELECT * FROM enrollments
WHERE marks BETWEEN 70 AND 90;
SELECT * FROM students
WHERE name LIKE 'A%';
SELECT * FROM students
WHERE department='ECE' OR department='CSE';
SELECT * FROM enrollments
WHERE marks BETWEEN 70 AND 90;
SELECT * FROM students
WHERE name LIKE 'A%';
SELECT * FROM students
WHERE department='ECE' OR department='CSE';
SELECT COUNT(*) FROM students;SELECT AVG(marks) FROM enrollments;SELECT MAX(marks) FROM enrollments;SELECT MIN(marks) FROM enrollments;SELECT SUM(marks) FROM enrollments;
 SELECT * FROM students
ORDER BY name;SELECT * FROM enrollments
ORDER BY marks DESC;SELECT * FROM courses
ORDER BY credits; SELECT s.name, c.course_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;SELECT s.name, e.marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id;SELECT c.course_name, s.name
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN students s ON s.student_id = e.student_id;
SELECT course_id, AVG(marks)
FROM enrollments
GROUP BY course_id;SELECT course_id, COUNT(student_id)
FROM enrollments
GROUP BY course_id;SELECT course_id, MAX(marks)
FROM enrollments
GROUP BY course_id;
 UPDATE enrollments
SET marks = 90
WHERE student_id = 1;UPDATE students
SET department = 'IT'
WHERE student_id = 2;
DELETE FROM students
WHERE student_id = 10;DELETE FROM enrollments
WHERE marks < 40;
SELECT s.name, e.marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
ORDER BY e.marks DESC
LIMIT 1;SELECT s.name, e.marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
ORDER BY e.marks DESC
LIMIT 3;SELECT * FROM students
WHERE student_id NOT IN
(SELECT student_id FROM enrollments);SELECT course_id, COUNT(student_id)
FROM enrollments
GROUP BY course_id
HAVING COUNT(student_id) > 2;