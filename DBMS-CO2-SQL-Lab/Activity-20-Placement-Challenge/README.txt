# Module 2 – Final SQL Exercise

## Objective
To apply SQL concepts learned in Module 2 by performing data retrieval, filtering, subqueries, joins, insertion, updating, deletion and transaction management operations.

## Database Name
`StudentManagement`

## Tables Used
1. Students
2. TrainingPrograms
3. Registrations
4. ScholarshipStudents

## SQL Concepts Used
- SELECT
- WHERE
- IN
- Comparison Operators
- ALL
- Subqueries
- LIKE
- BETWEEN
- NOT
- JOIN
- IS NULL
- Arithmetic Operators
- INSERT INTO ... SELECT
- UPDATE
- DELETE
- COMMIT
- ROLLBACK
- Transaction Management

## Operations Performed

1. Displayed students belonging to MCA and MBA.
2. Identified students with CGPA above 8.0.
3. Identified students whose CGPA is higher than every student in the BCA department.
4. Displayed students from Kottayam, Idukki and Ernakulam.
5. Displayed students whose names start with A and whose CGPA is above 7.0.
6. Displayed students whose CGPA is between 7.0 and 9.0, excluding students from a specified city.
7. Identified students who completed their training and obtained scores above 75.
8. Identified students who have not yet received their training scores.
9. Calculated training fees after applying a 10% discount.
10. Inserted eligible students into the ScholarshipStudents table using a subquery.
11. Updated the status of selected registrations.
12. Deleted cancelled registrations.
13. Demonstrated a transaction using COMMIT.
14. Demonstrated another transaction using ROLLBACK.

## SQL Queries

### Q1. Display Students Belonging to MCA and MBA

```sql
SELECT *
FROM Students
WHERE Department IN ('MCA', 'MBA');
```

### Q2. Identify Students with CGPA Above 8.0

```sql
SELECT *
FROM Students
WHERE CGPA > 8.0;
```

### Q3. CGPA Higher Than ALL Students in BCA

```sql
SELECT *
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);
```

### Q4. Students from Kottayam, Idukki and Ernakulam

```sql
SELECT *
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');
```

### Q5. Names Starting with A and CGPA Above 7.0

```sql
SELECT *
FROM Students
WHERE StudentName LIKE 'A%'
AND CGPA > 7.0;
```

### Q6. CGPA Between 7.0 and 9.0 Excluding Kottayam

```sql
SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND City <> 'Kottayam';
```

### Q7. Completed Training with Scores Above 75

```sql
SELECT Students.StudentID,
       Students.StudentName,
       Registrations.Status,
       Registrations.Score
FROM Students
JOIN Registrations
ON Students.StudentID = Registrations.StudentID
WHERE Registrations.Status = 'Completed'
AND Registrations.Score > 75;
```

### Q8. Students Who Have Not Received Training Scores

```sql
SELECT Students.StudentID,
       Students.StudentName,
       Registrations.Score
FROM Students
JOIN Registrations
ON Students.StudentID = Registrations.StudentID
WHERE Registrations.Score IS NULL;
```

### Q9. Training Fee After 10% Discount

```sql
SELECT ProgramName,
       Fee,
       Fee * 0.90 AS DiscountedFee
FROM TrainingPrograms;
```

### Q10. Insert Eligible Students into ScholarshipStudents Using a Subquery

```sql
INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT S.StudentID,
       S.StudentName,
       S.Department,
       S.CGPA
FROM Students S
WHERE S.CGPA >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM ScholarshipStudents SS
    WHERE SS.StudentID = S.StudentID
);
```

### Q11. Update the Status of Selected Registrations

```sql
UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 3;
```

### Q12. Delete Cancelled Registrations

```sql
DELETE FROM Registrations
WHERE Status = 'Cancelled';
```

### Q13. Demonstrate Transaction Using COMMIT

```sql
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 1;

SELECT *
FROM TrainingPrograms
WHERE ProgramID = 1;

COMMIT;
```

### Q14. Demonstrate Transaction Using ROLLBACK

```sql
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 1000
WHERE ProgramID = 1;

SELECT *
FROM TrainingPrograms
WHERE ProgramID = 1;

ROLLBACK;

SELECT *
FROM TrainingPrograms
WHERE ProgramID = 1;
```

## Description

- Retrieved student records using SELECT and WHERE statements.
- Applied IN, ALL, LIKE and BETWEEN operators.
- Combined logical and comparison operators.
- Used JOIN to retrieve information from related tables.
- Identified NULL values using IS NULL.
- Performed arithmetic calculations to calculate discounted training fees.
- Inserted eligible student records using a subquery.
- Updated registration records using UPDATE.
- Deleted cancelled registrations using DELETE.
- Demonstrated transaction management using COMMIT and ROLLBACK.
- Executed and verified SQL statements using MySQL Workbench.

## Screenshots

The `screenshots` folder contains screenshots of:

1. Students belonging to MCA and MBA.
2. Students with CGPA above 8.0.
3. Students whose CGPA is higher than all BCA students.
4. Students from selected cities.
5. Students whose names start with A.
6. Students with CGPA between 7.0 and 9.0.
7. Completed training with scores above 75.
8. Students without training scores.
9. Discounted training fees.
10. Eligible scholarship students.

## Result

Successfully completed the Module 2 Final SQL Exercise by applying various SQL commands and concepts, including data retrieval, filtering, subqueries, joins, data manipulation and transaction management using MySQL Workbench.