
USE FleetFlowDB;

-- TEST 1: PRIMARY KEY
-- Expected: Duplicate primary key error
INSERT INTO Branche (BranchID, BranchName, City)
VALUES (1, 'Duplicate Branch', 'Test City');


-- TEST 2: UNIQUE
-- Expected: Duplicate PlateNumber error
INSERT INTO Vehicle
(PlateNumber, Category, Make, Model, Mileage, BranchID, Status)
VALUES
('TN38AB1001', 'Car', 'Test', 'Test Model', 100, 1, 'Available');


-- TEST 3: NOT NULL
-- Expected: PlateNumber cannot be NULL
INSERT INTO Vehicle
(PlateNumber, Category, Make, Model, Mileage, BranchID, Status)
VALUES
(NULL, 'Car', 'Test', 'Test Model', 100, 1, 'Available');


-- TEST 4: FOREIGN KEY
-- Expected: Foreign key constraint error
INSERT INTO Vehicle
(PlateNumber, Category, Make, Model, Mileage, BranchID, Status)
VALUES
('TEST9999', 'Car', 'Test', 'Test Model', 100, 9999, 'Available');


-- TEST 5: CHECK
-- Expected: DailyRate cannot be negative
INSERT INTO Rental
(VehicleID, CustomerID, StartDate, ExpectedReturnDate, DailyRate)
VALUES
(1, 1, '2026-12-25', '2026-12-28', -100.00);


-- TEST 6: DEFAULT
-- Expected: LateFee should automatically become 0.00

START TRANSACTION;

INSERT INTO Invoice
(RentalID, TotalAmount, IssuedDate)
VALUES
(250, 1000.00, CURDATE());

SELECT *
FROM Invoice
WHERE InvoiceID = LAST_INSERT_ID();

ROLLBACK;

-- TEST 7: CHECK - Invalid DailyRate
-- Expected: Negative DailyRate should be rejected

INSERT INTO Rental
(VehicleID, CustomerID, StartDate, ExpectedReturnDate, DailyRate)
VALUES
(1, 1, '2026-12-25', '2026-12-28', -500.00);


-- TEST 8: FOREIGN KEY - Invalid CustomerID
-- Expected: Foreign key constraint error

INSERT INTO Rental
(VehicleID, CustomerID, StartDate, ExpectedReturnDate, DailyRate)
VALUES
(1, 9999, '2026-12-25', '2026-12-28', 2000.00);


-- TEST 9: FOREIGN KEY - Invalid RentalID
-- Expected: Foreign key constraint error

INSERT INTO Invoice
(RentalID, TotalAmount, IssuedDate)
VALUES
(9999, 1000.00, CURDATE());


-- TEST 10: DEFAULT - Verify LateFee

START TRANSACTION;

INSERT INTO Invoice
(RentalID, TotalAmount, IssuedDate)
VALUES
(250, 1500.00, CURDATE());

SELECT InvoiceID, RentalID, TotalAmount, LateFee
FROM Invoice
WHERE InvoiceID = LAST_INSERT_ID();

ROLLBACK;

USE FleetFlowDB;

-- ==========================================
-- FLEETFLOW - CONSTRAINT TESTING
-- ==========================================

-- 1. PRIMARY KEY CONSTRAINT VERIFICATION

SHOW KEYS FROM Branche WHERE Key_name = 'PRIMARY';
SHOW KEYS FROM Vehicle WHERE Key_name = 'PRIMARY';
SHOW KEYS FROM Customer WHERE Key_name = 'PRIMARY';
SHOW KEYS FROM Rental WHERE Key_name = 'PRIMARY';
SHOW KEYS FROM MaintenanceLog WHERE Key_name = 'PRIMARY';
SHOW KEYS FROM Invoice WHERE Key_name = 'PRIMARY';


-- 2. UNIQUE CONSTRAINT VERIFICATION

SHOW INDEX FROM Vehicle WHERE Non_unique = 0;
SHOW INDEX FROM Customer WHERE Non_unique = 0;


-- 3. FOREIGN KEY CONSTRAINT VERIFICATION

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'FleetFlowDB'
AND REFERENCED_TABLE_NAME IS NOT NULL;


-- 4. NOT NULL CONSTRAINT VERIFICATION

DESCRIBE Rental;
DESCRIBE Vehicle;


-- 5. VERIFY EXISTING RECORD COUNTS

SELECT 'Branche' AS TableName, COUNT(*) AS TotalRecords FROM Branche
UNION ALL
SELECT 'Vehicle', COUNT(*) FROM Vehicle
UNION ALL
SELECT 'Customer', COUNT(*) FROM Customer
UNION ALL
SELECT 'Rental', COUNT(*) FROM Rental
UNION ALL
SELECT 'MaintenanceLog', COUNT(*) FROM MaintenanceLog
UNION ALL
SELECT 'Invoice', COUNT(*) FROM Invoice;


-- ==========================================
-- 6. NEGATIVE TEST CASES
-- ==========================================
-- Execute each test individually.
-- Each test below should produce an error.
-- Do not execute these together with Execute All.


-- TEST A: Duplicate Primary Key
-- Expected: Duplicate entry error

-- INSERT INTO Customer
-- (CustomerID, FirstName, LastName, LicenseNumber, Phone)
-- VALUES
-- (1, 'Test', 'Duplicate', 'DUPLICATE-TEST-001', '9000000000');


-- TEST B: Duplicate Unique License Number
-- Expected: Duplicate entry error

-- INSERT INTO Customer
-- (FirstName, LastName, LicenseNumber, Phone)
-- VALUES
-- ('Test', 'Unique', 'DL-TN-2026-0001', '9000000000');


-- TEST C: Duplicate Vehicle Plate Number
-- Expected: Duplicate entry error

-- INSERT INTO Vehicle
-- (PlateNumber, Category, Make, Model, BranchID, Status)
-- VALUES
-- ('TN38AB1001', 'Car', 'Test', 'TestModel', 1, 'Available');


-- TEST D: Invalid Foreign Key
-- Expected: Foreign key constraint error

-- INSERT INTO Rental
-- (VehicleID, CustomerID, StartDate, ExpectedReturnDate, DailyRate)
-- VALUES
-- (9999, 1, '2026-12-25', '2026-12-30', 2000.00);


-- TEST E: NOT NULL Constraint
-- Expected: Cannot be null error

-- INSERT INTO Rental
-- (VehicleID, CustomerID, StartDate, ExpectedReturnDate, DailyRate)
-- VALUES
-- (1, 1, NULL, '2026-12-30', 2000.00);