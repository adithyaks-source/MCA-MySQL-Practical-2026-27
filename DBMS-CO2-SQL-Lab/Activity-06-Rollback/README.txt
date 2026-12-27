# Day 06 – Activity 06: Transaction Management – ROLLBACK

## Objective
To understand transaction management and undo uncommitted database changes using the ROLLBACK command.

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
- ROLLBACK
- COMMIT
- Transaction Management

## Operations Performed

1. Displayed the current fee of a selected training programme.
2. Started a transaction and updated the fee to an incorrect amount.
3. Displayed the modified fee.
4. Executed ROLLBACK to undo the incorrect change.
5. Retrieved the fee again and verified that the original value was restored.
6. Performed another UPDATE operation and executed COMMIT to permanently save the change.

## Description

- Used SELECT to display the original training programme fee.
- Used START TRANSACTION to begin a transaction.
- Used UPDATE to modify the programme fee.
- Used ROLLBACK to cancel uncommitted changes.
- Verified that the original fee was restored.
- Performed another update and used COMMIT to save the changes permanently.
- Compared the working of COMMIT and ROLLBACK.

## Screenshots

The `screenshots` folder contains screenshots of:
1. Original training programme fee.
2. Incorrect fee update.
3. Final UPDATE and COMMIT operation.

## Result

Successfully performed transaction management using ROLLBACK and COMMIT in MySQL Workbench. Verified that ROLLBACK restores the original value of uncommitted changes and COMMIT permanently saves the updated value.