
USE FleetFlowDB;

-- 1. INSERT: Add a temporary test customer

INSERT INTO Customer
(FirstName, LastName, LicenseNumber, Phone)
VALUES
('Test', 'Customer', 'DML-TEST-2026-001', '9876543210');

-- Verify INSERT
SELECT *
FROM Customer
WHERE LicenseNumber = 'DML-TEST-2026-001';


-- 2. UPDATE: Update the customer's phone number

UPDATE Customer
SET Phone = '9123456780'
WHERE LicenseNumber = 'DML-TEST-2026-001';

-- Verify UPDATE
SELECT *
FROM Customer
WHERE LicenseNumber = 'DML-TEST-2026-001';


-- 3. DELETE: Delete the temporary test customer

DELETE FROM Customer
WHERE LicenseNumber = 'DML-TEST-2026-001';

-- Verify DELETE
SELECT *
FROM Customer
WHERE LicenseNumber = 'DML-TEST-2026-001';
