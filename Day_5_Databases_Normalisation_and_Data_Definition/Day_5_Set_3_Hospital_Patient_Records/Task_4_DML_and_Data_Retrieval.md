# Task 4 – DML and Data Retrieval

## 1. Objective

The objective of this task is to perform INSERT, UPDATE and DELETE operations and retrieve hospital records using SELECT queries.

The operations include:

- Inserting patient, doctor, visit and billing records.
- Updating existing patient and visit information.
- Deleting records using WHERE conditions.
- Retrieving patients who visited during a particular month.
- Retrieving doctors based on their departments.

## 2. Insert Records

The INSERT statement adds new records to database tables.

**SQL Query:**

```sql
USE hospital_patient_records_db;

INSERT INTO patients
(patient_name, date_of_birth, gender, phone, address)
VALUES
('Arun Kumar', '1997-04-15', 'Male', '9876500011', 'Chennai');

INSERT INTO visits
(patient_id, doctor_id, visit_date, diagnosis, visit_status)
VALUES
(11, 1, '2026-12-22', 'General Checkup', 'Completed');

INSERT INTO billing
(visit_id, bill_amount, payment_status, bill_date)
VALUES
(11, 800.00, 'PAID', '2026-12-22');
```

**Explanation:**

The INSERT statement adds a new patient, a hospital visit and its corresponding billing record.

## 3. Update Records

The UPDATE statement modifies existing records.

**SQL Query:**

```sql
UPDATE patients
SET address = 'Coimbatore'
WHERE patient_id = 11;

UPDATE visits
SET diagnosis = 'Routine Health Checkup'
WHERE visit_id = 11;
```

**Verify the Changes:**

```sql
SELECT * FROM patients
WHERE patient_id = 11;

SELECT * FROM visits
WHERE visit_id = 11;
```

**Explanation:**

The patient's address and visit diagnosis are updated using WHERE conditions.

## 4. Delete Records

The DELETE statement removes existing records from a table.

First, delete the corresponding billing record, then the visit, and finally the patient to respect foreign key restrictions.

**SQL Query:**

```sql
DELETE FROM billing
WHERE visit_id = 11;

DELETE FROM visits
WHERE visit_id = 11;

DELETE FROM patients
WHERE patient_id = 11;
```

**Verify the Deletion:**

```sql
SELECT * FROM patients
WHERE patient_id = 11;

SELECT * FROM visits
WHERE visit_id = 11;

SELECT * FROM billing
WHERE visit_id = 11;
```

**Explanation:**

The selected patient and associated visit and billing records are removed in the correct dependency order.

## 5. Retrieve Patients Who Visited in a Given Month

The SELECT statement retrieves patients who visited during December 2026.

**SQL Query:**

```sql
SELECT
    p.patient_id,
    p.patient_name,
    v.visit_date,
    v.diagnosis,
    v.visit_status
FROM patients p
JOIN visits v
    ON p.patient_id = v.patient_id
WHERE v.visit_date >= '2026-12-01'
AND v.visit_date < '2027-01-01'
ORDER BY v.visit_date;
```

**Explanation:**

- JOIN combines patient and visit information.
- The WHERE condition filters visits during December 2026.
- ORDER BY displays the records in visit-date order.

## 6. Retrieve Doctors by Department

The following query retrieves doctors working in the Cardiology department.

**SQL Query:**

```sql
SELECT
    d.doctor_id,
    d.doctor_name,
    d.specialization,
    dep.department_name
FROM doctors d
JOIN departments dep
    ON d.department_id = dep.department_id
WHERE dep.department_name = 'Cardiology';
```

**Explanation:**

The JOIN operation combines doctors and departments using department_id.

The WHERE condition displays only doctors belonging to the Cardiology department.

## 7. Conclusion

INSERT, UPDATE and DELETE statements are used to manage hospital records.

SELECT statements retrieve required information from multiple related tables using JOIN and WHERE conditions.

These operations help maintain accurate patient records, track hospital visits and retrieve doctor information based on departments.
