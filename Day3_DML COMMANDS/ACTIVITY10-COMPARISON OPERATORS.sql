/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 10 - Conditional restrictions – Comparison operators
Author       : Emil Mary Thomas
Date         : 15-12-2026
--------------------------------------------------
*/

SELECT student_id, student_name, cgpa 
FROM student 
WHERE cgpa > 8.0;

SELECT student_id, student_name, cgpa 
FROM student 
WHERE cgpa < 6.0;

SELECT student_id, student_name, cgpa 
FROM student 
WHERE cgpa = 8.5;

SELECT student_id, student_name, cgpa 
FROM student 
WHERE cgpa != 7.0;

SELECT student_id, student_name, cgpa 
FROM student 
WHERE cgpa >= 7.0;

SELECT student_id, student_name, cgpa 
FROM student 
WHERE cgpa <= 6.5;

SELECT ProgramID, ProgramName, Fee 
FROM TrainingPrograms 
WHERE Fee > 5000;

SELECT RegistrationID, StudentID, ProgramID, Score, Status 
FROM Registrations 
WHERE Score < 50;