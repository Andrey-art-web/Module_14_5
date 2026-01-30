-- 7.2: Все врачи и их обследования (даже если обследований нет)
SELECT d.Surname, d.Name, de.StartTime, de.EndTime
FROM Doctors d
LEFT JOIN DoctorsExaminations de ON d.Id = de.DoctorId;