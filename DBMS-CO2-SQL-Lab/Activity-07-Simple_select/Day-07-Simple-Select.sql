use StudentManagement;

select * from Students;

select * from TrainingPrograms;

select * from Registrations;

select StudentName,Department,CGPA 
from Students;


SELECT ProgramName, Fee
FROM TrainingPrograms;

select StudentId,ProgramId,Status
from Registrations;


SELECT
    StudentName AS 'Student Name',
    CGPA AS 'Student CGPA'
FROM Students;

