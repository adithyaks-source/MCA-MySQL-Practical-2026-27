# Day 19 – Activity 19: Combining Logical Operators

## Objective
To retrieve records by combining multiple logical operators such as AND, OR and NOT with comparison operators and parentheses in SQL.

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
- OR
- NOT
- BETWEEN
- Comparison Operators
- Parentheses
- Operator Precedence

## Operations Performed

1. Displayed MCA students whose CGPA is greater than 8.0 and who are in Semester 2 or Semester 4.
2. Displayed students belonging to MCA or MBA who have a CGPA greater than 7.5.
3. Displayed registrations that are either Completed with a score greater than 70 or Registered with a score greater than 80.
4. Displayed students who are not from Kottayam and have a CGPA greater than 7.0.
5. Displayed students whose CGPA is between 7.0 and 9.0 and who belong to either MCA or MBA.

## SQL Queries

### Q1. MCA Students with CGPA Greater Than 8.0 and Semester 2 or 4

```sql
SELECT *
FROM Students
WHERE Department = 'MCA'
AND CGPA > 8.0
AND (Semester = 2 OR Semester = 4);
```

### Q2. MCA or MBA Students with CGPA Greater Than 7.5

```sql
SELECT *
FROM Students
WHERE (Department = 'MCA' OR Department = 'MBA')
AND CGPA > 7.5;
```

### Q3. Completed with Score Greater Than 70 OR Registered with Score Greater Than 80

```sql
SELECT *
FROM Registrations
WHERE (Status = 'Completed' AND Score > 70)
OR (Status = 'Registered' AND Score > 80);
```

### Q4. Students Not from Kottayam with CGPA Greater Than 7.0

```sql
SELECT *
FROM Students
WHERE NOT City = 'Kottayam'
AND CGPA > 7.0;
```

### Q5. CGPA Between 7.0 and 9.0 and Department MCA or MBA

```sql
SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND (Department = 'MCA' OR Department = 'MBA');
```

## Description

- Used SELECT to retrieve records from database tables.
- Used WHERE to specify filtering conditions.
- Combined AND and OR operators to apply multiple conditions.
- Applied NOT to exclude specific records.
- Used BETWEEN to select values within a specified range.
- Used parentheses to group conditions correctly.
- Practised SQL operator precedence.
- Executed and verified queries using MySQL Workbench.

## Screenshots

The `screenshots` folder contains screenshots of:

1. MCA students with CGPA greater than 8.0 and Semester 2 or 4.
2. MCA or MBA students with CGPA greater than 7.5.
3. Registrations filtered by status and score.
4. Students not from Kottayam with CGPA greater than 7.0.
5. Students with CGPA between 7.0 and 9.0 belonging to MCA or MBA.

## Result

Successfully executed SQL queries by combining AND, OR and NOT logical operators with comparison operators and parentheses to retrieve records based on multiple conditions from the Student Management database.