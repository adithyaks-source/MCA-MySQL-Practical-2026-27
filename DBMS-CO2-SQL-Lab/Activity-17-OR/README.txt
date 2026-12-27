# Day 17 – Activity 17: Using OR

## Objective
To retrieve records that satisfy at least one of the specified conditions using the SQL OR logical operator.

## Database Name
`StudentManagement`

## Tables Used
1. Students
2. Registrations

## SQL Concepts Used
- SELECT
- FROM
- WHERE
- OR
- Logical Operators
- Multiple Conditions
- Conditional Filtering

## Operations Performed

1. Displayed students belonging to either the MCA or MBA department.
2. Displayed students from either Kottayam or Idukki.
3. Displayed students whose CGPA is greater than 8.5 or whose semester is 4.
4. Displayed registrations whose status is either Registered or Completed.

## SQL Queries

### Q1. Students Belonging to MCA or MBA

```sql
SELECT *
FROM Students
WHERE Department = 'MCA'
OR Department = 'MBA';
```

### Q2. Students from Kottayam or Idukki

```sql
SELECT *
FROM Students
WHERE City = 'Kottayam'
OR City = 'Idukki';
```

### Q3. CGPA Greater Than 8.5 or Semester Is 4

```sql
SELECT *
FROM Students
WHERE CGPA > 8.5
OR Semester = 4;
```

### Q4. Registrations with Registered or Completed Status

```sql
SELECT *
FROM Registrations
WHERE Status = 'Registered'
OR Status = 'Completed';
```

## Description

- Used SELECT to retrieve records from database tables.
- Used WHERE to specify filtering conditions.
- Applied the OR logical operator to combine multiple conditions.
- Retrieved students based on department, city, CGPA and semester.
- Filtered registrations based on their status.
- Executed and verified queries using MySQL Workbench.

## Screenshots

The `screenshots` folder contains screenshots of:

1. Students belonging to MCA or MBA.
2. Students from Kottayam or Idukki.
3. Students with CGPA greater than 8.5 or Semester 4.
4. Registrations with Registered or Completed status.

## Result

Successfully executed SQL queries using the OR logical operator to retrieve records satisfying at least one specified condition from the Student Management database.