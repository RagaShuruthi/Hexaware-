CREATE DATABASE HospitalRecordsDB;
GO

USE HospitalRecordsDB;
GO

CREATE TABLE Departments (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE Patients (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    PatientName VARCHAR(100) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Gender VARCHAR(15),
    Phone VARCHAR(15) NOT NULL,
    Address VARCHAR(200) NOT NULL,
    CONSTRAINT CK_Patients_Gender CHECK (Gender IN ('Male', 'Female', 'Other'))
);

CREATE TABLE Doctors (
    DoctorID INT IDENTITY(1,1) PRIMARY KEY,
    DoctorName VARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    CONSTRAINT FK_Doctors_Departments FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);

CREATE TABLE Visits (
    VisitID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    VisitDate DATE NOT NULL,
    Diagnosis VARCHAR(200) NOT NULL,
    Prescription VARCHAR(300),
    VisitStatus VARCHAR(20) NOT NULL
        CONSTRAINT DF_Visits_Status DEFAULT 'Open',
    CONSTRAINT CK_Visits_Date CHECK (VisitDate >= '2000-01-01'),
    CONSTRAINT FK_Visits_Patients FOREIGN KEY (PatientID)
        REFERENCES Patients(PatientID),
    CONSTRAINT FK_Visits_Doctors FOREIGN KEY (DoctorID)
        REFERENCES Doctors(DoctorID)
);

CREATE TABLE Billing (
    BillID INT IDENTITY(1,1) PRIMARY KEY,
    VisitID INT NOT NULL UNIQUE,
    BillAmount DECIMAL(10,2) NOT NULL,
    PaymentStatus VARCHAR(20) NOT NULL
        CONSTRAINT DF_Billing_Status DEFAULT 'Pending',
    CONSTRAINT CK_Billing_Amount CHECK (BillAmount >= 0),
    CONSTRAINT FK_Billing_Visits FOREIGN KEY (VisitID)
        REFERENCES Visits(VisitID)
);
GO
