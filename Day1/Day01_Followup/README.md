# Day 01 – SQL Follow-up Session

## Overview
This session covers basic and intermediate SQL operations using MySQL. It includes inserting records, modifying data, altering table structures, filtering, sorting, aggregation, and grouping.

## Topics Covered

### 1. Inserting Data
- Insert course details into the `course` table.
- Insert department details into the `department` table.
- Insert student details into the `student` table.

### 2. Modifying Data (UPDATE)
- Update a student's department.
- Increase all course fees by 10%.

### 3. Deleting Data (DELETE)
- Delete a student record using the student's name.

### 4. Altering Table Structure (ALTER TABLE)
- Add a `phone_number` column to the student table.
- Modify `student_name` from `VARCHAR(60)` to `VARCHAR(100)`.
- Drop the `building` column from the department table.

### 5. Querying Data
- Filter students using `WHERE` and `AND`.
- Search email addresses using `LIKE`.
- Sort students by admission date using `ORDER BY DESC`.

### 6. Aggregate Functions
- `COUNT()` – Count the total number of students.
- `AVG()` – Calculate the average age of students.

### 7. Grouping Data
- Use `GROUP BY` to count students in each department.

## Technologies Used
- MySQL
- MySQL Workbench
- SQL

## How to Run
1. Open MySQL Workbench.
2. Connect to your MySQL database.
3. Select the database containing the `student`, `department`, and `course` tables.
4. Open `Day01_Followup_session.sql`.
5. Execute the SQL statements.

## File Structure
```text
Day01_Followup_session/
│
├── Day01_Followup_session.sql
└── README.md
```

## Learning Outcome
Practised SQL commands for database manipulation, table modification, data retrieval, aggregate functions, and grouping.

---
**Session:** Day 01 – Follow-up Session  
**Database:** College Management Database