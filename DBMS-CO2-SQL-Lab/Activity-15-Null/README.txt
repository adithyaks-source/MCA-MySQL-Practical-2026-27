# Day 15 – Activity 15: Using IS NULL and IS NOT NULL

## Objective
To identify records containing missing values and records containing available values using SQL IS NULL and IS NOT NULL operators.

## Database Name
`StudentManagement`

## Tables Used
1. Students
2. Registrations

## SQL Concepts Used
- SELECT
- FROM
- WHERE
- IS NULL
- IS NOT NULL
- NULL Values
- Conditional Selection

## Operations Performed

1. Displayed students whose City is NULL.
2. Displayed students whose City is NOT NULL.
3. Displayed registrations whose Score is NULL.
4. Displayed registrations whose Score is NOT NULL.
5. Displayed students whose CGPA is NULL, if such records exist.

## SQL Queries

### Preparation: Update One Student's City to NULL

```sql
UPDATE Students
SET City = NULL
WHERE StudentID = 1;
```

### Q1. Students Whose City Is NULL

```sql
SELECT *
FROM Students
WHERE City IS NULL;
```

### Q2. Students Whose City Is NOT NULL

```sql
SELECT *
FROM Students
WHERE City IS NOT NULL;
```

### Q3. Registrations Whose Score Is NULL

```sql
SELECT *
FROM Registrations
WHERE Score IS NULL;
```

### Q4. Registrations Whose Score Is NOT NULL

```sql
SELECT *
FROM Registrations
WHERE Score IS NOT NULL;
```

### Q5. Students Whose CGPA Is NULL

```sql
SELECT *
FROM Students
WHERE CGPA IS NULL;
```

## Description

- Used SELECT to retrieve records from database tables.
- Used WHERE to specify filtering conditions.
- Applied IS NULL to identify missing values.
- Applied IS NOT NULL to identify available values.
- Updated a student's City field to NULL for testing purposes.
- Retrieved registrations with missing and available scores.
- Verified the query results using MySQL Workbench.

## Screenshots

The `screenshots` folder contains screenshots of:

1. Students whose City is NULL.
2. Students whose City is NOT NULL.
3. Registrations whose Score is NULL.
4. Registrations whose Score is NOT NULL.
5. Students whose CGPA is NULL.

## Result

Successfully executed SQL queries using IS NULL and IS NOT NULL operators to identify missing and available values in the Student Management database.