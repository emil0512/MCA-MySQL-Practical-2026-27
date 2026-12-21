/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 18 - Using NOT
Author       : Emil Mary Thomas
Date         : 21-12-2026
--------------------------------------------------
*/
SELECT student_id, student_name, department_id, cgpa 
FROM student 
WHERE NOT department_id = 2;

SELECT RegistrationID, StudentID, ProgramID, RegistrationDate, Status 
FROM Registrations 
WHERE NOT Status = 'Cancelled';

SELECT student_id, student_name, cgpa 
FROM student 
WHERE NOT (cgpa BETWEEN 6.0 AND 8.0);

SELECT student_id, student_name, city 
FROM student 
WHERE NOT (city = 'Kottayam' OR city = 'Idukki');

SELECT ProgramID, ProgramName, Fee 
FROM TrainingPrograms 
WHERE NOT (Fee BETWEEN 3000 AND 8000);