**CREATE TABLES**

![01_STUDENTTABLE](Screenshots/01_STUDENTTABLE.png)
![01_CREATEOTHERTABLES](Screenshots/01_CREATEOTHERTABLES.png)

**Inserting records into tables**

1.	Insert details of at least 10 students into the Students table.
![ACTIVITY1-INSERT_STUDENTS](Screenshots/ACTIVITY1-INSERT_STUDENTS.png)

2.	Insert details of at least 4 training programmes into the TrainingPrograms table.
![ACTIVITY1-INSERT_TRAININGPROGRAMS](Screenshots/ACTIVITY1-INSERT_TRAININGPROGRAMS.png)

3.	Insert at least 12 student registrations into the Registrations table.
![ACTIVITY1-INSERT_REGISTRATIONS](Screenshots/ACTIVITY1-INSERT_REGISTRATIONS.png)

4.	Ensure that the inserted records contain different departments, cities, CGPAs, programme fees and registration statuses.
![ACTIVITY1-VERIFY_REGISTRATION](Screenshots/ACTIVITY1-VERIFY_REGISTRATION.png)
![ACTIVITY1-VERIFY_STUDENTTABLES](Screenshots/ACTIVITY1-VERIFY_STUDENTTABLES.png)
![ACTIVITY1-VERIFY_TRAINING](Screenshots/ACTIVITY1-VERIFY_TRAINING.png)

**Update existing records**

1.	Change the city of a student whose StudentID is specified.

![ACTIVITY2-Q1](Screenshots/ACTIVITY2-Q1.png)

2.	Update the CGPA of a particular student.

![ACTIVITY2-Q2](Screenshots/ACTIVITY2-Q2.png)

3.	Increase the fee of a selected training programme by 10%.

![ACTIVITY2-Q3](Screenshots/ACTIVITY2-Q3.png)

4.	Change the status of a student's registration from Registered to Completed.

![ACTIVITY2-Q4](Screenshots/ACTIVITY2-Q4.png)

5.	Update the scores of all students registered for a particular training programme.

![ACTIVITY2-Q5](Screenshots/ACTIVITY2-Q5.png)

6.	Update the status of all registrations belonging to a particular programme.

![ACTIVITY2-Q6](Screenshots/ACTIVITY2-Q6.png)

**Delete records**

1.	Delete a registration using its RegistrationID.

![ACTIVITY3-Q1](Screenshots/ACTIVITY3-Q1.png)

2.	Delete all cancelled registrations.

![ACTIVITY3-Q2](Screenshots/ACTIVITY3-Q2.png)

3.	Delete registrations belonging to a particular training programme.

![ACTIVITY3-Q3](Screenshots/ACTIVITY3-Q3.png)

4.	Verify that the intended records have been deleted.

![ACTIVITY3-Q4](Screenshots/ACTIVITY3-Q4.png)

5.	Attempt to delete a student who has an associated registration. Observe the effect of referential integrity constraints.

![ACTIVITY3-Q5](Screenshots/ACTIVITY3-Q5.png)

**Insert records using subquery**

1.	Insert the details of all eligible students from the Students table into ScholarshipStudents using a subquery.

![ACTIVITY4-Q1](Screenshots/ACTIVITY4-Q1.png)

2.	Display all records in ScholarshipStudents.

![ACTIVITY4-Q2](Screenshots/ACTIVITY4-Q2.png)

3.	Change the CGPA of one student in the original Students table so that the student becomes eligible.

![ACTIVITY4-Q3](Screenshots/ACTIVITY4-Q3.png)

4.	Execute another INSERT statement using a subquery to add newly eligible students.

![ACTIVITY4-Q4](Screenshots/ACTIVITY4-Q4.png)

5.	Verify that the scholarship table contains the expected records.

![ACTIVITY4-Q5](Screenshots/ACTIVITY4-Q5.png)

**Transaction Management**

1.	Display the existing fee of a selected training programme.

![ACTIVITY5-Q1](Screenshots/ACTIVITY5-Q1.png)

2.	Increase the programme fee by 500.

![ACTIVITY5-Q2](Screenshots/ACTIVITY5-Q2.png)

3.	Verify the updated fee.

![ACTIVITY5-Q3](Screenshots/ACTIVITY5-Q3.png)

5.	Close the current transaction and verify that the updated fee remains available.

![ACTIVITY5-Q5](Screenshots/ACTIVITY5-Q5.png)

**Transaction management – ROLLBACK**

