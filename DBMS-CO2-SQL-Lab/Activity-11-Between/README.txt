# Day 11 – Activity 11: Using BETWEEN

## Objective
To retrieve records within a specified range using the SQL BETWEEN operator.

## Database Name
`StudentManagement`

## Tables Used
1. Students
2. TrainingPrograms
3. Registrations

## SQL Concepts Used
- SELECT
- FROM
- WHERE
- BETWEEN
- AND
- Range-based filtering
- Boundary values

## Operations Performed

1. Displayed students whose CGPA is between 7.0 and 8.5.
2. Displayed students whose CGPA is between 6.0 and 7.5.
3. Displayed training programmes whose fees are between ₹3,000 and ₹8,000.
4. Displayed registrations with scores between 60 and 80.
5. Displayed students whose semester is between 2 and 4.

## SQL Queries

### Q1. CGPA Between 7.0 and 8.5

```sql
SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 8.5;
```

### Q2. CGPA Between 6.0 and 7.5

```sql
SELECT *
FROM Students
WHERE CGPA BETWEEN 6.0 AND 7.5;
```

### Q3. Programme Fees Between ₹3,000 and ₹8,000

```sql
SELECT *
FROM TrainingPrograms
WHERE Fee BETWEEN 3000 AND 8000;
```

### Q4. Registration Scores Between 60 and 80

```sql
SELECT *
FROM Registrations
WHERE Score BETWEEN 60 AND 80;
```

### Q5. Semester Between 2 and 4

```sql
SELECT *
FROM Students
WHERE Semester BETWEEN 2 AND 4;
```

## Description

- Used SELECT to retrieve records from database tables.
- Used WHERE to specify filtering conditions.
- Applied BETWEEN to retrieve values within a specified range.
- Used AND to define the lower and upper limits.
- Verified that BETWEEN includes both boundary values.
- Executed all queries using MySQL Workbench.

## Screenshots

The `screenshots` folder contains screenshots of:

1. CGPA between 7.0 and 8.5.
2. CGPA between 6.0 and 7.5.
3. Programme fees between ₹3,000 and ₹8,000.
4. Registration scores between 60 and 80.
5. Semester between 2 and 4.

## Result

Successfully executed SQL queries using the BETWEEN operator to retrieve records within specified ranges from the Student Management database. Verified that both boundary values are included in the BETWEEN condition.