# Day 10 – Activity 10: Conditional Restrictions – Comparison Operators

## Objective
To retrieve records from database tables based on specified conditions using SQL comparison operators.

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
- Greater than (>)
- Less than (<)
- Equal to (=)
- Not equal to (<>)
- Greater than or equal to (>=)
- Less than or equal to (<=)

## Operations Performed

1. Displayed students whose CGPA is greater than 8.0.
2. Displayed students whose CGPA is less than 6.0.
3. Displayed students whose CGPA is equal to 8.5.
4. Displayed students whose CGPA is not equal to 7.0.
5. Displayed students whose CGPA is greater than or equal to 7.0.
6. Displayed students whose CGPA is less than or equal to 6.5.
7. Displayed training programmes whose fees are greater than ₹5,000.
8. Displayed registrations where the score is less than 50.

## SQL Queries

### Q1. CGPA Greater Than 8.0

```sql
SELECT *
FROM Students
WHERE CGPA > 8.0;
```

### Q2. CGPA Less Than 6.0

```sql
SELECT *
FROM Students
WHERE CGPA < 6.0;
```

### Q3. CGPA Equal To 8.5

```sql
SELECT *
FROM Students
WHERE CGPA = 8.5;
```

### Q4. CGPA Not Equal To 7.0

```sql
SELECT *
FROM Students
WHERE CGPA <> 7.0;
```

### Q5. CGPA Greater Than or Equal To 7.0

```sql
SELECT *
FROM Students
WHERE CGPA >= 7.0;
```

### Q6. CGPA Less Than or Equal To 6.5

```sql
SELECT *
FROM Students
WHERE CGPA <= 6.5;
```

### Q7. Programme Fees Greater Than ₹5,000

```sql
SELECT *
FROM TrainingPrograms
WHERE Fee > 5000;
```

### Q8. Registration Scores Less Than 50

```sql
SELECT *
FROM Registrations
WHERE Score < 50;
```

## Description

- Used SELECT to retrieve records from database tables.
- Used WHERE to apply conditions.
- Applied comparison operators to compare CGPA, programme fees and registration scores.
- Retrieved records based on specified conditions.
- Verified query results using MySQL Workbench.

## Screenshots

The `screenshots` folder contains screenshots of:

1. CGPA greater than 8.0.
2. CGPA less than 6.0.
3. CGPA equal to 8.5.
4. CGPA not equal to 7.0.
5. CGPA greater than or equal to 7.0.
6. CGPA less than or equal to 6.5.
7. Programme fees greater than ₹5,000.
8. Registration scores less than 50.

## Result

Successfully executed SQL queries using comparison operators to retrieve records based on specified conditions from the Student Management database.