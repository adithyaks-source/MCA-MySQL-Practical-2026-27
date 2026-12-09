# CityCare Hospital Database

**Course:** MySQL Practical  
**Session:** Day 01 - MySQL Basics  
**Topic:** CityCare Hospital Database Design  
**Author:** Adithya K.S  
**Date:** 09 December 2026

## 1. Project Overview

CityCare Hospital Database is a beginner-level MySQL practical exercise that demonstrates how to design and implement a relational database for a hospital.

The project includes the creation of four related tables, insertion of sample records, retrieval of data, and testing of SQL constraints.

The database manages information about hospital departments, doctors, patients, and appointments while maintaining data integrity through appropriate constraints and relationships.

## 2. Technologies Used

- **Database:** MySQL Community Server 8.x
- **Tool:** MySQL Workbench
- **Language:** SQL

**Compatibility:** The CHECK constraints used in this exercise are enforced by MySQL 8.0.16 and later.

## 3. Database Structure

**Database Name:** `citycare_db`

The database contains four main tables:

| Table | Purpose |
|---|---|
| department | Stores hospital department names and floor numbers. |
| doctor | Stores doctor details and their department information. |
| patient | Stores patient details, date of birth, phone number, and blood group. |
| appointment | Stores appointment date, time, doctor, patient, and appointment status. |

### Table Relationships

- One department can have multiple doctors.
- One doctor belongs to one department.
- One patient can have multiple appointments.
- One doctor can have multiple appointments.
- Each appointment is associated with one patient and one doctor.

### Relationship Diagram

```text
department
    |
    | 1-to-many
    |
  doctor
    |
    | 1-to-many
    |
appointment
    |
    | many-to-1
    |
  patient
```

### Foreign Key Relationships

- `doctor.department_id` → `department.department_id`
- `appointment.doctor_id` → `doctor.doctor_id`
- `appointment.patient_id` → `patient.patient_id`

## 4. Constraints Demonstrated

The following SQL constraints are implemented in the database:

| Constraint | Applied To | Purpose |
|---|---|---|
| PRIMARY KEY | All four tables | Uniquely identifies each record. |
| AUTO_INCREMENT | ID columns | Automatically generates IDs. |
| NOT NULL | Required columns | Prevents mandatory fields from being empty. |
| UNIQUE | Department name, registration number, email, phone number | Prevents duplicate values. |
| FOREIGN KEY | Doctor and appointment tables | Maintains relationships between tables. |
| CHECK | Patient blood group | Restricts blood groups to permitted values. |
| DEFAULT | Appointment status | Automatically sets the status to Scheduled. |

### Allowed Blood Groups

A+, A-, B+, B-, AB+, AB-, O+, O-

### Default Appointment Status

`Scheduled`

## 5. Sample Data

The SQL script inserts two sample records into each table.

**Departments:**
- Cardiology
- Pediatrics

**Doctors:**
- Dr. Riya
- Dr. Varsha

**Patients:**
- Gopi
- Nanzz

**Appointments:**
- Two appointments are created and linked to the respective doctors and patients.

The appointment status is not explicitly provided in the INSERT statement. Therefore, MySQL automatically assigns the default value `Scheduled`.

## 6. Intentional Constraint Tests and Expected Results

The final section of the SQL script contains four intentional constraint tests to demonstrate how MySQL handles invalid data.

| Test | Constraint Tested | Expected Result | Explanation |
|---|---|---|---|
| 1 | FOREIGN KEY | Error 1452 | Department ID 999 does not exist. |
| 2 | CHECK | Error 3819 | C+ is not an allowed blood group. |
| 3 | UNIQUE | Error 1062 | Two patients have the same phone number. |
| 4 | NOT NULL | Error 1364 in strict mode | Doctor name is not provided. |

### Important Notes

- All four tests are designed to demonstrate database constraint validation.
- The UNIQUE test attempts to insert two patients with the same phone number.
- The NOT NULL test attempts to insert a doctor without a doctor name.
- Error messages may vary slightly depending on the MySQL version and SQL mode.
- Execute each test separately to observe the expected errors clearly.
- The constraint tests are intentionally invalid and should not be considered successful insertions.

## 7. How to Execute

### Option A: MySQL Workbench

1. Open MySQL Workbench.
2. Connect to your local MySQL server.
3. Open a new SQL query tab.
4. Open your CityCare Hospital SQL script.
5. Execute the database creation and table creation statements.
6. Insert the sample records into all four tables.
7. Execute the SELECT queries to view the records.
8. Execute each constraint-testing query individually to observe the expected errors.

**Execution Tip:** If the database already exists, skip the CREATE DATABASE statement and execute `USE citycare_db;` before running the remaining statements.

Run the valid queries first and the intentional constraint tests separately.

## 8. Useful Verification Queries

The following SQL queries can be used to verify the database structure and retrieve records.

### Display Tables

```sql
USE citycare_db;

SHOW TABLES;
```

### View Table Structures

```sql
DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;
```

### Retrieve All Records

```sql
SELECT * FROM department;

SELECT * FROM doctor;

SELECT * FROM patient;

SELECT * FROM appointment;
```

These queries help verify the successful creation of tables and insertion of sample records.

## 9. Learning Outcomes

After completing this practical, a student should be able to:

- Create and select a MySQL database.
- Create relational tables using suitable data types.
- Define primary keys and AUTO_INCREMENT columns.
- Apply NOT NULL and UNIQUE constraints.
- Establish relationships using foreign keys.
- Restrict column values using CHECK constraints.
- Apply default values to columns.
- Insert and retrieve records using SQL queries.
- Understand and identify common MySQL constraint errors.

## 10. Files

The project contains the following files:

**Session1_Scenario_RegisterNumber.sql**

Complete SQL script containing:
- Database creation.
- Table creation.
- Primary and foreign key constraints.
- Sample data insertion.
- Verification queries.
- Intentional constraint-testing queries.

**README.md**

Project documentation containing:
- Project overview.
- Technologies used.
- Database structure.
- Table relationships.
- Constraints demonstrated.
- Sample data.
- Expected constraint-test results.
- Execution instructions.
- Learning outcomes.

## Conclusion

The CityCare Hospital Database project demonstrates the practical implementation of relational database concepts using MySQL. It provides an understanding of database creation, table relationships, SQL constraints, data insertion, and data retrieval while maintaining data integrity and consistency.

**End