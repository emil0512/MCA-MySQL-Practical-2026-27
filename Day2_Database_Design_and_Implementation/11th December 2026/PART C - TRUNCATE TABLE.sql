/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 02 - Extended DDL Assignment
Topic        : Truncate Table
Purpose      : Truncate Table
Author       : Emil Mary Thomas
Date         : 11-12-2026
--------------------------------------------------
*/
use college_db;
CREATE TABLE department_copy AS SELECT * FROM department;
DESCRIBE DEPARTMENT_COPY;

INSERT INTO department_copy (department_name, building) VALUES 
('Sales', 'Main Block'),
('Marketing', 'East Wing'),
('HR', 'West Wing');

TRUNCATE TABLE department_copy;
SELECT COUNT(*) FROM department_copy;

/*
TRUNCATE is a DDL (Data Definition Language) command that drops and recreates the table structure. It is extremely fast because it doesn't log individual row deletions, but it cannot be rolled back in most storage engines (like InnoDB) once committed.

DELETE is a DML (Data Manipulation Language) command that deletes rows one by one and logs each deletion. It is much slower on large tables but can be rolled back if wrapped in a transaction.

DELETE allows you to use a WHERE clause to remove specific rows (e.g., DELETE FROM table WHERE id = 1;) and does not reset the auto-increment counter.

TRUNCATE removes all rows at once (no WHERE clause allowed) and resets the auto-increment counter back to its starting value (usually 1).
*/

TRUNCATE TABLE department;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE department;
SET FOREIGN_KEY_CHECKS = 1;

DELETE FROM department;