/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 14 - Using LIKE
Author       : Emil Mary Thomas
Date         : 17-12-2026
--------------------------------------------------
*/
SELECT student_id, student_name 
FROM student 
WHERE student_name LIKE 'A%';

SELECT student_id, student_name 
FROM student 
WHERE student_name LIKE '%a';

SELECT student_id, student_name 
FROM student 
WHERE student_name LIKE '%an%';

SELECT student_id, student_name 
FROM student 
WHERE student_name LIKE '_a%';

SELECT ProgramID, ProgramName 
FROM TrainingPrograms 
WHERE ProgramName LIKE '%Java%';

SELECT student_id, student_name 
FROM student 
WHERE student_name LIKE '_____';