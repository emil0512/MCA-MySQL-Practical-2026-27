/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 02 - Extended DDL Assignment
Topic        : Alter Table
Purpose      : Alter Table
Author       : Emil Mary Thomas
Date         : 11-12-2026
--------------------------------------------------
*/
use college_db;
ALTER TABLE student ADD COLUMN phone VARCHAR(15);
DESCRIBE student;

ALTER TABLE student MODIFY COLUMN phone VARCHAR(20) AFTER email;
DESCRIBE student;

ALTER TABLE student RENAME COLUMN phone TO mobile_number;
DESCRIBE student;

ALTER TABLE student ADD CONSTRAINT chk_age_max CHECK (age <= 60);
INSERT INTO student (student_id, student_name, email, age, admission_date, status, department_id) 
VALUES (999, 'Test Student', 'test@example.com', 65, '2023-10-01', 'Active', 1);

ALTER TABLE department ADD COLUMN building VARCHAR(50) DEFAULT 'Main Block';
INSERT INTO department (department_name) VALUES ('Arts and Humanities');
SELECT * FROM department WHERE department_name = 'Arts and Humanities';

ALTER TABLE student DROP COLUMN mobile_number;
DESCRIBE student;

-- 1. Rename to course_master
ALTER TABLE course RENAME TO course_master;
SHOW TABLES;
-- 2. Rename it back to course
ALTER TABLE course_master RENAME TO course;
SHOW TABLES;