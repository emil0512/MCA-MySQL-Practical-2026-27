/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : Placement Officer's Report
Author       : Emil Mary Thomas
Date         : 21-12-2026
--------------------------------------------------
*/

SELECT student_id, student_name, department_id, cgpa, city
FROM student
WHERE department_id IN (2, 3);

SELECT student_id, student_name, department_id, cgpa
FROM student
WHERE cgpa > 8.0;

SELECT student_id, student_name, department_id, cgpa
FROM student
WHERE cgpa > ALL (
    SELECT cgpa
    FROM student
    WHERE department_id = 1
      AND cgpa IS NOT NULL
);

SELECT student_id, student_name, city, cgpa
FROM student
WHERE city IN ('Kottayam', 'Idukki', 'Ernakulam');

SELECT student_id, student_name, cgpa
FROM student
WHERE student_name LIKE 'A%'
  AND cgpa > 7.0;

SELECT student_id, student_name, city, cgpa
FROM student
WHERE cgpa BETWEEN 7.0 AND 9.0
  AND city != 'Mumbai';

SELECT s.student_id, s.student_name, r.ProgramID, r.Status, r.Score
FROM student s
JOIN Registrations r ON s.student_id = r.StudentID
WHERE r.Status = 'Completed'
  AND r.Score > 75;

SELECT s.student_id, s.student_name, r.RegistrationID, r.ProgramID, r.Status
FROM student s
JOIN Registrations r ON s.student_id = r.StudentID
WHERE r.Score IS NULL;

SELECT ProgramID, ProgramName, Fee AS Original_Fee,
       Fee * 0.90 AS Fee_After_10_Percent_Discount
FROM TrainingPrograms;

INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT student_id, student_name, department_id, cgpa
FROM student
WHERE cgpa >= 8.0
  AND student_id NOT IN (SELECT StudentID FROM ScholarshipStudents);

UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 501
  AND Score > 80;

DELETE FROM Registrations
WHERE Status = 'Cancelled';

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 501;

-- Verify before committing (optional)
SELECT ProgramID, ProgramName, Fee FROM TrainingPrograms WHERE ProgramID = 501;

COMMIT;

-- Verify after committing
SELECT ProgramID, ProgramName, Fee FROM TrainingPrograms WHERE ProgramID = 501;

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 999999
WHERE ProgramID = 503;

-- Shows the incorrect value temporarily
SELECT ProgramID, ProgramName, Fee FROM TrainingPrograms WHERE ProgramID = 503;

-- Undo the change
ROLLBACK;

-- Verify the original fee is restored
SELECT ProgramID, ProgramName, Fee FROM TrainingPrograms WHERE ProgramID = 503;