USE StudentManagement;

select * 
from students
where department = 'mca'
or department = 'mba' ;

select * 
from students 
where city = 'kottayam'
or city = 'idukki' ; 


SELECT *
FROM Students
WHERE CGPA > 8.5
OR Semester = 4;


SELECT *
FROM Registrations
WHERE Status = 'Registered'
OR Status = 'Completed';

