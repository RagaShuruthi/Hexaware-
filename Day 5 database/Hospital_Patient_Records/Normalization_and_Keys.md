# Set 3 – Hospital Patient Records and Clinical Notes

## 1. Normalisation to 3NF

The original wide sheet contains patient, address, doctor, department, visit date, diagnosis, prescription, bill amount and notes.

### 1NF – First Normal Form
- Store one value in each field.
- Do not store multiple visits or prescriptions in one cell.
- Give each record a primary key.

### 2NF – Second Normal Form
- Separate patient details, doctor details and department details from visit details.
- Store visit-specific details in Visits.
- Each non-key field depends on the complete key of its table.

### 3NF – Third Normal Form
- Patients stores patient information.
- Doctors stores doctor information and references Departments.
- Departments stores department names.
- Visits stores each patient visit and references Patients and Doctors.
- Billing stores bill details and references Visits.
- Clinical notes with variable fields are stored separately as MongoDB documents.

This removes repeating data and transitive dependencies such as DoctorID determining DepartmentID and DepartmentName.

## 2. Keys

| Table | Primary key | Foreign key / candidate key |
|---|---|---|
| Departments | DepartmentID | DepartmentName is UNIQUE |
| Patients | PatientID | — |
| Doctors | DoctorID | DepartmentID; Email is UNIQUE |
| Visits | VisitID | PatientID, DoctorID |
| Billing | BillID | VisitID is UNIQUE |

## 3. Relationships
- One Department has many Doctors.
- One Patient can have many Visits.
- One Doctor can handle many Visits.
- One Visit has one Billing record.

## 4. Constraints
- VisitDate must be on or after 1 January 2000.
- BillAmount cannot be negative.
- VisitStatus defaults to Open.
- Foreign keys prevent visits without valid patients or doctors and billing without a valid visit.

## 5. ALTER TABLE operations
- InsuranceID is added to Patients using ALTER TABLE.
- Billing is renamed to PatientBilling using sp_rename.
- The temporary CK_Patients_Temporary constraint is dropped. It was only a demonstration constraint and is not needed for the final table design.

## 6. MongoDB clinical notes
Clinical notes may have different structures. One note may contain medicines, while another may contain test results or observations. MongoDB documents allow these optional fields to vary. The collection uses JSON Schema validation to require patientId, diagnosis and noteDate, while allowing optional fields to differ.
