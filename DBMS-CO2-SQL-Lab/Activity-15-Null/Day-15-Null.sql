USE StudentManagement;

update students 
set city = null
where studentid = 1;


SELECT *
FROM Students
WHERE City IS NULL;

SELECT *
FROM Students
WHERE City IS NOT NULL;


SELECT *
FROM Registrations
WHERE Score IS NULL;


SELECT *
FROM Registrations
WHERE Score IS NOT NULL;


SELECT *
FROM Students
WHERE CGPA IS NULL;


