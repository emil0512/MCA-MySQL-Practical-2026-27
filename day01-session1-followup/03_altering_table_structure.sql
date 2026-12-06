/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - Follow up session : MySQL Basics
Topic        : Altering table structure
Purpose      : Alter structure of department, student and course tables
Author       : Emil Mary Thomas
Date         : 02-12-2026
--------------------------------------------------
*/

-- Exercise 5: Add a column
ALTER TABLE student 
ADD phone_number VARCHAR(15);

-- Exercise 6: Modify a column
ALTER TABLE student 
MODIFY student_name VARCHAR(100);

-- Exercise 7: Drop a column
ALTER TABLE department 
DROP COLUMN building;