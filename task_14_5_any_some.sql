-- 2.1 (ANY): Врачи, чья зарплата выше хотя бы одного врача с премией больше 1000
SELECT *
FROM Doctors d1
WHERE d1.Salary > ANY (
    SELECT d2.Salary
    FROM Doctors d2
    WHERE d2.Premium > 1000
);

-- 2.2 (SOME): Отделения, в которых больше мест, чем в некоторых палатах отделения №1
SELECT dep.*
FROM Departments dep
WHERE EXISTS (
    SELECT 1
    FROM Wards w
    WHERE w.DepartmentId = dep.Id
    AND w.Places > SOME (
        SELECT Places
        FROM Wards
        WHERE DepartmentId = 1
    )
);