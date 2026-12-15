/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 8 - Arithmetic operators in SQL statements
Author       : Emil Mary Thomas
Date         : 15-12-2026
--------------------------------------------------
*/
use college_db;
SELECT 
    ProgramID,
    ProgramName, 
    Fee AS Original_Fee,
    Fee + 500 AS Fee_With_Admin_Charge
FROM TrainingPrograms;

SELECT 
    ProgramID,
    ProgramName, 
    Fee AS Original_Fee,
    Fee + (Fee * 0.10) AS Fee_After_10_Percent_Increase
FROM TrainingPrograms;

SELECT 
    ProgramID,
    ProgramName, 
    Fee AS Original_Fee,
    Fee - (Fee * 0.15) AS Fee_After_15_Percent_Discount
FROM TrainingPrograms;

SELECT 
    student_id,
    student_name, 
    cgpa AS Original_CGPA,
    cgpa * 10 AS Percentage_Equivalent
FROM student;

SELECT 
    student_id,
    student_name, 
    cgpa,
    cgpa - 8.0 AS Difference_From_8
FROM student;

SELECT 
    RegistrationID,
    StudentID,
    ProgramID,
    Score AS Original_Score,
    Score + 5 AS Score_With_Bonus
FROM Registrations;

SELECT 
    ProgramID,
    ProgramName, 
    Fee AS Original_Fee,
    Fee - 1000 AS Remaining_Fee_After_Advance
FROM TrainingPrograms;