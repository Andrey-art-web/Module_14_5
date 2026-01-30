-- 4: Врачи, которые проводили обследования ВСЕХ типов в палате №1,
-- но их зарплата выше ХОТЯ БЫ одной зарплаты врачей с премией > 1000
SELECT d.*
FROM Doctors d
WHERE d.Id = ALL (
    SELECT de.DoctorId
    FROM DoctorsExaminations de
    WHERE de.WardId = 1
)
AND d.Salary > ANY (
    SELECT Salary
    FROM Doctors
    WHERE Premium > 1000
);