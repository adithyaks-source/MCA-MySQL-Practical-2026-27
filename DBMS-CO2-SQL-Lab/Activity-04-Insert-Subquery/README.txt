# Day 04 – Activity 04: Inserting Records Using a Subquery

## Objective
To insert eligible student records from the Students table into the ScholarshipStudents table using a subquery.

## Database Name
`StudentManagement`

## Tables Used
1. Students
2. ScholarshipStudents

## Eligibility Criteria
Students with a CGPA greater than or equal to 8.0 are eligible for scholarship consideration.

## SQL Concepts Used
- INSERT INTO
- SELECT
- Subqueries
- WHERE
- UPDATE
- NOT EXISTS
- Conditional Selection

## Operations Performed

1. Inserted all eligible students into ScholarshipStudents using INSERT INTO ... SELECT.
2. Displayed all records in ScholarshipStudents.
3. Updated the CGPA of one student in the Students table to make the student eligible.
4. Executed another INSERT statement using a subquery to add newly eligible students without duplicating existing records.
5. Verified the final scholarship records.

## Description

- Retrieved eligible student details from the Students table.
- Used the WHERE condition to select students with CGPA >= 8.0.
- Inserted the selected records into ScholarshipStudents.
- Updated a student's CGPA to satisfy the eligibility condition.
- Used NOT EXISTS to prevent duplicate student records.
- Used SELECT statements to verify the inserted records.

## Screenshots

The `screenshots` folder contains screenshots of:
1. Initial scholarship records inserted using a subquery.
2. Updated CGPA of the newly eligible student.
3. Final scholarship records.

## Result

Successfully inserted eligible student records into the ScholarshipStudents table using subqueries and verified the final records in MySQL Workbench.