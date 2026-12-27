# Day 03 – Activity 03: Deleting Records

## Objective
To delete existing records from the Student Management database using SQL DELETE statements and understand referential integrity constraints.

## Database Name
`StudentManagement`

## Tables Used
1. Students
2. Registrations

## SQL Concepts Used
- DELETE FROM
- WHERE
- SELECT
- Referential Integrity
- PRIMARY KEY
- FOREIGN KEY

## Operations Performed

1. Deleted a registration using its RegistrationID.
2. Deleted all cancelled registrations.
3. Deleted registrations belonging to a particular training programme.
4. Verified that the intended records were deleted.
5. Attempted to delete a student who had associated registrations to observe referential integrity constraints.

## Description

- Used DELETE FROM to remove records from tables.
- Used WHERE conditions to identify specific records.
- Deleted individual and multiple records.
- Used SELECT statements to verify deleted records.
- Tested foreign key constraints while deleting a parent record.
- Observed how referential integrity protects relationships between tables.

## Screenshots

The `screenshots` folder contains screenshots of:
1. Deleting a registration using RegistrationID.
2. Deleting cancelled registrations.
3. Deleting registrations of a particular programme.
4. Verifying deleted records.
5. Testing referential integrity.

## Result

Successfully performed DELETE operations in MySQL Workbench, verified the deleted records, and studied the effect of referential integrity constraints on parent-child table relationships.