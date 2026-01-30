-- 5: Уникальные имена и фамилии всех людей (врачи)
SELECT Surname + ' ' + Name AS full_name
FROM Doctors
UNION
SELECT Name
FROM Departments;