/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : Create tables
Author       : Emil Mary Thomas
Date         : 14-12-2026
--------------------------------------------------
*/
use college_db;
ALTER TABLE student ADD COLUMN gender VARCHAR(10);
ALTER TABLE student ADD COLUMN semester INT;
ALTER TABLE student ADD COLUMN cgpa DECIMAL(4,2);
ALTER TABLE student ADD COLUMN city VARCHAR(50);

-- 1. TrainingPrograms Table
CREATE TABLE TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2),
    Duration INT 
);

-- 2. Registrations Table 
CREATE TABLE Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(20), 
    Score DECIMAL(5,2),
    FOREIGN KEY (StudentID) REFERENCES student(student_id),
    FOREIGN KEY (ProgramID) REFERENCES TrainingPrograms(ProgramID)
);

-- 3. ScholarshipStudents Table
CREATE TABLE ScholarshipStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department INT, 
    CGPA DECIMAL(4,2)
);