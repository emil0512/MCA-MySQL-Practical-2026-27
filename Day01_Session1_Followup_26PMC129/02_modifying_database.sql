/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - Follow up session : MySQL Basics
Topic        : Modifying database
Purpose      : Modify values of department, student and course tables
Author       : Emil Mary Thomas
Date         : 02-12-2026
--------------------------------------------------
*/

-- Exercise 1: Update a single record 
UPDATE student 
SET department_id = 2 
WHERE student_name = 'Arun Kumar';

-- Exercise 2: Update multiple records 
UPDATE course 
SET course_fee = course_fee + 0.10*course_fee;

-- Exercise 3: Delete a record 
DELETE FROM student 
WHERE student_name = 'Amit Singh';

-- Exercise 4: Safe delete practice 
DELETE FROM department 
WHERE department_id = 3;

