
CREATE DATABASE IF NOT EXISTS hospital_patient_records_db;

USE hospital_patient_records_db;

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(150) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT fk_doctor_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(150) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(20) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(255) NOT NULL,
    CONSTRAINT chk_patient_gender
        CHECK (gender IN ('Male', 'Female', 'Other')),
    CONSTRAINT chk_patient_dob
        CHECK (date_of_birth >= '1900-01-01')
) ENGINE=InnoDB;

CREATE TABLE visits (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(255) NOT NULL,
    visit_status VARCHAR(30) NOT NULL DEFAULT 'Scheduled',
    CONSTRAINT chk_visit_date
        CHECK (visit_date >= '2000-01-01'),
    CONSTRAINT chk_visit_status
        CHECK (visit_status IN ('Scheduled', 'Completed', 'Cancelled')),
    CONSTRAINT fk_visit_patient
        FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_visit_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    bill_date DATE NOT NULL,
    CONSTRAINT chk_bill_amount
        CHECK (bill_amount >= 0),
    CONSTRAINT chk_payment_status
        CHECK (payment_status IN ('OPEN', 'PAID', 'PENDING')),
    CONSTRAINT fk_billing_visit
        FOREIGN KEY (visit_id)
        REFERENCES visits(visit_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

SHOW TABLES;
