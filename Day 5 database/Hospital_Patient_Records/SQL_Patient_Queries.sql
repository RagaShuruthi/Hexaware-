USE HospitalRecordsDB;
GO

-- View all patient visits
SELECT * FROM Visits;

-- Insert a new patient
INSERT INTO Patients
(PatientName, DateOfBirth, Gender, Phone, Address, InsuranceID)
VALUES
('Sanjay R', '1996-05-14', 'Male', '9876500199', 'Erode', 'INS1003');

SELECT * FROM Patients
WHERE PatientName = 'Sanjay R';

-- Update a patient's phone number
UPDATE Patients
SET Phone = '9876500200'
WHERE PatientID = 3;

SELECT * FROM Patients
WHERE PatientID = 3;

-- Insert a visit for the new patient
INSERT INTO Visits
(PatientID, DoctorID, VisitDate, Diagnosis, Prescription)
VALUES
(7, 1, '2026-12-15', 'Chest discomfort', 'ECG test');

-- Delete a billing record for a selected visit
DELETE FROM PatientBilling
WHERE BillID = 8;

SELECT * FROM PatientBilling;

-- Retrieve patients who visited during December 2026
SELECT P.PatientID, P.PatientName, V.VisitDate, V.Diagnosis
FROM Patients P
JOIN Visits V ON P.PatientID = V.PatientID
WHERE V.VisitDate >= '2026-12-01'
  AND V.VisitDate < '2027-01-01';

-- Retrieve doctors in a department using LIKE
SELECT D.DoctorID, D.DoctorName, DP.DepartmentName
FROM Doctors D
JOIN Departments DP ON D.DepartmentID = DP.DepartmentID
WHERE DP.DepartmentName LIKE '%Cardio%';
