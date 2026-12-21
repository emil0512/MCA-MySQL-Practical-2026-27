/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 17 - Using OR
Author       : Emil Mary Thomas
Date         : 21-12-2026
--------------------------------------------------
*/
SELECT student_id, student_name, department_id, cgpa 
FROM student 
WHERE department_id = 2 OR department_id = 3;

SELECT student_id, student_name, city, cgpa 
FROM student 
WHERE city = 'Kottayam' OR city = 'Idukki';

SELECT student_id, student_name, cgpa, semester 
FROM student 
WHERE cgpa > 8.5 OR semester = 4;

SELECT RegistrationID, StudentID, ProgramID, RegistrationDate, Status 
FROM Registrations 
WHERE Status = 'Registered' OR Status = 'Completed';