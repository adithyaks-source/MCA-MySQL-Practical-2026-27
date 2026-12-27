
USE StudentManagement;


SELECT *
FROM Students
WHERE Department IN ('MCA', 'MBA');


SELECT *
FROM Students
WHERE CGPA > 8.0;


SELECT *
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);


SELECT *
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


SELECT *
FROM Students
WHERE StudentName LIKE 'A%'
AND CGPA > 7.0;

SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND City <> 'Kottayam';


SELECT Students.StudentID, Students.StudentName,
       Registrations.Status, Registrations.Score
FROM Students
JOIN Registrations
ON Students.StudentID = Registrations.StudentID
WHERE Registrations.Status = 'Completed'
AND Registrations.Score > 75;


SELECT Students.StudentID, Students.StudentName,
       Registrations.Score
FROM Students
JOIN Registrations
ON Students.StudentID = Registrations.StudentID
WHERE Registrations.Score IS NULL;


SELECT ProgramName, Fee,
       Fee * 0.90 AS DiscountedFee
FROM TrainingPrograms;


INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT S.StudentID, S.StudentName, S.Department, S.CGPA
FROM Students S
WHERE S.CGPA >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM ScholarshipStudents SS
    WHERE SS.StudentID = S.StudentID
);


SELECT * FROM ScholarshipStudents;


UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 3;


DELETE FROM Registrations
WHERE Status = 'Cancelled';


START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 1;

COMMIT;


START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 1000
WHERE ProgramID = 1;

ROLLBACK;


SELECT * FROM Students;
SELECT * FROM TrainingPrograms;
SELECT * FROM Registrations;
SELECT * FROM ScholarshipStudents;
