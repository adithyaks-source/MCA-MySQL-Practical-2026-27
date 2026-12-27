# Day 12 – Activity 12: Using IN

## Objective
To retrieve records that match any value from a specified list using the SQL IN operator.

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
- IN
- Multiple Value Filtering
- Conditional Selection

## Operations Performed

1. Displayed students belonging to the MCA, MBA or BCA departments.
2. Displayed students from Kottayam, Idukki or Ernakulam.
3. Displayed registrations whose status is either Registered or Completed.
4. Displayed training programmes conducted by John Mathew or Anu Joseph.
5. Displayed students belonging to Semester 2, 3 or 4.

## SQL Queries

### Q1. Students from MCA, MBA or BCA

```sql
SELECT *
FROM Students
WHERE Department IN ('MCA', 'MBA', 'BCA');
```

### Q2. Students from Selected Cities

```sql
SELECT *
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');
```

### Q3. Registrations with Selected Statuses

```sql
SELECT *
FROM Registrations
WHERE Status IN ('Registered', 'Completed');
```

### Q4. Training Programmes by Selected Trainers

```sql
SELECT *
FROM TrainingPrograms
WHERE Trainer IN ('John Mathew', 'Anu Joseph');
```

### Q5. Students from Semester 2, 3 or 4

```sql
SELECT *
FROM Students
WHERE Semester IN (2, 3, 4);
```

## Description

- Used SELECT to retrieve records from database tables.
- Used WHERE to specify filtering conditions.
- Applied IN to check multiple values in a single condition.
- Retrieved students based on departments, cities and semesters.
- Filtered registrations based on their status.
- Retrieved training programmes based on trainer names.
- Executed and verified queries using MySQL Workbench.

## Screenshots

The `screenshots` folder contains screenshots of:

1. Students from MCA, MBA or BCA.
3. Registrations with Registered or Completed status.
4. Training programmes by selected trainers.
5. Students from Semester 2, 3 or 4.

## Result

Successfully executed SQL queries using the IN operator to retrieve records matching multiple specified values from the Student Management database.