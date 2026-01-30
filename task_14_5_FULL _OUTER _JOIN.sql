-- 7.5: Полное внешнее соединение врачей и обследований
SELECT d.Surname, d.Name, de.StartTime, de.EndTime
FROM Doctors d
FULL OUTER JOIN DoctorsExaminations de ON d.Id = de.DoctorId;