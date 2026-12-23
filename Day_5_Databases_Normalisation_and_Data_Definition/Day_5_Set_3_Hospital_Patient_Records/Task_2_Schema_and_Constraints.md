# Task 2 – Schema Creation and Constraints

## 1. Objective

The objective of this task is to create a hospital patient records database using MySQL with appropriate primary keys, foreign keys, UNIQUE constraints, CHECK constraints and DEFAULT values.

The database contains five tables:

1. Departments
2. Doctors
3. Patients
4. Visits
5. Billing

## 2. Database Creation

The following SQL statement creates the hospital database.

```sql
CREATE DATABASE IF NOT EXISTS hospital_patient_records_db;

USE hospital_patient_records_db;
```

The IF NOT EXISTS condition prevents an error if the database already exists.

## 3. Table Creation

The database contains five normalised tables.

### 1. Departments Table

Stores hospital department information.

- department_id – Primary Key
- department_name – Unique department name
- location – Department location

### 2. Doctors Table

Stores doctor information.

- doctor_id – Primary Key
- doctor_name – Doctor name
- specialization – Medical specialization
- department_id – Foreign Key referencing departments

### 3. Patients Table

Stores patient information.

- patient_id – Primary Key
- patient_name – Patient name
- date_of_birth – Date of birth
- gender – Patient gender
- phone – Unique phone number
- address – Patient address

### 4. Visits Table

Stores patient visit information.

- visit_id – Primary Key
- patient_id – Foreign Key referencing patients
- doctor_id – Foreign Key referencing doctors
- visit_date – Date of hospital visit
- diagnosis – Medical diagnosis
- visit_status – Visit status with default value 'Scheduled'

### 5. Billing Table

Stores billing information for each visit.

- bill_id – Primary Key
- visit_id – Unique Foreign Key referencing visits
- bill_amount – Total bill amount
- payment_status – Payment status with default value 'OPEN'
- bill_date – Billing date

## 4. Primary Key Constraints

Primary keys uniquely identify records in each table.

The following columns are used as primary keys:

- departments.department_id
- doctors.doctor_id
- patients.patient_id
- visits.visit_id
- billing.bill_id

All primary keys use AUTO_INCREMENT to generate unique identifiers automatically.

## 5. Foreign Key Constraints

Foreign keys establish relationships between the hospital tables.

| Table | Foreign Key | Referenced Table |
|---|---|---|
| doctors | department_id | departments |
| visits | patient_id | patients |
| visits | doctor_id | doctors |
| billing | visit_id | visits |

The foreign keys use ON DELETE RESTRICT and ON UPDATE CASCADE to maintain referential integrity.

## 6. CHECK Constraints

### Valid Visit Date

```sql
CHECK (visit_date >= '2000-01-01')
```

This prevents visit dates earlier than the specified minimum date.

### Non-negative Billing Amount

```sql
CHECK (bill_amount >= 0)
```

This prevents negative billing amounts.

### Valid Payment Status

```sql
CHECK (payment_status IN ('OPEN', 'PAID', 'PENDING'))
```

This restricts payment status to the supported values.

## 7. DEFAULT Constraints

The visits table uses:

```sql
visit_status VARCHAR(30) NOT NULL DEFAULT 'Scheduled'
```

The billing table uses:

```sql
payment_status VARCHAR(20) NOT NULL DEFAULT 'OPEN'
```

If a value is not provided during insertion, MySQL automatically assigns the default value.

## 8. UNIQUE Constraints

The following columns use UNIQUE constraints:

- departments.department_name
- patients.phone
- billing.visit_id

The UNIQUE constraint on billing.visit_id ensures that each visit has at most one billing record.

## 9. Storage Engine

All five tables use the InnoDB storage engine.

InnoDB supports:

- Foreign key relationships.
- Transactions.
- Data consistency.
- Referential integrity.

## 10. Conclusion

The hospital patient records database is created using five related tables with appropriate constraints.

Primary keys ensure unique identification, foreign keys maintain relationships, CHECK constraints prevent invalid values, and DEFAULT constraints provide automatic values when data is not supplied.

The schema provides a structured and reliable way to manage hospital patient visits and billing information.
