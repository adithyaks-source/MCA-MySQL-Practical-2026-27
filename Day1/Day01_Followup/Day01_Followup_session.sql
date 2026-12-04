INSERT INTO course 
(course_id, course_name, course_code, duration, fee, status)
VALUES
(101, 'BCA', 'BC201', 3, 42000.00, 'Active'),
(102, 'BSc Mathematics', 'MA202', 3, 38000.00, 'Active'),
(103, 'BBA', 'BB203', 3, 36000.00, 'Active'),
(104, 'MCA', 'MC204', 2, 65000.00, 'Active'),
(105, 'MBA', 'MB205', 2, 70000.00, 'Inactive');

INSERT INTO department (department_name, building) 
VALUES 
('Science', 'Block C'),
('Arts', 'Block D');

INSERT INTO student (student_name, email, age, admission_date, department_id) 
VALUES 
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';

UPDATE course
SET fee = fee * 1.10;


DELETE FROM student
WHERE student_name = 'Amit Singh';

ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);

ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100);

ALTER TABLE department
DROP COLUMN building;

SELECT *
FROM student
WHERE age > 20
AND department_id = 1;

SELECT *
FROM student
WHERE email LIKE '%@gmail.com';

SELECT *
FROM student
ORDER BY admission_date DESC;

SELECT COUNT(*) AS total_students
FROM student;

SELECT AVG(age) AS average_age
FROM student;

SELECT department_id, COUNT(*) AS total_students
FROM student
GROUP BY department_id;

SELECT * FROM department;
SELECT * FROM student;
SELECT * FROM course;