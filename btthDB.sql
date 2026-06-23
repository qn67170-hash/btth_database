CREATE DATABASE btth_db;
USE btth_db;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    gender VARCHAR(10),
    age INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    tuition_fee DECIMAL(10, 2)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    score DECIMAL(4, 2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


INSERT INTO students (student_id, full_name, gender, age) VALUES
(1, 'Nguyen Van Quan', 'Nam', 19),
(2, 'Tran Manh Hung', 'Nam', 20),
(3, 'Le Thi Hoa', 'Nu', 19),
(4, 'Pham Minh Duc', 'Nam', 21),
(5, 'Hoang Linh Chi', 'Nu', 18),
(6, 'Nguyen Quang Hai', 'Nam', 20),
(7, 'Vu Thi Mai', 'Nu', 19),
(8, 'Do Hoang Long', 'Nam', 22),
(9, 'Bui Bich Phuong', 'Nu', 18),
(10, 'Ngo Tien Dat', 'Nam', 21);

INSERT INTO courses (course_id, course_name, tuition_fee) VALUES
(101, 'Java', 5000000),
(102, 'Python', 4500000),
(103, 'MySQL', 3000000),
(104, 'ReactJS', 5500000),
(105, 'Testing', 3500000);

INSERT INTO enrollments (enrollment_id, student_id, course_id, enroll_date, score) VALUES
(1, 1, 101, '2026-01-10', 8.5),
(2, 1, 103, '2026-01-15', 9.0),
(3, 2, 101, '2026-01-11', 7.0),
(4, 3, 102, '2026-01-12', 6.5),
(5, 4, 104, '2026-01-12', 8.0),
(6, 4, 105, '2026-01-18', 5.5),
(7, 5, 101, '2026-01-14', 9.5),
(8, 6, 102, '2026-01-15', 4.0),
(9, 7, 103, '2026-01-16', 7.5),
(10, 8, 104, '2026-01-17', 8.0),
(11, 9, 105, '2026-01-17', 8.8),
(12, 10, 101, '2026-01-18', 6.0),
(13, 2, 102, '2026-01-20', 7.8),
(14, 3, 101, '2026-01-21', 8.2),
(15, 5, 104, '2026-01-22', 9.0);



-- Câu 1
SELECT * FROM students;

-- Câu 2
SELECT full_name AS 'Ten Sinh Vien', age AS 'Tuoi' 
FROM students;

-- Câu 3
UPDATE students 
SET age = 20 
WHERE student_id = 1;

-- Câu 4
DELETE FROM enrollments 
WHERE enrollment_id = 15;

-- Câu 5
SELECT COUNT(student_id) AS 'Tong So Sinh Vien' 
FROM students;

-- Câu 6
SELECT 
    MAX(score) AS 'Diem Cao Nhat', 
    MIN(score) AS 'Diem Thap Nhat', 
    AVG(score) AS 'Diem Trung Binh' 
FROM enrollments;

-- Câu 7
SELECT SUM(tuition_fee) AS 'Tong Hoc Phi All Khoa Hoc' 
FROM courses;

-- Câu 8
SELECT courses.course_name, COUNT(enrollments.student_id) AS total_student
FROM enrollments
INNER JOIN courses ON enrollments.course_id = courses.course_id
GROUP BY courses.course_name;

-- Câu 9
SELECT courses.course_name, AVG(enrollments.score) AS 'Diem Trung Binh'
FROM enrollments
INNER JOIN courses ON enrollments.course_id = courses.course_id
GROUP BY courses.course_name;

-- Câu 10
SELECT courses.course_name, COUNT(enrollments.student_id) AS total_student
FROM enrollments
INNER JOIN courses ON enrollments.course_id = courses.course_id
GROUP BY courses.course_name
HAVING COUNT(enrollments.student_id) > 2;

-- Câu 11
SELECT students.*, enrollments.score 
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.student_id
WHERE enrollments.score = (SELECT MAX(score) FROM enrollments);

-- Câu 12
SELECT students.*, enrollments.score 
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.student_id
WHERE enrollments.score = (SELECT MIN(score) FROM enrollments);

-- Câu 13
SELECT students.full_name, enrollments.score
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.student_id
WHERE enrollments.score > (SELECT AVG(score) FROM enrollments);

-- Câu 14
SELECT * FROM courses 
WHERE tuition_fee = (SELECT MAX(tuition_fee) FROM courses);

-- Câu 15
SELECT s.full_name, c.course_name, e.score
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- Câu 16
SELECT s.full_name, c.course_name, e.enroll_date
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- Câu 17
SELECT c.course_name, COUNT(e.student_id) AS 'So Luong Sinh Vien'
FROM enrollments e
INNER JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

-- Câu 18
SELECT c.course_name, AVG(e.score) AS 'Diem Trung Binh'
FROM enrollments e
INNER JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

-- Câu 19
SELECT c.course_name, COUNT(e.student_id) AS 'So Luong SV'
FROM enrollments e
INNER JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name
ORDER BY COUNT(e.student_id) DESC
LIMIT 1;

-- Câu 20
SELECT s.full_name, COUNT(e.course_id) AS 'So Luong Khoa Hoc'
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
GROUP BY s.full_name
ORDER BY COUNT(e.course_id) DESC
LIMIT 1;

-- Câu 21
SELECT s.full_name, c.course_name, e.score
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
WHERE e.score > (
    SELECT AVG(score) 
    FROM enrollments 
    WHERE course_id = e.course_id
);