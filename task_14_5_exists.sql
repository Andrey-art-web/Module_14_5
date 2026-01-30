-- 1.1: Отделения, в которых есть хотя бы одна палата
SELECT *
FROM Departments d
WHERE EXISTS (
    SELECT 1
    FROM Wards w
    WHERE w.DepartmentId = d.Id
);

-- 1.2: Врачи, которые проводили хотя бы одно обследование
SELECT *
FROM Doctors d
WHERE EXISTS (
    SELECT 1
    FROM DoctorsExaminations de
    WHERE de.DoctorId = d.Id
);