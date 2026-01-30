-- Сочетание: Врачи, которые работали ВО ВСЕХ палатах отделения №1,
-- но их зарплата выше ХОТЯ БЫ одной зарплаты врача с премией > 500
SELECT d.*
FROM Doctors d
WHERE d.Id = ALL (
    SELECT de.DoctorId
    FROM DoctorsExaminations de
    WHERE de.WardId IN (
        SELECT Id
        FROM Wards
        WHERE DepartmentId = 1
    )
)
AND d.Salary > ANY (
    SELECT Salary
    FROM Doctors
    WHERE Premium > 500
);