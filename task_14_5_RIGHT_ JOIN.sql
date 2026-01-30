-- 7.3: Все обследования и врачи (даже если врач удалён)
SELECT d.Surname, d.Name, de.StartTime, de.EndTime
FROM Doctors d
RIGHT JOIN DoctorsExaminations de ON d.Id = de.DoctorId;