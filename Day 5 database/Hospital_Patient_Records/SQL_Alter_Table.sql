USE HospitalRecordsDB;
GO

-- Add an insurance ID column to Patients
ALTER TABLE Patients
ADD InsuranceID VARCHAR(30) NULL;

UPDATE Patients
SET InsuranceID = 'INS1001'
WHERE PatientID = 1;

UPDATE Patients
SET InsuranceID = 'INS1002'
WHERE PatientID = 2;

SELECT * FROM Patients;

-- Rename Billing table to PatientBilling
EXEC sp_rename 'dbo.Billing', 'PatientBilling';

SELECT * FROM PatientBilling;

-- Drop the gender check constraint as required by the assignment
ALTER TABLE Patients
DROP CONSTRAINT CK_Patients_Gender;

-- Check the table after the change
SELECT * FROM Patients;
