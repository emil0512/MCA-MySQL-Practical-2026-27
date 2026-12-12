Part A – CREATE INDEX

Q1. Create an index named idx_student_name on the student_name column of the student table. Then run SHOW INDEX FROM student; and identify the Key_name, Column_name, and Non_unique columns in the output. 

![PART A Q1](Screenshots/PART%20A%20Q1.png)

Q2. Create a unique index named idx_course_code on the course_code column of the course table. What error do you get if you try to create it as a non-unique index when duplicate values already exist? (Test by inserting two courses with the same code first, if permitted.) 

![PART A – Q2](Screenshots/PART%20A%20–%20Q2.png)

Q3. Create a composite index named idx_dept_status on (department_id, status) in the student table. Explain in one sentence why a composite index might be useful for a query such as: SELECT * FROM student WHERE department_id = 1 AND status = 'Active'; Note: indexes matter most on large tables; here we only verify syntax and metadata via SHOW INDEX.

![PART A Q3](Screenshots/PART%20A%20Q3.png)

Q4. Write the statement to drop the index idx_student_name from the student table. Verify it is gone using SHOW INDEX FROM student;. 

![ PART A Q4](Screenshots/PART%20A%20Q4.png)

Part B – ALTER TABLE 

Q6. Add a new column phone VARCHAR(15) to the student table using ALTER TABLE ... ADD COLUMN. Verify with DESCRIBE student;. 

![PART B Q6](Screenshots/PART%20B%20Q6.png)

Q7. Modify the phone column so that it becomes VARCHAR(20) and is placed immediately after email. Use ALTER TABLE ... MODIFY COLUMN ... AFTER email;. Verify the column order with DESCRIBE student;. 

![ PART B Q7](Screenshots/PART%20B%20Q7.png)

Q8. Rename the column phone to mobile_number using ALTER TABLE ... RENAME COLUMN. Verify with DESCRIBE student;. Fallback (MySQL 5.7): ALTER TABLE student CHANGE COLUMN phone mobile_number VARCHAR(20); 

![PART B Q8](Screenshots/PART%20B%20Q8.png)

Q9. Add a CHECK constraint to the student table (after creation) that ensures age <= 60: ALTER TABLE ... ADD CONSTRAINT chk_age_max CHECK (age <= 60); Then test it by attempting to insert a student aged 65 and record the error.

![ PART B Q9_01](Screenshots/PART%20B%20Q9_01.png)
![ PART B Q90_02](Screenshots/PART%20B%20Q9_02.png)

Q10. Add a DEFAULT value to the building column of the department table: ALTER TABLE department ALTER COLUMN building SET DEFAULT 'Main Block'; Test it by inserting a department without specifying building. 

![ PART B Q10](Screenshots/PART%20B%20Q10.png)

Q11. Drop the mobile_number column from the student table using ALTER TABLE ... DROP COLUMN. Verify with DESCRIBE student;. 

![ PART B Q11](Screenshots/PARTB%20Q11.png)

Q12. Rename the table course to course_master using ALTER TABLE ... RENAME TO .... Then rename it back to course. Verify with SHOW TABLES;.

![ PARTB Q12_01](Screenshots/PARTB%20Q12_01.png)
![ PARTB Q12_02](Screenshots/PARTB%20Q12_02.png)

Part C – TRUNCATE TABLE

Q13. Create a copy of the department table: CREATE TABLE department_copy AS SELECT * FROM department; Insert at least three rows into it, then execute TRUNCATE TABLE department_copy; and verify with SELECT COUNT(*) FROM department_copy;. 

![PARTC Q13_01](Screenshots/PARTC%20Q13_01.png)
![PARTC Q13_02](Screenshots/PARTC%20Q13_02.png)
![PARTC Q13_03](Screenshots/PARTC%20Q13_03.png)

Q15. What happens if you try to TRUNCATE a table referenced by a FOREIGN KEY from another table? Test with the department table (referenced by student) and record the exact error (expected: error 1701, "Cannot truncate a table referenced in a foreign key constraint"). Explain how you would work around it safely. 
![PARTC Q15_01](Screenshots/PARTC%20Q15_01.png)
![PARTC Q15_02](Screenshots/PARTC%20Q15_02.png)
![PARTC Q15_03](Screenshots/PARTC%20Q15_03.png)

Part D – DROP TABLE 

Q16. Create a temporary table temp_test (id INT PRIMARY KEY, note VARCHAR(50));. Insert one row, then execute DROP TABLE temp_test;. Verify with SHOW TABLES; that it no longer exists. 

![PARTD Q16](Screenshots/PARTD%20Q16.png)

Q17. Write the statement to drop department_copy only if it exists (DROP TABLE IF EXISTS). Why is IF EXISTS useful in lab scripts that may be re-run? 

![ PARTD Q17](Screenshots/PARTD%20Q17.png)

Part E – Integrated Challenge 

Q19. Using library_db, write a single script that: 
1. Lists all tables. 
2. Displays the structure of book and member. 
3. Creates an index idx_book_title on book(title). 
4. Adds a column publisher VARCHAR(80) to book. 
5. Renames publisher to publisher_name. 
6. Shows the final structure of book.
   
![PART E Q19 SHOW TABLES](Screenshots/PART%20E%20Q19%20SHOW%20TABLES.png)
![PARTE Q19 DESCRIBE BOOK](Screenshots/PARTE%20Q19%20DESCRIBE%20BOOK.png)
![PART E Q19 DESCRIBE MEMBER](Screenshots/PART%20E%20Q19%20DESCRIBE%20MEMBER.png)
![PART E Q19 DESCRIBE BOOK_01](Screenshots/PART%20E%20Q19%20DESCRIBE%20BOOK_01.png)

Q20. Write a script that safely resets the book table for a fresh test run without dropping the table structure: remove all rows, reset the auto-increment counter to 1, and confirm the row count is zero. (Hint: TRUNCATE resets AUTO_INCREMENT automatically — explain why this is preferable to DELETE here.)

![PARTE Q20](Screenshots/PARTE%20Q20.png)

