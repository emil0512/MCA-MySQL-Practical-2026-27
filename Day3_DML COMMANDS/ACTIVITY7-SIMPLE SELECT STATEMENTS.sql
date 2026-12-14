/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 7 - SIMPLE SELECT STATEMENT
Author       : Emil Mary Thomas
Date         : 14-12-2026
--------------------------------------------------
*/
SELECT * FROM student;
SELECT * FROM TrainingPrograms;
SELECT * FROM Registrations;
SELECT student_name, department_id, cgpa 
FROM student;
SELECT ProgramName, Fee 
FROM TrainingPrograms;
SELECT StudentID, ProgramID, Status 
FROM Registrations;
SELECT 
    student_name AS "Student Name", 
    cgpa AS "Cumulative GPA" 
FROM student;