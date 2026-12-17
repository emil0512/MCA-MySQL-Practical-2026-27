/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 11 - Using BETWEEN
Author       : Emil Mary Thomas
Date         : 17-12-2026
--------------------------------------------------
*/
use college_db;
SELECT student_id, student_name, cgpa 
FROM student 
WHERE cgpa BETWEEN 7.0 AND 8.5;

SELECT student_id, student_name, cgpa 
FROM student 
WHERE cgpa BETWEEN 6.0 AND 7.5;

SELECT ProgramID, ProgramName, Fee 
FROM TrainingPrograms 
WHERE Fee BETWEEN 3000 AND 8000;

SELECT RegistrationID, StudentID, ProgramID, Score, Status 
FROM Registrations 
WHERE Score BETWEEN 60 AND 80;

SELECT student_id, student_name, semester 
FROM student 
WHERE semester BETWEEN 2 AND 4;