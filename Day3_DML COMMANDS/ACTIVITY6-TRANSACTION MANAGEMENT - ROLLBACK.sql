/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 6 - Transaction management – ROLLBACK
Author       : Emil Mary Thomas
Date         : 14-12-2026
--------------------------------------------------
*/

SELECT ProgramID, ProgramName, Fee 
FROM TrainingPrograms 
WHERE ProgramID = 503;

-- Start the transaction
START TRANSACTION;

-- Accidentally update to a massive, incorrect fee
UPDATE TrainingPrograms 
SET Fee = 120000.00 
WHERE ProgramID = 503;

SELECT ProgramID, ProgramName, Fee 
FROM TrainingPrograms 
WHERE ProgramID = 503;

ROLLBACK;

SELECT ProgramID, ProgramName, Fee 
FROM TrainingPrograms 
WHERE ProgramID = 503;


-- Start a new transaction
START TRANSACTION;

-- Correctly update the fee
UPDATE TrainingPrograms 
SET Fee = 13200.00 
WHERE ProgramID = 503;

-- Verify it looks correct
SELECT ProgramID, ProgramName, Fee FROM TrainingPrograms WHERE ProgramID = 503;

-- Lock it in permanently
COMMIT;