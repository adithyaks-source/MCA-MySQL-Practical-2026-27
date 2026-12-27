# Day 14 – Activity 14: Using LIKE

## Objective
To search and retrieve records based on partial text patterns using the SQL LIKE operator.

## Database Name
`StudentManagement`

## Tables Used
1. Students
2. TrainingPrograms

## SQL Concepts Used
- SELECT
- FROM
- WHERE
- LIKE
- Wildcard Characters (% and _)
- Pattern Matching

## Operations Performed

1. Displayed students whose names begin with the letter 'A'.
2. Displayed students whose names end with the letter 'a'.
3. Displayed students whose names contain the letter sequence 'an'.
4. Displayed students whose names have 'a' as the second character.
5. Displayed training programmes whose names contain the word 'Java'.
6. Displayed students whose names contain exactly five characters.

## SQL Queries

### Q1. Names Beginning with A

```sql
SELECT *
FROM Students
WHERE StudentName LIKE 'A%';
```

### Q2. Names Ending with a

```sql
SELECT *
FROM Students
WHERE StudentName LIKE '%a';
```

### Q3. Names Containing 'an'

```sql
SELECT *
FROM Students
WHERE StudentName LIKE '%an%';
```

### Q4. Names Having 'a' as the Second Character

```sql
SELECT *
FROM Students
WHERE StudentName LIKE '_a%';
```

### Q5. Programme Names Containing Java

```sql
SELECT *
FROM TrainingPrograms
WHERE ProgramName LIKE '%Java%';
```

### Q6. Names Containing Exactly Five Characters

```sql
SELECT *
FROM Students
WHERE StudentName LIKE '_____';
```

## Description

- Used SELECT to retrieve records from database tables.
- Used WHERE to specify search conditions.
- Applied LIKE for pattern matching.
- Used the percentage (%) wildcard to match any number of characters.
- Used the underscore (_) wildcard to match exactly one character.
- Retrieved student and programme records based on partial text patterns.
- Executed and verified queries using MySQL Workbench.


## Result

Successfully executed SQL queries using the LIKE operator and wildcard characters to retrieve records based on different text patterns from the Student Management database.