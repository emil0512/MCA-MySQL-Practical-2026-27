/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 02 - Extended DDL Assignment
Topic        : Drop Table
Purpose      : Drop Table
Author       : Emil Mary Thomas
Date         : 11-12-2026
--------------------------------------------------
*/
use college_db;
CREATE TABLE temp_test (
    id INT PRIMARY KEY, 
    note VARCHAR(50)
);

INSERT INTO temp_test (id, note) VALUES (1, 'Temporary data');
DROP TABLE temp_test;
SHOW TABLES;

DROP TABLE IF EXISTS department_copy;
/*

When writing SQL scripts for assignments or labs, you often need to run the script multiple times as you test and fix your code. If you use a standard DROP TABLE department_copy; on a second run, MySQL will throw an error because the table is already gone. By using IF EXISTS, you tell the database to drop the table only if it is present, and if it's not there, it silently does nothing and continues executing the rest of your script without throwing an error.
*/

/*
Q18
DROP TABLE department; will fail because MySQL enforces referential integrity. The student table has a foreign key (department_id) that points to the department table. If you drop the department table, the student rows would suddenly point to a department that no longer exists, causing an "orphaned" record. To prevent this, MySQL throws an error (typically Error 1217 or 3730) and blocks the drop.
To safely drop the department table, you must first deal with the referencing data in the student table. You have a few options:

Delete the child records first: Delete the rows in student that reference departments, and then you can drop the department table. (Ex: DELETE FROM student; or DELETE FROM student WHERE department_id IS NOT NULL;).

Drop the foreign key constraint: If you want to keep the student data but remove the relationship, you must first alter the student table to drop the foreign key constraint, and then you can drop the department table.

Temporarily disable foreign key checks (Less safe): You can run SET FOREIGN_KEY_CHECKS = 0; to drop the table, but this leaves orphaned data in the student table and is generally bad practice for production.

*/
