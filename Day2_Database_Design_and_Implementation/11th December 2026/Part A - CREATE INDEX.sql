/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 02 - Extended DDL Assignment
Topic        : Create index
Purpose      : Create index on student table
Author       : Emil Mary Thomas
Date         : 11-12-2026
--------------------------------------------------
*/
use college_db;
CREATE INDEX idx_student_name ON student(student_name);
SHOW INDEX FROM student;

CREATE UNIQUE INDEX idx_course_code ON course(course_code);

CREATE INDEX idx_dept_status ON student(department_id, status);

DROP INDEX idx_student_name ON student;

/*
A PRIMARY KEY implicitly requires all key columns to be NOT NULL. 
A UNIQUE index allows NULL values, and in fact, permits multiple NULL values in the indexed column
A table can have only one PRIMARY KEY, but it can have multiple UNIQUE indexes
*/

