/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 4 - Inserting records using a subquery
Author       : Emil Mary Thomas
Date         : 14-12-2026
--------------------------------------------------
*/
INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT student_id, student_name, department_id, cgpa
FROM student
WHERE cgpa >= 8.0;

SELECT * FROM ScholarshipStudents;

UPDATE student 
SET cgpa = 8.2 
WHERE student_id = 105;

INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT student_id, student_name, department_id, cgpa
FROM student
WHERE cgpa >= 8.0 
  AND student_id NOT IN (SELECT StudentID FROM ScholarshipStudents);
 
SELECT * FROM ScholarshipStudents;