/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 13 - Using ALL with a subquery
Author       : Emil Mary Thomas
Date         : 17-12-2026
--------------------------------------------------
*/
SELECT student_id, student_name, department_id, cgpa 
FROM student 
WHERE cgpa > ALL (
    SELECT cgpa 
    FROM student 
    WHERE department_id = 1
);

SELECT RegistrationID, StudentID, ProgramID, Score, Status 
FROM Registrations 
WHERE Score > ALL (
    SELECT Score 
    FROM Registrations 
    WHERE ProgramID = 501 
      AND Score IS NOT NULL
);

SELECT ProgramID, ProgramName, Trainer, Fee 
FROM TrainingPrograms 
WHERE Fee > ALL (
    SELECT Fee 
    FROM TrainingPrograms 
    WHERE Trainer = 'Mr. Rajesh Kumar'
);