-- 3: Врачи, чья зарплата выше, чем у всех врачей с премией меньше 500
SELECT *
FROM Doctors d1
WHERE d1.Salary > ALL (
    SELECT d2.Salary
    FROM Doctors d2
    WHERE d2.Premium < 500
);