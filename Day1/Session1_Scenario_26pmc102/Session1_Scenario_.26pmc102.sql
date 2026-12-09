
-- ============================================
-- CITYCARE HOSPITAL DATABASE
-- Session 01 - MySQL Basics
-- ============================================


-- STEP 1: DATABASE CREATION

-- Create a database named citycare_db
CREATE DATABASE citycare_db;

-- Select the database for use
USE citycare_db;


-- STEP 2: CREATE DEPARTMENT TABLE

-- Stores department details
CREATE TABLE department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    -- Unique ID generated automatically

    department_name VARCHAR(100) NOT NULL UNIQUE,
    -- Department name cannot be empty or duplicated

    floor_number INT NOT NULL
    -- Stores the department floor number
);


-- STEP 3: CREATE DOCTOR TABLE

-- Stores doctor information and department details
CREATE TABLE doctor (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    -- Unique doctor ID generated automatically

    registration_number VARCHAR(30) NOT NULL UNIQUE,
    -- Unique medical registration number

    doctor_name VARCHAR(100) NOT NULL,
    -- Doctor's name is mandatory

    specialization VARCHAR(100) NOT NULL,
    -- Stores doctor's specialization

    email VARCHAR(100) NOT NULL UNIQUE,
    -- Email must be unique

    department_id INT NOT NULL,
    -- Connects doctor with a department

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
    -- Foreign key establishes relationship with department table
);


-- DISPLAY ALL TABLES CREATED SO FAR

SHOW TABLES;


-- STEP 4: CREATE PATIENT TABLE

-- Stores patient personal information
CREATE TABLE patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    -- Unique patient ID generated automatically

    patient_name VARCHAR(100) NOT NULL,
    -- Patient name is mandatory

    date_of_birth DATE NOT NULL,
    -- Stores patient's date of birth

    phone_number VARCHAR(15) NOT NULL UNIQUE,
    -- Phone number must be unique

    blood_group VARCHAR(3) NOT NULL,
    -- Stores patient's blood group

    CHECK (blood_group IN
    ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
    -- Allows only valid blood groups
);


-- STEP 5: CREATE APPOINTMENT TABLE

-- Stores appointment details
CREATE TABLE appointment (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    -- Unique appointment ID generated automatically

    appointment_datetime DATETIME NOT NULL,
    -- Stores appointment date and time

    doctor_id INT NOT NULL,
    -- Identifies the doctor

    patient_id INT NOT NULL,
    -- Identifies the patient

    status VARCHAR(20) DEFAULT 'Scheduled',
    -- Default appointment status is Scheduled

    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),
    -- Connects appointment with doctor table

    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id)
    -- Connects appointment with patient table
);


-- DISPLAY ALL FOUR TABLES

SHOW TABLES;


-- STEP 6: VERIFY TABLE STRUCTURE

-- Display department table structure
DESCRIBE department;

-- Display doctor table structure
DESCRIBE doctor;

-- Display patient table structure
DESCRIBE patient;

-- Display appointment table structure
DESCRIBE appointment;


-- STEP 7: INSERT DEPARTMENT RECORDS

-- Insert two department records
INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3);


-- STEP 8: INSERT DOCTOR RECORDS

-- Insert two doctor records
INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('REG101', 'Dr. Riya', 'Cardiologist',
 'riya@gmail.com', 1),

('REG102', 'Dr. varsha', 'Pediatrician',
 'varsha@gmail.com', 2);


-- STEP 9: INSERT PATIENT RECORDS

-- Insert two patient records
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Gopi', '2004-05-15', '9876543210', 'A+'),

('Nanzz', '2005-08-20', '9876543211', 'O+');


-- STEP 10: INSERT APPOINTMENT RECORDS

-- Insert two appointments
-- Status is automatically set to Scheduled
INSERT INTO appointment
(appointment_datetime, doctor_id, patient_id)
VALUES
('2026-12-10 10:00:00', 1, 1),

('2026-12-10 11:30:00', 2, 2);


-- STEP 11: DISPLAY INSERTED RECORDS

-- Display all department records
SELECT * FROM department;

-- Display all doctor records
SELECT * FROM doctor;

-- Display all patient records
SELECT * FROM patient;

-- Display all appointment records
SELECT * FROM appointment;


-- STEP 12: TEST FOREIGN KEY CONSTRAINT

-- Attempt to insert a doctor with an invalid department ID
-- Department ID 999 does not exist
-- Expected: FOREIGN KEY constraint error

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('REG103', 'Dr. John', 'Surgeon', 'john@gmail.com', 999);


-- STEP 13: TEST CHECK CONSTRAINT

-- Attempt to insert a patient with an invalid blood group
-- C+ is not an allowed blood group
-- Expected: CHECK constraint error

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Anjali', '2003-04-12', '9876543212', 'C+');


-- STEP 14: TEST UNIQUE CONSTRAINT

-- Attempt to insert two patients with the same phone number
-- Duplicate phone numbers are not allowed
-- Expected: UNIQUE constraint error

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Akhil', '2002-03-10', '9876543215', 'B+'),
('Amal', '2001-06-15', '9876543215', 'O+');


-- STEP 15: TEST NOT NULL CONSTRAINT

-- Attempt to insert a doctor without providing doctor_name
-- Doctor name is declared NOT NULL
-- Expected: NOT NULL constraint error

INSERT INTO doctor
(registration_number, specialization, email, department_id)
VALUES
('REG104', 'Surgeon', 'surgeon@gmail.com', 1);


-- ============================================
-- END OF CITYCARE HOSPITAL DATABASE PROJECT
-- ============================================
