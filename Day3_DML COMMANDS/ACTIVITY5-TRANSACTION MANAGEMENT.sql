/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 5 - Transaction Management
Author       : Emil Mary Thomas
Date         : 14-12-2026
--------------------------------------------------
*/
SELECT ProgramID, ProgramName, Fee 
FROM TrainingPrograms 
WHERE ProgramID = 501;
-- Start the transaction
START TRANSACTION;

-- Increase the fee by 500
UPDATE TrainingPrograms 
SET Fee = Fee + 500 
WHERE ProgramID = 501;

SELECT ProgramID, ProgramName, Fee 
FROM TrainingPrograms 
WHERE ProgramID = 501;

COMMIT;

SELECT ProgramID, ProgramName, Fee 
FROM TrainingPrograms 
WHERE ProgramID = 501;