USE StudentManagement;

select *
from students
where studentname Like 'A%';


select *
from students
where studentname Like '%r';

select *
from students
where studentname Like '%an';

select *
from students
where studentname Like '%_a';


select *
from students
where studentname Like '%java%';


select *
from students
where studentname Like '__';