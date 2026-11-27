-- =====================================================================
-- MODULE 01 : SQL FUNDAMENTALS
-- MINI PROJECT : Student Management System
-- Tool : MySQL Workbench (MySQL 8.0+)   Run all: Ctrl + Shift + Enter
-- =====================================================================
SET SQL_SAFE_UPDATES = 0;
DROP DATABASE IF EXISTS m1_student_db;
CREATE DATABASE m1_student_db;
USE m1_student_db;

-- ---------------------------------------------------------------------
-- 1. DATABASE, TABLES, ROWS, COLUMNS + DDL (CREATE)  + CONSTRAINTS
-- ---------------------------------------------------------------------
CREATE TABLE departments (
    dept_id    INT PRIMARY KEY AUTO_INCREMENT,
    dept_name  VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id    INT PRIMARY KEY AUTO_INCREMENT,
    student_name  VARCHAR(60) NOT NULL,
    age           INT CHECK (age >= 16),
    dept_id       INT NULL,
    city          VARCHAR(40) DEFAULT 'Chennai',
    CONSTRAINT fk_student_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE marks (
    mark_id     INT PRIMARY KEY AUTO_INCREMENT,
    student_id  INT NOT NULL,
    subject     VARCHAR(40) NOT NULL,
    score       INT NOT NULL CHECK (score BETWEEN 0 AND 100),
    CONSTRAINT fk_marks_student FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- DDL : ALTER
ALTER TABLE students ADD COLUMN email VARCHAR(80);
ALTER TABLE students MODIFY COLUMN email VARCHAR(100);
ALTER TABLE students ADD COLUMN temp_col INT;
ALTER TABLE students DROP COLUMN temp_col;

-- DDL : TRUNCATE and DROP (on a practice table)
CREATE TABLE temp_notes (note_id INT, note_text VARCHAR(100));
INSERT INTO temp_notes VALUES (1,'delete me'),(2,'me too');
TRUNCATE TABLE temp_notes;
DROP TABLE temp_notes;

-- ---------------------------------------------------------------------
-- 2. DML : INSERT, UPDATE, DELETE
-- ---------------------------------------------------------------------
INSERT INTO departments (dept_name) VALUES ('Computer Science'),('Electronics'),('Mechanical');

INSERT INTO students (student_name, age, dept_id, city, email) VALUES
('Arun',    20, 1,    'Chennai',    'arun@mail.com'),
('Priya',   21, 1,    'Madurai',    'priya@mail.com'),
('Karthik', 22, 2,    'Chennai',    'karthik@mail.com'),
('Divya',   19, 2,    'Coimbatore', 'divya@mail.com'),
('Suresh',  23, 1,    'Chennai',    'suresh@mail.com'),
('Meena',   20, NULL, 'Trichy',     'meena@mail.com');

INSERT INTO marks (student_id, subject, score) VALUES
(1,'SQL',85),(1,'Python',78),
(2,'SQL',92),(2,'Python',88),
(3,'SQL',67),(3,'Python',72),
(4,'SQL',55),(4,'Python',61),
(5,'SQL',74),(5,'Python',81),
(6,'SQL',90);

UPDATE students SET city = 'Salem' WHERE student_id = 4;
UPDATE marks SET score = score + 5 WHERE student_id = 4 AND subject = 'SQL';

INSERT INTO students (student_name, age, dept_id) VALUES ('Temp User', 25, 1);
DELETE FROM students WHERE student_name = 'Temp User';

-- ---------------------------------------------------------------------
-- 3. DQL : SELECT, WHERE, ORDER BY, GROUP BY, HAVING
-- ---------------------------------------------------------------------
SELECT * FROM students;
SELECT student_name, city FROM students WHERE city = 'Chennai' AND age >= 21;
SELECT student_name, age FROM students WHERE student_name LIKE 'A%' OR age BETWEEN 19 AND 20;
SELECT student_name, age FROM students ORDER BY age DESC, student_name ASC;

-- Aggregate functions
SELECT COUNT(*) AS total_marks_rows, SUM(score) AS total_score, AVG(score) AS avg_score,
       MIN(score) AS lowest, MAX(score) AS highest
FROM marks;

-- GROUP BY + HAVING
SELECT subject, COUNT(*) AS students_count, ROUND(AVG(score),2) AS avg_score
FROM marks
GROUP BY subject;

SELECT student_id, SUM(score) AS total_score
FROM marks
GROUP BY student_id
HAVING SUM(score) > 150
ORDER BY total_score DESC;

-- ---------------------------------------------------------------------
-- 4. JOINS : INNER, LEFT, RIGHT, FULL
-- ---------------------------------------------------------------------
-- INNER JOIN
SELECT s.student_name, d.dept_name
FROM students s INNER JOIN departments d ON s.dept_id = d.dept_id;

-- LEFT JOIN (all students, even without department)
SELECT s.student_name, d.dept_name
FROM students s LEFT JOIN departments d ON s.dept_id = d.dept_id;

-- RIGHT JOIN (all departments, even without students)
SELECT s.student_name, d.dept_name
FROM students s RIGHT JOIN departments d ON s.dept_id = d.dept_id;

-- FULL JOIN (MySQL has no FULL JOIN keyword -> LEFT UNION RIGHT)
SELECT s.student_name, d.dept_name
FROM students s LEFT JOIN departments d ON s.dept_id = d.dept_id
UNION
SELECT s.student_name, d.dept_name
FROM students s RIGHT JOIN departments d ON s.dept_id = d.dept_id;

-- ---------------------------------------------------------------------
-- 5. SUBQUERIES
-- ---------------------------------------------------------------------
SELECT s.student_name, m.score
FROM students s JOIN marks m ON s.student_id = m.student_id
WHERE m.subject = 'SQL'
  AND m.score > (SELECT AVG(score) FROM marks WHERE subject = 'SQL');

SELECT student_name FROM students
WHERE student_id IN (SELECT student_id FROM marks WHERE score > 85);

-- ---------------------------------------------------------------------
-- 6. CONSTRAINTS (view them)  [PK, FK, UNIQUE, NOT NULL, CHECK, DEFAULT]
-- ---------------------------------------------------------------------
SHOW CREATE TABLE students;
-- This would FAIL (CHECK age >= 16) - run it alone to show the error in the video:
-- INSERT INTO students (student_name, age) VALUES ('Baby', 10);

-- ---------------------------------------------------------------------
-- 7. DCL : GRANT, REVOKE
-- ---------------------------------------------------------------------
DROP USER IF EXISTS 'student_viewer'@'localhost';
CREATE USER 'student_viewer'@'localhost' IDENTIFIED BY 'Viewer@123';
GRANT SELECT ON m1_student_db.* TO 'student_viewer'@'localhost';
SHOW GRANTS FOR 'student_viewer'@'localhost';
REVOKE SELECT ON m1_student_db.* FROM 'student_viewer'@'localhost';
SHOW GRANTS FOR 'student_viewer'@'localhost';
DROP USER 'student_viewer'@'localhost';

-- ---------------------------------------------------------------------
-- 8. TCL : COMMIT, ROLLBACK, SAVEPOINT
-- ---------------------------------------------------------------------
START TRANSACTION;
UPDATE marks SET score = 100 WHERE mark_id = 1;
SAVEPOINT sp_after_first_update;
UPDATE marks SET score = 0 WHERE mark_id = 2;
SELECT mark_id, score FROM marks WHERE mark_id IN (1,2);   -- 100 and 0
ROLLBACK TO SAVEPOINT sp_after_first_update;
SELECT mark_id, score FROM marks WHERE mark_id IN (1,2);   -- 100 and original
COMMIT;

START TRANSACTION;
DELETE FROM marks WHERE mark_id = 3;
ROLLBACK;                                                   -- delete undone
SELECT COUNT(*) AS marks_rows_still_there FROM marks;
