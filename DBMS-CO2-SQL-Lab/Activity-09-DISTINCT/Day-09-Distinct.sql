USE StudentManagement;

select distinct Department
from Students;

select distinct city
from Students;

select distinct Status
from Registrations;

select distinct Semester
from Students;

select distinct department,city
from Students;


SELECT DISTINCT
    TrainingPrograms.ProgramName
FROM Registrations
JOIN TrainingPrograms
ON Registrations.ProgramID = TrainingPrograms.ProgramID;
