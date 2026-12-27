USE StudentManagement;

SELECT * FROM TrainingPrograms
WHERE ProgramID = 101;

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 9999
WHERE ProgramID = 101;

SELECT * FROM TrainingPrograms
WHERE ProgramID = 101;

ROLLBACK ;


START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 300
WHERE ProgramID = 101;

COMMIT;

SELECT * FROM TrainingPrograms
WHERE ProgramID = 101;