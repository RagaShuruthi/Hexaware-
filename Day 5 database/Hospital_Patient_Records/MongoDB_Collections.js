use("HospitalClinicalDB");

db.clinicalNotes.drop();

db.createCollection("clinicalNotes", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: ["patientId", "diagnosis", "noteDate"],
            properties: {
                patientId: {
                    bsonType: "string",
                    description: "Patient ID is required"
                },
                diagnosis: {
                    bsonType: "string",
                    description: "Diagnosis is required"
                },
                noteDate: {
                    bsonType: "date",
                    description: "Date of the clinical note is required"
                },
                doctorName: {
                    bsonType: "string"
                },
                observations: {
                    bsonType: "string"
                },
                medicines: {
                    bsonType: "array",
                    items: { bsonType: "string" }
                },
                testResults: {
                    bsonType: "object"
                }
            }
        }
    },
    validationLevel: "strict",
    validationAction: "error"
});

db.clinicalNotes.insertMany([
    {
        patientId: "P001",
        diagnosis: "Migraine",
        noteDate: ISODate("2026-12-04"),
        doctorName: "Dr. Nisha",
        observations: "Patient reports recurring headache",
        medicines: ["Medicine A", "Medicine B"]
    },
    {
        patientId: "P002",
        diagnosis: "Chest pain",
        noteDate: ISODate("2026-12-05"),
        doctorName: "Dr. Ravi",
        observations: "ECG advised",
        testResults: {
            ecg: "Normal",
            bloodPressure: "120/80"
        }
    },
    {
        patientId: "P003",
        diagnosis: "Knee pain",
        noteDate: ISODate("2026-12-06"),
        doctorName: "Dr. Kumar",
        observations: "Pain while walking",
        medicines: ["Pain relief medicine"],
        testResults: {
            xray: "No fracture"
        }
    },
    {
        patientId: "P004",
        diagnosis: "Skin allergy",
        noteDate: ISODate("2026-12-07"),
        doctorName: "Dr. Anu",
        observations: "Mild skin irritation"
    }
]);

// Display all clinical notes
db.clinicalNotes.find();

// Find notes by diagnosis
db.clinicalNotes.find({ diagnosis: "Migraine" });
db.clinicalNotes.find({ diagnosis: "Chest pain" });
