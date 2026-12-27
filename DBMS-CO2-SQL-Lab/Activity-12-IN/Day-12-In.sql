USE StudentManagement;

select * 
from students
where department in ('mca','mba','bca');

select * 
from students
where department in ('kottayam','kochi','ernakulam');

select * 
from Registrations
where Status in ('Registered', 'Completed');


SELECT *
FROM TrainingPrograms
WHERE Trainer IN ('Maria Thomas', 'Anoop Kumar');

SELECT *
FROM Students
WHERE Semester IN (2, 3, 4);