1.	Display the current fee of a training programme.

![ACTIVITY6-Q1](Screenshots/ACTIVITY6-Q1.png)

2.	Update the fee to an incorrect amount.

![ACTIVITY6-Q2](Screenshots/ACTIVITY6-Q2.png)

3.	Display the modified fee.

![ACTIVITY6-Q3](Screenshots/ACTIVITY6-Q3.png)

4.	Execute ROLLBACK.

![ACTIVITY6-Q4](Screenshots/ACTIVITY6-Q4.png)

5.	Retrieve the fee again and verify that the original value has been restored.

![ACTIVITY6-Q5](Screenshots/ACTIVITY6-Q5.png)

6.	Perform another update and execute COMMIT to distinguish between the two transaction operations.

![ACTIVITY6-Q5](Screenshots/ACTIVITY6-Q6.png)

**SIMPLE SELECT STATEMENTS**

1.	Display all records from the Students table.

![ACTIVITY7-Q1](Screenshots/ACTIVITY7-Q1.png)

2.	Display all records from the TrainingPrograms table.

![ACTIVITY7-Q2](Screenshots/ACTIVITY7-Q2.png)

3.	Display all records from the Registrations table.

![ACTIVITY7-Q3](Screenshots/ACTIVITY7-Q3.png)

4.	Display only StudentName, Department and CGPA from the Students table.

![ACTIVITY7-Q4](Screenshots/ACTIVITY7-Q4.png)

5.	Display only ProgramName and Fee from the TrainingPrograms table.

![ACTIVITY7-Q5](Screenshots/ACTIVITY7-Q5.png)

6.	Display StudentID, ProgramID and Status from the Registrations table.

![ACTIVITY7-Q6](Screenshots/ACTIVITY7-Q6.png)

7.	Display the names and CGPAs of all students, using meaningful column aliases.

![ACTIVITY7-Q7](Screenshots/ACTIVITY7-Q7.png)

**Arithmetic operators in SQL statements**

1.	Display the programme fee with an additional ₹500 administrative charge.

![ACTIVITY8-Q1](Screenshots/ACTIVITY8-Q1.png)

2.	Display the programme fee after a 10% increase.

![ACTIVITY8-Q2](Screenshots/ACTIVITY8-Q2.png)

3.	Display the programme fee after providing a 15% discount.

![ACTIVITY8-Q3](Screenshots/ACTIVITY8-Q3.png)

4.	Display the CGPA of each student multiplied by 10 as a percentage-equivalent indicator (for practice purposes).

![ACTIVITY8-Q4](Screenshots/ACTIVITY8-Q4.png)

5.	Display each student's CGPA and the difference between the CGPA and 8.0.

![ACTIVITY8-Q5](Screenshots/ACTIVITY8-Q5.png)

6.	Display the registration score increased by 5 bonus marks.

![ACTIVITY8-Q6](Screenshots/ACTIVITY8-Q6.png)

7.	Display the remaining fee after deducting a ₹1,000 advance payment from each programme fee.

![ACTIVITY8-Q7](Screenshots/ACTIVITY8-Q7.png)

**Using DISTINCT**

1.	Display the different departments represented in the Students table.

![ACTIVITY9-Q1](Screenshots/ACTIVITY9-Q1.png)

2.	Display the different cities from which students come.

![ACTIVITY9-Q2](Screenshots/ACTIVITY9-Q2.png)

3.	Display the different registration statuses.

![ACTIVITY9-Q3](Screenshots/ACTIVITY9-Q3.png)

4.	Display the different semesters represented in the Students table.

![ACTIVITY9-Q4](Screenshots/ACTIVITY9-Q4.png)

5.	Display the unique combinations of Department and City.

![ACTIVITY9-Q5](Screenshots/ACTIVITY9-Q5.png)

6.	Display the different training programmes for which students have registered.

![ACTIVITY9-Q6](Screenshots/ACTIVITY9-Q6.png)

**Conditional restrictions – Comparison operators**

1.	Display students whose CGPA is greater than 8.0.

![ACTIVITY10-Q1](Screenshots/ACTIVITY10-Q1.png)

2.	Display students whose CGPA is less than 6.0.

![ACTIVITY10-Q2](Screenshots/ACTIVITY10-Q2.png)

3.	Display students whose CGPA is equal to 8.5.

![ACTIVITY10-Q3](Screenshots/ACTIVITY10-Q3.png)

4.	Display students whose CGPA is not equal to 7.0.

