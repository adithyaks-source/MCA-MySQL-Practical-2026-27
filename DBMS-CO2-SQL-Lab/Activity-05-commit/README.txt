# Day 05 – Activity 05: Transaction Management – COMMIT

## Objective
To understand transaction management and permanently save database changes using the COMMIT command.

## Database Name
`StudentManagement`

## Table Used
`TrainingPrograms`

## SQL Concepts Used
- START TRANSACTION
- UPDATE
- SET
- WHERE
- SELECT
- COMMIT
- Transaction Management

## Operations Performed

1. Displayed the existing fee of a selected training programme.
2. Started a new transaction.
3. Increased the selected programme fee by 500.
4. Verified the updated fee before committing.
5. Executed COMMIT to permanently save the changes.
6. Verified that the updated fee remained available after COMMIT.

## Description

- Used SELECT to display the existing programme fee.
- Used START TRANSACTION to begin a transaction.
- Used UPDATE to increase the programme fee by 500.
- Used COMMIT to permanently save the changes.
- Used SELECT statements to verify the updated fee.

## Screenshots

The `screenshots` folder contains screenshots of:
1. Existing training programme fee.
2. Final fee verification after COMMIT.

## Result

Successfully performed transaction management using COMMIT in MySQL Workbench and verified that the updated programme fee was permanently saved.