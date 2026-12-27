# Day 13 – Activity 13: Using ALL with a Subquery

## Objective
To retrieve records by comparing a value against all values returned by a subquery using the SQL ALL operator.

## Database Name
`StudentManagement`

## Tables Used
1. Students
2. Registrations
3. TrainingPrograms

## SQL Concepts Used
- SELECT
- FROM
- WHERE
- ALL
- Subqueries
- Comparison Operators
- Nested Queries

## Operations Performed

1. Displayed students whose CGPA is greater than all CGPAs of students belonging to the Commerce department.
2. Displayed registrations whose scores are greater than all scores obtained by students in Python Programming.
3. Displayed training programmes whose fees are greater than all fees of programmes conducted by John Mathew.

## SQL Queries

### Q1. Students with CGPA Greater Than ALL Commerce Students

```sql
SELECT *
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'Commerce'
);
```

### Q2. Registrations with Scores Greater Than ALL Scores in ProgramID 1

```sql
SELECT *
FROM Registrations
WHERE Score > ALL (
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 1
);
```

### Q3. Programme Fees Greater Than ALL Fees of John Mathew

```sql
SELECT *
FROM TrainingPrograms
WHERE Fee > ALL (
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'John Mathew'
);
```

## Description

- Used SELECT to retrieve records from database tables.
- Used subqueries to retrieve values for comparison.
- Applied the ALL operator to compare values against every value returned by a subquery.
- Used the greater than (>) comparison operator.
- Executed nested queries using MySQL Workbench.
- Verified the query results.

## Screenshots

The `screenshots` folder contains screenshots of:

1. Students with CGPA greater than all Commerce students.
2. Registrations with scores greater than all scores in the selected training programme.
3. Training programmes with fees greater than all fees charged by the selected trainer.

## Result

Successfully executed SQL queries using the ALL operator with subqueries to compare values against all records returned by an inner query in the Student Management database.