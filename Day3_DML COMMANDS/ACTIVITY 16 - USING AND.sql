/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 16 - Using AND
Author       : Emil Mary Thomas
Date         : 21-12-2026
--------------------------------------------------
*/

SELECT student_id, student_name, department_id, cgpa 
FROM student 
WHERE cgpa > 7.5 AND department_id = 2;

SELECT student_id, student_name, semester, cgpa 
FROM student 
WHERE cgpa > 8.0 AND semester = 2;

SELECT student_id, student_name, city, cgpa 
FROM student 
WHERE city = 'Kottayam' AND cgpa > 7.0;

SELECT RegistrationID, StudentID, ProgramID, Status, Score 
FROM Registrations 
WHERE Status = 'Completed' AND Score > 70;

SELECT RegistrationID, StudentID, ProgramID, Status, Score 
FROM Registrations 
WHERE Status = 'Completed' AND Score > 70;