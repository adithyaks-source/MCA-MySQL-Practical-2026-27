USE StudentManagement;

select * 
from students
where cgpa > 7.5
and department = 'mca' ;

select * 
from students
where cgpa > 8.5
and semester = 2;

select * 
from students
where city ='kottayam'
and cgpa > 7.0 ;

select * 
from Registrations
where status = 'completed'
and score  > 70;