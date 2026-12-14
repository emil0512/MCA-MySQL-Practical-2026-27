/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 3 - DELETE RECORDS
Author       : Emil Mary Thomas
Date         : 14-12-2026
--------------------------------------------------
*/
DELETE FROM Registrations 
WHERE RegistrationID = 1;
SELECT * FROM registrations;

DELETE FROM Registrations 
WHERE Status = 'Cancelled';

DELETE FROM Registrations 
WHERE ProgramID = 503;

SELECT * FROM Registrations WHERE RegistrationID = 1;

SELECT * FROM Registrations WHERE Status = 'Cancelled';

SELECT * FROM Registrations WHERE ProgramID = 503;

SELECT * FROM Registrations;

DELETE FROM student 
WHERE student_id = 102;
