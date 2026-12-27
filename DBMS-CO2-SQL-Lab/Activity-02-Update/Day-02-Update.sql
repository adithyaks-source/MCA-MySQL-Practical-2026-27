use StudentManagement;

update Students
set City = 'kochi'
where studentid=1;

SELECT  * FROM Students;

update Students
set CGPA = 8.70
where studentid=2;

update TrainingPrograms
set fee=fee*1.10
where programid=101;

SELECT * FROM TrainingPrograms
WHERE ProgramID = 101;

update Registrations
set Status = 'Completed'
where Registrationid = 3 ;

SELECT * FROM Registrations;


UPDATE Registrations
SET Score = 80
WHERE ProgramID = 101;

SELECT * FROM Registrations
where ProgramiD = 101;


UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 102;

SELECT * FROM registrations
where ProgramID = 102;
