/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 12 - Using IN
Author       : Emil Mary Thomas
Date         : 17-12-2026
--------------------------------------------------
*/
SELECT student_id, student_name, department_id, cgpa 
FROM student 
WHERE department_id IN (1, 2, 3);

SELECT student_id, student_name, city, department_id 
FROM student 
WHERE city IN ('Kottayam', 'Idukki', 'Ernakulam');

SELECT RegistrationID, StudentID, ProgramID, RegistrationDate, Status 
FROM Registrations 
WHERE Status IN ('Registered', 'Completed');

SELECT ProgramID, ProgramName, Trainer, Fee 
FROM TrainingPrograms 
WHERE Trainer IN ('Dr. Sarah Khan', 'Mr. Rajesh Kumar');

SELECT student_id, student_name, semester, cgpa 
FROM student 
WHERE semester IN (2, 3, 4);