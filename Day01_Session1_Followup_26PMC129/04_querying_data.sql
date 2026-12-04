/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - Follow up session : MySQL Basics
Topic        : Querying Data
Purpose      : Applying different queries on the tables
Author       : Emil Mary Thomas
Date         : 02-12-2026
--------------------------------------------------
*/

-- Exercise 8: Basic filtering with AND/OR
SELECT * 
FROM student 
WHERE age > 20 AND department_id = 1;

-- Exercise 9: Pattern matching with LIKE
SELECT * 
FROM student 
WHERE email LIKE '%@gmail.com';

-- Exercise 10: Sorting results
SELECT * 
FROM student 
ORDER BY admission_date DESC;

-- Exercise 11: Aggregation (COUNT, AVG)
SELECT COUNT(*) AS total_students 
FROM student;

SELECT AVG(age) AS average_age 
FROM student;

-- Exercise 12: Grouping data (GROUP BY)
SELECT department_id, COUNT(*) AS student_count 
FROM student 
GROUP BY department_id;

-- Exercise 13: Joining tables (INNER JOIN)
SELECT s.student_name, s.email, d.department_name 
FROM student s 
INNER JOIN department d ON s.department_id = d.department_id;