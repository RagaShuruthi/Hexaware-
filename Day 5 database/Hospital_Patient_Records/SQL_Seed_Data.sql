USE HospitalRecordsDB;
GO

INSERT INTO Departments (DepartmentName) VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Dermatology');

INSERT INTO Patients
(PatientName, DateOfBirth, Gender, Phone, Address) VALUES
('Arun Kumar', '1995-04-12', 'Male', '9876500101', 'Chennai'),
('Priya S', '1990-08-21', 'Female', '9876500102', 'Coimbatore'),
('Karthik R', '1988-02-15', 'Male', '9876500103', 'Salem'),
('Divya M', '1998-11-09', 'Female', '9876500104', 'Madurai'),
('Vijay P', '1975-06-18', 'Male', '9876500105', 'Vellore'),
('Meena K', '2001-01-25', 'Female', '9876500106', 'Chennai');

INSERT INTO Doctors (DoctorName, DepartmentID, Email) VALUES
('Dr. Ravi', 1, 'ravi@hospital.com'),
('Dr. Nisha', 2, 'nisha@hospital.com'),
('Dr. Kumar', 3, 'kumar@hospital.com'),
('Dr. Anu', 4, 'anu@hospital.com'),
('Dr. Suresh', 1, 'suresh@hospital.com');

INSERT INTO Visits
(PatientID, DoctorID, VisitDate, Diagnosis, Prescription) VALUES
(1, 1, '2026-12-02', 'Chest pain', 'ECG and follow-up'),
(2, 2, '2026-12-04', 'Migraine', 'Pain relief medicine'),
(3, 3, '2026-11-10', 'Knee pain', 'Physiotherapy'),
(4, 4, '2026-12-08', 'Skin allergy', 'Skin cream'),
(5, 1, '2026-10-15', 'High blood pressure', 'BP monitoring'),
(6, 5, '2026-12-12', 'Heart checkup', 'Regular exercise'),
(1, 2, '2026-11-20', 'Headache', 'Review after one week'),
(2, 1, '2026-09-18', 'Heart screening', 'ECG');

INSERT INTO Billing (VisitID, BillAmount) VALUES
(1, 1500), (2, 800), (3, 1200), (4, 650),
(5, 2000), (6, 1000), (7, 500), (8, 1750);

SELECT * FROM Departments;
SELECT * FROM Patients;
SELECT * FROM Doctors;
SELECT * FROM Visits;
SELECT * FROM Billing;
