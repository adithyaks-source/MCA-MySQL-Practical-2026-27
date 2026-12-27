USE StudentManagement;

SELECT * FROM TrainingPrograms
WHERE ProgramID = 102;


START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 600
WHERE ProgramID = 102;

SELECT * FROM TrainingPrograms
WHERE ProgramID = 102;

COMMIT;

