USE StudentManagement;

select * 
from Students
where CGPA < 8.0;

select * 
from Students
where CGPA > 6.0;

select * 
from Students
where CGPA = 8.5;

select * 
from Students
where CGPA <> 7.0;

select * 
from Students
where CGPA >= 7.0;

select * 
from Students
where CGPA <= 6.5;

SELECT *
FROM TrainingPrograms
WHERE Fee > 5000;

SELECT *
FROM Registrations
WHERE Score < 50;