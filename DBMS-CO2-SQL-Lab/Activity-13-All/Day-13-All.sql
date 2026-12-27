use studentmanagement;

select * 
from students
where CGPA > All (
	select CGPA
    from students
where department = 'Commerce'
);


SELECT *
FROM Registrations
WHERE Score > ALL (
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 1
);


SELECT *
FROM TrainingPrograms
WHERE Fee > ALL (
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'John Mathew'
);
