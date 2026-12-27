
USE StudentManagement;


SELECT *
FROM Students
WHERE Department = 'MCA'
AND CGPA > 8.0
AND (Semester = 2 OR Semester = 4);


SELECT *
FROM Students
WHERE (Department = 'MCA' OR Department = 'MBA')
AND CGPA > 7.5;


SELECT *
FROM Registrations
WHERE (Status = 'Completed' AND Score > 70)
OR (Status = 'Registered' AND Score > 80);



SELECT *
FROM Students
WHERE NOT City = 'Kottayam'
AND CGPA > 7.0;



SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND (Department = 'MCA' OR Department = 'MBA');
