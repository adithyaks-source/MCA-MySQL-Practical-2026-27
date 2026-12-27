# Day 09 – Activity 09: Using DISTINCT

## Objective
To retrieve unique values from database tables by eliminating duplicate records using the DISTINCT keyword.

## Database Name
`StudentManagement`

## Tables Used
1. Students
2. Registrations
3. TrainingPrograms

## SQL Concepts Used
- SELECT
- DISTINCT
- FROM
- JOIN
- ON
- Unique Values
- Column Selection

## Operations Performed

1. Displayed different departments represented in the Students table.
2. Displayed different cities from which students come.
3. Displayed different registration statuses.
4. Displayed different semesters represented in the Students table.
5. Displayed unique combinations of Department and City.
6. Displayed different training programmes for which students have registered.

## SQL Queries

### Q1. Display Different Departments

```sql
SELECT DISTINCT Department
FROM Students;
```

### Q2. Display Different Cities

```sql
SELECT DISTINCT City
FROM Students;
```

### Q3. Display Different Registration Statuses

```sql
SELECT DISTINCT Status
FROM Registrations;
```

### Q4. Display Different Semesters

```sql
SELECT DISTINCT Semester
FROM Students;
```

### Q5. Display Unique Department and City Combinations

```sql
SELECT DISTINCT Department, City
FROM Students;
```

### Q6. Display Different Registered Training Programmes

```sql
SELECT DISTINCT TrainingPrograms.ProgramName
FROM Registrations
JOIN TrainingPrograms
ON Registrations.ProgramID = TrainingPrograms.ProgramID;
```

## Description

- Used SELECT to retrieve records from database tables.
- Used DISTINCT to eliminate duplicate values.
- Retrieved unique departments, cities, statuses and semesters.
- Used DISTINCT with multiple columns to retrieve unique combinations.
- Used JOIN to combine Registrations and TrainingPrograms tables.
- Verified all query results using MySQL Workbench.

## Screenshots

The `screenshots` folder contains screenshots of:

1. Different departments.
2. Different cities.
3. Different registration statuses.
4. Different semesters.
5. Unique Department and City combinations.
6. Different registered training programmes.

## Result

Successfully executed SQL queries using the DISTINCT keyword to retrieve unique records and combinations from the Student Management database.