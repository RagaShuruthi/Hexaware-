# Set 3 – Expected Outputs and Verification Guide

These are the expected results based on the INSERT statements and query logic in this project. They are reference outputs, not screenshots from a live SQL Server execution.

## 1. After schema.sql
Expected:
- Database: HospitalRecordsDB
- Tables: Departments, Patients, Doctors, Visits, Billing
- Primary keys and foreign keys created.
- Patients has a Gender CHECK constraint.
- Visits.VisitStatus defaults to Open.
- Billing.BillAmount does not accept negative values.

## 2. After seed_data.sql

| Table | Expected row count |
|---|---:|
| Departments | 4 |
| Patients | 6 |
| Doctors | 5 |
| Visits | 8 |
| Billing | 8 |

All eight visits have VisitStatus = Open because the INSERT statement omits that column and the DEFAULT constraint supplies the value. All eight billing rows have PaymentStatus = Pending.

## 3. After alter_table.sql
- Patients contains the new InsuranceID column.
- Patient 1 has InsuranceID INS1001.
- Patient 2 has InsuranceID INS1002.
- Billing is renamed to PatientBilling.
- CK_Patients_Gender is removed.
- The Patients table still contains 6 rows.
- PatientBilling still contains 8 rows.

## 4. After patient_queries.sql
- A new patient named Sanjay R is inserted. Patients now has 7 rows.
- Patient 3 phone number changes to 9876500200.
- A new visit is inserted for PatientID 7 and DoctorID 1. Visits now has 9 rows.
- BillID 8 is deleted from PatientBilling. PatientBilling now has 7 rows.

### Patients visited during December 2026
Expected matching visits:

| Patient | Visit date | Diagnosis |
|---|---|---|
| Arun Kumar | 2026-12-02 | Chest pain |
| Priya S | 2026-12-04 | Migraine |
| Divya M | 2026-12-08 | Skin allergy |
| Meena K | 2026-12-12 | Heart checkup |
| Sanjay R | 2026-12-15 | Chest discomfort |

There are 5 matching visit rows.

### Doctors in Cardiology
Expected:
- Dr. Ravi
- Dr. Suresh

## 5. MongoDB collections.js
The script creates the HospitalClinicalDB database and clinicalNotes collection, inserts 4 documents and displays them.
- The first document has medicines and observations.
- The second document has testResults and observations.
- The third document has medicines and testResults.
- The fourth document has observations only.
- All documents contain patientId, diagnosis and noteDate, as required by the JSON Schema.

The diagnosis queries return:
- diagnosis = Migraine: 1 document
- diagnosis = Chest pain: 1 document

## Important execution order
Run the SQL files in this order:
1. schema.sql
2. seed_data.sql
3. alter_table.sql
4. patient_queries.sql

Run schema.sql only once in a newly created database. If you rerun the project from the beginning, remove the old HospitalRecordsDB database first using SSMS Object Explorer.

Run collections.js separately in MongoDB Playground or mongosh.
