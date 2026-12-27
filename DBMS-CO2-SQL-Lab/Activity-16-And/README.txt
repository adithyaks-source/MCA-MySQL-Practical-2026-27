# Day 16 – Activity 16: Using AND

## Objective
To retrieve records that satisfy multiple conditions simultaneously using the SQL AND logical operator.

## Database Name
`StudentManagement`

## Tables Used
1. Students
2. Registrations

## SQL Concepts Used
- SELECT
- FROM
- WHERE
- AND
- Logical Operators
- Multiple Conditions
- Conditional Filtering

## Operations Performed

1. Displayed students whose CGPA is greater than 7.5 and whose department is MCA.
2. Displayed students whose CGPA is greater than 8.0 and who belong to Semester 2.
3. Displayed students from Kottayam whose CGPA is greater than 7.0.
4. Displayed registrations whose status is Completed and whose score is greater than 70.

## SQL Queries

### Q1. CGPA Greater Than 7.5 AND Department Is MCA

```sql
SELECT *
FROM Students
WHERE CGPA > 7.5
AND Department = 'MCA';
```

### Q2. CGPA Greater Than 8.0 AND Semester Is 2

```sql
SELECT *
FROM Students
WHERE CGPA > 8.0
AND Semester = 2;
```

### Q3. Students from Kottayam AND CGPA Greater Than 7.0

```sql
SELECT *
FROM Students
WHERE City = 'Kottayam'
AND CGPA > 7.0;
```

### Q4. Completed Registrations AND Score Greater Than 70

```sql
SELECT *
FROM Registrations
WHERE Status = 'Completed'
AND Score > 70;
```

## Description

- Used SELECT to retrieve records from database tables.
- Used WHERE to specify filtering conditions.
- Applied the AND logical operator to combine multiple conditions.
- Retrieved students based on CGPA, department, semester and city.
- Filtered registrations based on status and score.
- Executed and verified queries using MySQL Workbench.

## Screenshots

The `screenshots` folder contains screenshots of:

1. Students with CGPA greater than 7.5 and Department MCA.
2. Students with CGPA greater than 8.0 and Semester 2.
3. Students from Kottayam with CGPA greater than 7.0.
4. Completed registrations with scores greater than 70.

## Result

Successfully executed SQL queries using the AND logical operator to retrieve records satisfying multiple conditions from the Student Management database.