
USE StudentManagement;

select * 
from students
where not department = 'mca' ;

SELECT *
FROM Students
WHERE Department <> 'MCA';

SELECT *
FROM Registrations
WHERE NOT Status = 'Cancelled';

SELECT *
FROM Students
WHERE CGPA NOT BETWEEN 6.0 AND 8.0;

SELECT *
FROM Students
WHERE City NOT IN ('Kottayam', 'Idukki');

SELECT *
FROM TrainingPrograms
WHERE Fee NOT BETWEEN 3000 AND 8000;