![ACTIVITY10-Q4](Screenshots/ACTIVITY10-Q4.png)

5.	Display students whose CGPA is greater than or equal to 7.0.

![ACTIVITY10-Q5](Screenshots/ACTIVITY10-Q5.png)

6.	Display students whose CGPA is less than or equal to 6.5.

![ACTIVITY10-Q6](Screenshots/ACTIVITY10-Q6.png)

7.	Display training programmes whose fees are greater than ₹5,000.

![ACTIVITY10-Q7](Screenshots/ACTIVITY10-Q7.png)

8.	Display registrations where the score is less than 50.

![ACTIVITY10-Q8](Screenshots/ACTIVITY10-Q8.png)

**Using BETWEEN**

1.	Display students whose CGPA is between 7.0 and 8.5.

![ACTIVITY11-Q1](Screenshots/ACTIVITY11-Q1.png)

2.	Display students whose CGPA is between 6.0 and 7.5.

![ACTIVITY11-Q2](Screenshots/ACTIVITY11-Q2.png)

3.	Display training programmes whose fees are between ₹3,000 and ₹8,000.

![ACTIVITY11-Q3](Screenshots/ACTIVITY11-Q3.png)

4.	Display registrations with scores between 60 and 80.

![ACTIVITY11-Q4](Screenshots/ACTIVITY11-Q4.png)

5.	Display students whose semester is between 2 and 4.

![ACTIVITY11-Q5](Screenshots/ACTIVITY11-Q5.png)

**Using IN**

1.	Display students belonging to the MCA, MBA or BCA departments.

![ACTIVITY12-Q1](Screenshots/ACTIVITY12-Q1.png)

2.	Display students from Kottayam, Idukki or Ernakulam.

![ACTIVITY12-Q2](Screenshots/ACTIVITY12-Q2.png)

3.	Display registrations whose status is either Registered or Completed.

![ACTIVITY12-Q3](Screenshots/ACTIVITY12-Q3.png)

4.	Display training programmes conducted by either of two specified trainers.

![ACTIVITY12-Q4](Screenshots/ACTIVITY12-Q4.png)

5.	Display students belonging to Semester 2, 3 or 4.

![ACTIVITY12-Q5](Screenshots/ACTIVITY12-Q5.png)

**Using ALL with a subquery**

1.	Display students whose CGPA is greater than ALL the CGPAs of students belonging to a specified department.

![ACTIVITY13-Q1](Screenshots/ACTIVITY13-Q1.png)

2.	Display registrations whose score is greater than ALL the scores obtained by students in a specified training programme.

![ACTIVITY13-Q2](Screenshots/ACTIVITY13-Q2.png)

3.	Display training programmes whose fees are greater than ALL the fees of programmes conducted by a particular trainer (assuming the comparison set is non-empty).

![ACTIVITY13-Q3](Screenshots/ACTIVITY13-Q3.png)

**Using LIKE**

1.	Display students whose names begin with the letter 'A'.

![ACTIVITY14-Q1](Screenshots/ACTIVITY14-Q1.png)

2.	Display students whose names end with the letter 'a'.

![ACTIVITY14-Q2](Screenshots/ACTIVITY14-Q2.png)

3.	Display students whose names contain the letter sequence 'an'.

![ACTIVITY14-Q3](Screenshots/ACTIVITY14-Q3.png)

4.	Display students whose names have 'a' as the second character.

![ACTIVITY14-Q4](Screenshots/ACTIVITY14-Q4.png)

5.	Display training programmes whose names contain the word 'Java'.

![ACTIVITY14-Q5](Screenshots/ACTIVITY14-Q5.png)

6.	Display students whose names contain exactly five characters.

![ACTIVITY14-Q6](Screenshots/ACTIVITY14-Q6.png)


**Using IS NULL and IS NOT NULL**

1.	Display students whose City is NULL.

![ACTIVITY15-Q1](Screenshots/ACTIVITY15-Q1.png)

2.	Display students whose City is NOT NULL.

![ACTIVITY15-Q2](Screenshots/ACTIVITY15-Q2.png)

3.	Display registrations whose Score is NULL.

![ACTIVITY15-Q3](Screenshots/ACTIVITY15-Q3.png)

4.	Display registrations whose Score is NOT NULL.

![ACTIVITY15-Q4](Screenshots/ACTIVITY15-Q4.png)

5.	Display students whose CGPA is NULL, if such records exist.

![ACTIVITY15-Q5](Screenshots/ACTIVITY15-Q5.png)


