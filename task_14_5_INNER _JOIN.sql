-- 7.1: Врачи и их обследования (только те, кто проводил обследования)
SELECT d.Surname, d.Name, de.StartTime, de.EndTime
FROM Doctors d
INNER JOIN DoctorsExaminations de ON d.Id = de.DoctorId;