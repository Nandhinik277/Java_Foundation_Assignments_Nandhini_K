# Task 1 – Normalisation to 3NF

## 1. Business Scenario

A hospital stores patient details, doctor details, department information, visit dates, diagnoses, prescriptions and billing information in a single wide spreadsheet.

Storing all information in one table creates data redundancy and makes it difficult to maintain accurate records.

The table is divided into five related tables:

1. Patient
2. Doctor
3. Department
4. Visit
5. Billing

## 2. Problems in the Original Table

The original spreadsheet may contain the following problems:

- Patient details are repeated for every hospital visit.
- Doctor and department details are repeated across multiple patient records.
- Updating a doctor's department requires changing several rows.
- Deleting a patient's visit may accidentally remove important patient information.
- Inserting a new doctor or department becomes difficult before a visit is recorded.

These problems are known as insertion, update and deletion anomalies.

## 3. First Normal Form (1NF)

A table satisfies 1NF when:

- Every column contains a single atomic value.
- Each record is unique.
- There are no repeating groups or multiple values in one column.

**Application:**

- Each patient has a separate record.
- Each visit is stored as an individual record.
- Diagnosis and prescription information are stored as individual values for each visit.
- Patient phone numbers and addresses are stored as single values.

Therefore, the table satisfies 1NF.

## 4. Second Normal Form (2NF)

A table satisfies 2NF when:

- It already satisfies 1NF.
- Every non-key attribute depends on the whole candidate key.
- There are no partial dependencies on part of a composite key.

**Application:**

The hospital records are separated into individual tables using primary keys:

- Patient_ID identifies a patient.
- Doctor_ID identifies a doctor.
- Department_ID identifies a department.
- Visit_ID identifies a visit.
- Bill_ID identifies a billing record.

Patient details depend on Patient_ID, doctor details depend on Doctor_ID, and visit details depend on Visit_ID.

This removes partial dependencies and unnecessary repetition.

Therefore, the design satisfies 2NF.

## 5. Third Normal Form (3NF)

A table satisfies 3NF when:

- It already satisfies 2NF.
- There are no transitive dependencies.
- Non-key attributes depend only on the primary key.

**Application:**

The hospital data is divided as follows:

### Patient

Stores patient-specific information.

- Patient_ID (Primary Key)
- Patient_Name
- Date_of_Birth
- Gender
- Phone
- Address

### Department

Stores department information.

- Department_ID (Primary Key)
- Department_Name
- Location

### Doctor

Stores doctor information.

- Doctor_ID (Primary Key)
- Doctor_Name
- Specialization
- Department_ID (Foreign Key)

### Visit

Stores patient visit information.

- Visit_ID (Primary Key)
- Patient_ID (Foreign Key)
- Doctor_ID (Foreign Key)
- Visit_Date
- Diagnosis
- Prescription
- Visit_Status

### Billing

Stores billing information for each visit.

- Bill_ID (Primary Key)
- Visit_ID (Foreign Key)
- Bill_Amount
- Payment_Status
- Bill_Date

Department details are stored separately instead of repeating them in every doctor or visit record. Patient and doctor details are also maintained independently of visit records.

Therefore, the design satisfies 3NF.

## 6. Functional Dependencies

The main functional dependencies are:

- Patient_ID → Patient_Name, Date_of_Birth, Gender, Phone, Address
- Department_ID → Department_Name, Location
- Doctor_ID → Doctor_Name, Specialization, Department_ID
- Visit_ID → Patient_ID, Doctor_ID, Visit_Date, Diagnosis, Prescription, Visit_Status
- Bill_ID → Visit_ID, Bill_Amount, Payment_Status, Bill_Date

Each primary key determines the non-key attributes in its respective table.

## 7. Final Normalised Database Design

The final design contains five tables:

| Table | Primary Key | Foreign Key |
|---|---|---|
| Patient | Patient_ID | None |
| Department | Department_ID | None |
| Doctor | Doctor_ID | Department_ID |
| Visit | Visit_ID | Patient_ID, Doctor_ID |
| Billing | Bill_ID | Visit_ID |

## 8. Conclusion

The hospital's original wide spreadsheet is divided into five related tables to achieve Third Normal Form (3NF).

This design reduces duplicate data, avoids insertion, update and deletion anomalies, and improves data consistency.

Primary keys and foreign keys establish relationships between patients, doctors, departments, visits and billing records.
