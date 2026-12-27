# Day 08 – Activity 08: Arithmetic Operators in SQL

## Objective
To perform mathematical calculations on database records using SQL arithmetic operators.

## Database Name
`StudentManagement`

## Tables Used
1. TrainingPrograms
2. Students
3. Registrations

## SQL Concepts Used
- SELECT
- FROM
- Addition (+)
- Subtraction (-)
- Multiplication (*)
- Division (/)
- Column Aliases (AS)

## Operations Performed

1. Displayed programme fees with an additional ₹500 administrative charge.
2. Calculated programme fees after a 10% increase.
3. Calculated programme fees after a 15% discount.
4. Displayed student CGPA multiplied by 10.
5. Calculated the difference between each student's CGPA and 8.0.
6. Displayed registration scores with 5 bonus marks.
7. Calculated the remaining programme fee after deducting ₹1,000.

## SQL Queries

### Q1. Add ₹500 Administrative Charge

```sql
SELECT
    ProgramName,
    Fee,
    Fee + 500 AS RevisedFee
FROM TrainingPrograms;
```

### Q2. Increase Programme Fee by 10%

```sql
SELECT
    ProgramName,
    Fee,
    Fee * 1.10 AS IncreasedFee
FROM TrainingPrograms;
```

### Q3. Provide 15% Discount

```sql
SELECT
    ProgramName,
    Fee,
    Fee * 0.85 AS DiscountedFee
FROM TrainingPrograms;
```

### Q4. Multiply Student CGPA by 10

```sql
SELECT
    StudentName,
    CGPA,
    CGPA * 10 AS PercentageEquivalent
FROM Students;
```

### Q5. Calculate CGPA Difference

```sql
SELECT
    StudentName,
    CGPA,
    CGPA - 8.0 AS CGPADifference
FROM Students;
```

### Q6. Add 5 Bonus Marks

```sql
SELECT
    RegistrationID,
    StudentID,
    Score,
    Score + 5 AS BonusScore
FROM Registrations;
```

### Q7. Deduct ₹1,000 Advance Payment

```sql
SELECT
    ProgramName,
    Fee,
    Fee - 1000 AS RemainingFee
FROM TrainingPrograms;
```

## Description

- Used SELECT statements to retrieve database records.
- Applied addition to calculate revised programme fees.
- Used multiplication to calculate increased fees and percentage-equivalent values.
- Applied subtraction to calculate discounts and remaining fees.
- Used arithmetic expressions to calculate student performance indicators.
- Used AS to assign meaningful aliases to calculated columns.
- Verified the results using MySQL Workbench.

## Screenshots

The `screenshots` folder contains screenshots of:
1. Administrative charge calculation.
2. 10% fee increase.
3. 15% discount calculation.
4. CGPA multiplied by 10.
5. CGPA difference calculation.
6. Bonus score calculation.
7. Remaining fee calculation.

## Result

Successfully performed arithmetic calculations using SQL operators in MySQL Workbench. Retrieved calculated values without modifying the original database records.