# Day 18 – Activity 18: Using NOT

## Objective
To exclude specific records from database tables using the SQL NOT logical operator.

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
- NOT
- NOT IN
- NOT BETWEEN
- Logical Operators
- Conditional Filtering

## Operations Performed

1. Displayed all students who do not belong to the MCA department.
2. Displayed registrations whose status is not Cancelled.
3. Displayed students whose CGPA is not between 6.0 and 8.0.
4. Displayed students who are not from Kottayam or Idukki.
5. Displayed training programmes whose fees are not between ₹3,000 and ₹8,000.

## SQL Queries

### Q1. Students Who Do NOT Belong to MCA

```sql
SELECT *
FROM Students
WHERE NOT Department = 'MCA';
```

### Q2. Registrations Whose Status Is NOT Cancelled

```sql
SELECT *
FROM Registrations
WHERE NOT Status = 'Cancelled';
```

### Q3. Students Whose CGPA Is NOT Between 6.0 and 8.0

```sql
SELECT *
FROM Students
WHERE CGPA NOT BETWEEN 6.0 AND 8.0;
```

### Q4. Students Who Are NOT from Kottayam or Idukki

```sql
SELECT *
FROM Students
WHERE City NOT IN ('Kottayam', 'Idukki');
```

### Q5. Training Programmes Whose Fees Are NOT Between 3000 and 8000

```sql
SELECT *
FROM TrainingPrograms
WHERE Fee NOT BETWEEN 3000 AND 8000;
```

## Description

- Used SELECT to retrieve records from database tables.
- Used WHERE to specify filtering conditions.
- Applied NOT to reverse specified conditions.
- Used NOT IN to exclude multiple city values.
- Used NOT BETWEEN to exclude a specified range.
- Retrieved records based on department, registration status, CGPA, city and training fees.
- Executed and verified queries using MySQL Workbench.

## Screenshots

The `screenshots` folder contains screenshots of:

1. Students who do not belong to MCA.
2. Registrations whose status is not Cancelled.
3. Students whose CGPA is not between 6.0 and 8.0.
4. Students who are not from Kottayam or Idukki.
5. Training programmes whose fees are not between ₹3,000 and ₹8,000.

## Result

Successfully executed SQL queries using the NOT logical operator, NOT IN and NOT BETWEEN to exclude specific records and retrieve the required results from the Student Management database.