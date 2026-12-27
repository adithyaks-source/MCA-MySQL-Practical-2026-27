USE StudentManagement;

select 
	ProgramName,
    fee,
	fee + 500 AS Revisedfee
from TrainingPrograms;

select 
	ProgramName,
    fee,
    fee * 1.10 AS IncreasedFee
from TrainingPrograms;

select 
	ProgramName,
    fee,
	fee*0.85 AS DiscountFee
from TrainingPrograms;

select 
	StudentName,
    CGPA,
    CGPA * 10 AS PercentageEquivalent
from Students;


SELECT
    StudentName,
    CGPA,
    CGPA - 8.0 AS CGPADifference
FROM Students;


SELECT
    RegistrationID,
    StudentID,
    Score,
    Score + 5 AS BonusScore
FROM Registrations;


SELECT
    ProgramName,
    Fee,
    Fee - 1000 AS RemainingFee
FROM TrainingPrograms;

