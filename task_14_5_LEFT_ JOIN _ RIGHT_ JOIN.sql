-- 7.4: Полное соединение врачей и обследований
SELECT d.Surname, d.Name, de.StartTime, de.EndTime
FROM Doctors d
LEFT JOIN DoctorsExaminations de ON d.Id = de.DoctorId
UNION
SELECT d.Surname, d.Name, de.StartTime, de.EndTime
FROM Doctors d
RIGHT JOIN DoctorsExaminations de ON d.Id = de.DoctorId;