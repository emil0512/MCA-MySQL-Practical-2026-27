/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 15 - Using IS NULL and IS NOT NULL
Author       : Emil Mary Thomas
Date         : 21-12-2026
--------------------------------------------------
*/
USE college_db;

UPDATE student SET city = NULL, cgpa = NULL WHERE student_id = 107;
UPDATE student SET city = NULL WHERE student_id = 109;

SELECT student_id, student_name, city, cgpa 
FROM student 
WHERE city IS NULL;

SELECT student_id, student_name, city, cgpa 
FROM student 
WHERE city IS NOT NULL;

SELECT RegistrationID, StudentID, ProgramID, Status, Score 
FROM Registrations 
WHERE Score IS NULL;

SELECT RegistrationID, StudentID, ProgramID, Status, Score 
FROM Registrations 
WHERE Score IS NOT NULL;

SELECT student_id, student_name, department_id, cgpa 
FROM student 
WHERE cgpa IS NULL;