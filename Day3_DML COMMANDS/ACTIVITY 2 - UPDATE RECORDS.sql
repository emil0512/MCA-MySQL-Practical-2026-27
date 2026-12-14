/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 2 - UPDATE EXISTING RECORDS
Author       : Emil Mary Thomas
Date         : 14-12-2026
--------------------------------------------------
*/
UPDATE student 
SET city = 'Pune' 
WHERE student_id = 101;

UPDATE student 
SET cgpa = 7.5 
WHERE student_id = 105;

UPDATE TrainingPrograms 
SET Fee = Fee * 1.10 
WHERE ProgramID = 502;

UPDATE Registrations 
SET Status = 'Completed' 
WHERE RegistrationID = 4;

UPDATE Registrations 
SET Score = Score + 5 
WHERE ProgramID = 501 AND Score IS NOT NULL;