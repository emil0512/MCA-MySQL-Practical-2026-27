/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 19 - Combining logical operators
Author       : Emil Mary Thomas
Date         : 21-12-2026
--------------------------------------------------
*/

SELECT student_id, student_name, department_id, semester, cgpa 
FROM student 
WHERE department_id = 2 
  AND cgpa > 8.0 
  AND (semester = 2 OR semester = 4);

SELECT student_id, student_name, department_id, cgpa 
FROM student 
WHERE (department_id = 2 OR department_id = 3) 
  AND cgpa > 7.5;

SELECT RegistrationID, StudentID, ProgramID, Status, Score 
FROM Registrations 
WHERE (Status = 'Completed' AND Score > 70) 
   OR (Status = 'Registered' AND Score > 80);

SELECT student_id, student_name, city, cgpa 
FROM student 
WHERE NOT city = 'Kottayam' 
  AND cgpa > 7.0;

SELECT student_id, student_name, department_id, cgpa 
FROM student 
WHERE cgpa BETWEEN 7.0 AND 9.0 
  AND (department_id = 2 OR department_id = 3);