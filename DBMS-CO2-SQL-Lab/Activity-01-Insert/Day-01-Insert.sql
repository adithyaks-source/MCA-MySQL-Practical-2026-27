create database StudentManagement ;
use StudentManagement;

create table Students(
	Studentid INT primary key,
    StudentName varchar(100),
    Gender varchar(10),
    Department varchar(50),
    Semester INT,
    CGPA decimal(3,2),
    City varchar(50)
);

create  TABLE TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2),
    Duration INT
);



CREATE TABLE Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score DECIMAL(5,2),

    FOREIGN KEY (StudentID)
        REFERENCES Students(StudentID),

    FOREIGN KEY (ProgramID)
        REFERENCES TrainingPrograms(ProgramID)
);


USE StudentManagement;

CREATE TABLE IF NOT EXISTS ScholarshipStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);

show tables;

INSERT INTO Students
(StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES
(1, 'Neha Thomas', 'Female', 'MCA', 2, 8.60, 'Kottayam'),
(2, 'Adarsh Kumar', 'Male', 'BCA', 3, 7.80, 'Kochi'),
(3, 'Fathima Ali', 'Female', 'MBA', 4, 9.20, 'Malappuram'),
(4, 'Kevin George', 'Male', 'MCA', 2, 8.90, 'Thrissur'),
(5, 'Devika Nair', 'Female', 'BCA', 3, 7.50, 'Kollam'),
(6, 'Joel Mathew', 'Male', 'MBA', 4, 8.30, 'Idukki'),
(7, 'Ananya Raj', 'Female', 'MCA', 1, 9.40, 'Alappuzha'),
(8, 'Nithin Das', 'Male', 'BCA', 2, 6.80, 'Palakkad'),
(9, 'Sandra Paul', 'Female', 'MBA', 3, 8.70, 'Ernakulam'),
(10, 'Rohan Joseph', 'Male', 'MCA', 4, 7.90, 'Kottayam');


SELECT * FROM Students;


INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(101, 'Python for Beginners', 'Maria Thomas', 3500.00, 30),
(102, 'Full Stack Development', 'Kevin Joseph', 6500.00, 45),
(103, 'Machine Learning', 'Anoop Kumar', 8500.00, 60),
(104, 'SQL and Database', 'Neethu Roy', 2800.00, 25),
(105, 'Cloud Computing', 'Alan Mathew', 7500.00, 50);


SELECT * FROM TrainingPrograms;





INSERT INTO Registrations
(RegistrationID, StudentID, ProgramID, RegistrationDate, Status, Score)
VALUES
(1, 1, 1, '2026-01-10', 'Completed', 85.50),
(2, 2, 2, '2026-01-12', 'Completed', 92.00),
(3, 3, 3, '2026-01-15', 'Registered', NULL),
(4, 4, 1, '2026-01-18', 'Completed', 95.00),
(5, 5, 4, '2026-01-20', 'Registered', NULL),
(6, 6, 5, '2026-01-22', 'Completed', 88.50),
(7, 7, 3, '2026-01-25', 'Cancelled', NULL),
(8, 8, 3, '2026-01-27', 'Completed', 96.00),
(9, 9, 2, '2026-02-01', 'Registered', NULL),
(10, 10, 4, '2026-02-05', 'Completed', 91.50),
(11, 1, 4, '2026-02-10', 'Cancelled', NULL),
(12, 3, 5, '2026-02-12', 'Completed', 78.00);

SELECT * FROM Registrations;


INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
VALUES
(1, 'Neha Thomas', 'MCA', 8.60),
(3, 'Fathima Ali', 'MBA', 9.20),
(4, 'Kevin George', 'MCA', 8.90),
(6, 'Joel Mathew', 'MBA', 8.30),
(7, 'Ananya Raj', 'MCA', 9.40),
(9, 'Sandra Paul', 'MBA', 8.70);

SELECT * FROM ScholarshipStudents;


