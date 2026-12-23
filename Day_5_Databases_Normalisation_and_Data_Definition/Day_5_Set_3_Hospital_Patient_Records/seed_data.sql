
USE hospital_patient_records_db;

-- 1. Insert Departments
INSERT INTO departments (department_name, location) VALUES
('Cardiology', 'Block A'),
('Neurology', 'Block B'),
('Orthopedics', 'Block C'),
('Dermatology', 'Block D'),
('Pediatrics', 'Block E');

-- 2. Insert Doctors
INSERT INTO doctors (doctor_name, specialization, department_id) VALUES
('Dr. Arun Kumar', 'Heart Specialist', 1),
('Dr. Priya Sharma', 'Neurologist', 2),
('Dr. Rajesh Kumar', 'Orthopedic Surgeon', 3),
('Dr. Meena Devi', 'Skin Specialist', 4),
('Dr. Karthik S', 'Pediatrician', 5),
('Dr. Divya Raj', 'Cardiologist', 1),
('Dr. Sanjay Rao', 'Neurologist', 2),
('Dr. Anitha R', 'Orthopedic Surgeon', 3),
('Dr. Vijay Anand', 'Dermatologist', 4),
('Dr. Lakshmi P', 'Pediatrician', 5);

-- 3. Insert Patients
INSERT INTO patients
(patient_name, date_of_birth, gender, phone, address) VALUES
('Naveen Kumar', '1995-05-12', 'Male', '9876500001', 'Chennai'),
('Priya Devi', '1998-08-20', 'Female', '9876500002', 'Coimbatore'),
('Rahul Sharma', '1987-03-15', 'Male', '9876500003', 'Madurai'),
('Divya Lakshmi', '2000-11-25', 'Female', '9876500004', 'Salem'),
('Karthik Raj', '1992-07-10', 'Male', '9876500005', 'Erode'),
('Meena Kumari', '1985-01-18', 'Female', '9876500006', 'Trichy'),
('Sanjay Kumar', '1996-09-22', 'Male', '9876500007', 'Chennai'),
('Anitha Devi', '1999-04-30', 'Female', '9876500008', 'Coimbatore'),
('Vijay Kumar', '1990-12-05', 'Male', '9876500009', 'Madurai'),
('Lakshmi Priya', '2002-06-14', 'Female', '9876500010', 'Salem');

-- 4. Insert Visits
INSERT INTO visits
(patient_id, doctor_id, visit_date, diagnosis, visit_status) VALUES
(1, 1, '2026-12-01', 'High Blood Pressure', 'Completed'),
(2, 2, '2026-12-03', 'Migraine', 'Completed'),
(3, 3, '2026-12-05', 'Knee Pain', 'Completed'),
(4, 4, '2026-12-08', 'Skin Allergy', 'Completed'),
(5, 5, '2026-12-10', 'Common Cold', 'Completed'),
(6, 6, '2026-12-12', 'Chest Pain', 'Completed'),
(7, 7, '2026-12-15', 'Headache', 'Scheduled'),
(8, 8, '2026-12-17', 'Back Pain', 'Completed'),
(9, 9, '2026-12-19', 'Skin Infection', 'Scheduled'),
(10, 10, '2026-12-21', 'Fever', 'Completed');

-- 5. Insert Billing Records
INSERT INTO billing
(visit_id, bill_amount, payment_status, bill_date) VALUES
(1, 2500.00, 'PAID', '2026-12-01'),
(2, 1800.00, 'PAID', '2026-12-03'),
(3, 3500.00, 'PENDING', '2026-12-05'),
(4, 1200.00, 'PAID', '2026-12-08'),
(5, 900.00, 'OPEN', '2026-12-10'),
(6, 4200.00, 'PENDING', '2026-12-12'),
(7, 1500.00, 'OPEN', '2026-12-15'),
(8, 2800.00, 'PAID', '2026-12-17'),
(9, 1600.00, 'OPEN', '2026-12-19'),
(10, 1000.00, 'PAID', '2026-12-21');

-- 6. Verify Inserted Records
SELECT * FROM departments;
SELECT * FROM doctors;
SELECT * FROM patients;
SELECT * FROM visits;
SELECT * FROM billing;
