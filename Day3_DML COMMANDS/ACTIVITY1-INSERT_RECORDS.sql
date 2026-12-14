/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 03 - DML Commands and Basic SELECT Statements 
Topic        : College Training and Placement Management System
Purpose      : ACTIVITY 1 - INSERT RECORDS
Author       : Emil Mary Thomas
Date         : 14-12-2026
--------------------------------------------------
*/
use college_db;
INSERT INTO department (department_id, department_name) VALUES 
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Electronics'),
(4, 'Mechanical');
INSERT INTO student (student_id, student_name, email, age, admission_date, status, department_id, phone_number, gender, semester, cgpa, city) 
VALUES 
(101, 'Aarav Sharma', 'aarav@college.edu', 20, '2022-08-01', 'Active', 1, '9876543210', 'Male', 5, 8.5, 'Mumbai'),
(102, 'Priya Patel', 'priya@college.edu', 19, '2023-08-01', 'Active', 2, '9876543211', 'Female', 3, 9.2, 'Delhi'),
(103, 'Rohan Verma', 'rohan@college.edu', 21, '2021-08-01', 'Active', 1, '9876543212', 'Male', 7, 7.8, 'Bangalore'),
(104, 'Sneha Reddy', 'sneha@college.edu', 20, '2022-08-01', 'Active', 3, '9876543213', 'Female', 5, 8.9, 'Hyderabad'),
(105, 'Karan Singh', 'karan@college.edu', 19, '2023-08-01', 'Active', 4, '9876543214', 'Male', 3, 6.5, 'Mumbai'),
(106, 'Ananya Iyer', 'ananya@college.edu', 22, '2020-08-01', 'Active', 2, '9876543215', 'Female', 8, 9.5, 'Chennai'),
(107, 'Vikram Das', 'vikram@college.edu', 20, '2022-08-01', 'Active', 4, '9876543216', 'Male', 5, 7.2, 'Kolkata'),
(108, 'Meera Nair', 'meera@college.edu', 21, '2021-08-01', 'Active', 3, '9876543217', 'Female', 7, 8.1, 'Delhi'),
(109, 'Rahul Joshi', 'rahul@college.edu', 19, '2023-08-01', 'Active', 1, '9876543218', 'Male', 3, 9.8, 'Pune'),
(110, 'Divya Kapoor', 'divya@college.edu', 20, '2022-08-01', 'Active', 2, '9876543219', 'Female', 5, 8.0, 'Bangalore');


INSERT INTO TrainingPrograms (ProgramID, ProgramName, Trainer, Fee, Duration) 
VALUES 
(501, 'Full Stack Web Development', 'Mr. David John', 15000.00, 120),
(502, 'Data Science & AI', 'Dr. Sarah Khan', 20000.00, 150),
(503, 'Cloud Computing (AWS)', 'Ms. Emily Blunt', 12000.00, 90),
(504, 'Soft Skills & Interview Prep', 'Mr. Rajesh Kumar', 5000.00, 40);

INSERT INTO Registrations (RegistrationID, StudentID, ProgramID, RegistrationDate, Status, Score) 
VALUES 
(1, 101, 501, '2023-09-01', 'Completed', 85.5),
(2, 102, 502, '2023-09-02', 'Completed', 92.0),
(3, 103, 501, '2023-09-05', 'Completed', 78.0),
(4, 104, 503, '2023-09-10', 'Registered', NULL),
(5, 105, 504, '2023-09-12', 'Cancelled', NULL),
(6, 106, 502, '2023-09-15', 'Registered', NULL),
(7, 107, 503, '2023-09-20', 'Completed', 88.0),
(8, 108, 501, '2023-09-22', 'Cancelled', NULL),
(9, 109, 502, '2023-09-25', 'Registered', NULL),
(10, 110, 504, '2023-09-28', 'Completed', 95.0),
(11, 101, 504, '2023-10-01', 'Registered', NULL),
(12, 102, 503, '2023-10-02', 'Cancelled', NULL);

SELECT student_id, student_name, department_id, city, cgpa FROM student;

SELECT * FROM TrainingPrograms;

SELECT 
    r.RegistrationID, 
    s.student_name, 
    tp.ProgramName, 
    r.Status, 
    r.Score
FROM Registrations r
JOIN student s ON r.StudentID = s.student_id
JOIN TrainingPrograms tp ON r.ProgramID = tp.ProgramID;

