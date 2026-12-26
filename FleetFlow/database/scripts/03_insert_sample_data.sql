
USE FleetFlowDB;

INSERT INTO Branche (BranchName, City)
VALUES
('Central Branch', 'Coimbatore'),
('North Branch', 'Chennai'),
('South Branch', 'Madurai'),
('East Branch', 'Salem'),
('West Branch', 'Erode'),
('Airport Branch', 'Trichy'),
('Industrial Branch', 'Hosur'),
('Highway Branch', 'Namakkal'),
('Metro Branch', 'Bengaluru'),
('Port Branch', 'Kochi');



USE FleetFlowDB;

INSERT INTO Vehicle
(PlateNumber, Category, Make, Model, Mileage, BranchID, Status)
VALUES
-- Branch 1: Coimbatore
('TN38AB1001', 'Car', 'Hyundai', 'i20', 12000, 1, 'Available'),
('TN38AB1002', 'Van', 'Maruti', 'Eeco', 18000, 1, 'Available'),
('TN38AB1003', 'Truck', 'Tata', 'Ace', 25000, 1, 'Maintenance'),

-- Branch 2: Chennai
('TN01CD2001', 'Car', 'Honda', 'City', 15000, 2, 'Available'),
('TN01CD2002', 'Van', 'Mahindra', 'Supro', 22000, 2, 'Available'),
('TN01CD2003', 'Truck', 'Ashok Leyland', 'Dost', 30000, 2, 'Available'),

-- Branch 3: Madurai
('TN58EF3001', 'Car', 'Maruti', 'Swift', 10000, 3, 'Available'),
('TN58EF3002', 'Van', 'Tata', 'Winger', 28000, 3, 'Available'),
('TN58EF3003', 'Truck', 'Tata', '407', 35000, 3, 'Maintenance'),

-- Branch 4: Salem
('TN30GH4001', 'Car', 'Hyundai', 'Creta', 19000, 4, 'Available'),
('TN30GH4002', 'Van', 'Maruti', 'Eeco', 16000, 4, 'Available'),
('TN30GH4003', 'Truck', 'Mahindra', 'Bolero Pickup', 40000, 4, 'Available'),

-- Branch 5: Erode
('TN33IJ5001', 'Car', 'Tata', 'Nexon', 14000, 5, 'Available'),
('TN33IJ5002', 'Van', 'Mahindra', 'Supro', 21000, 5, 'Maintenance'),
('TN33IJ5003', 'Truck', 'Tata', 'Ace', 32000, 5, 'Available'),

-- Branch 6: Trichy
('TN45KL6001', 'Car', 'Maruti', 'Baleno', 11000, 6, 'Available'),
('TN45KL6002', 'Van', 'Tata', 'Winger', 27000, 6, 'Available'),
('TN45KL6003', 'Truck', 'Ashok Leyland', 'Dost', 38000, 6, 'Available'),

-- Branch 7: Hosur
('TN70MN7001', 'Car', 'Honda', 'Amaze', 17000, 7, 'Available'),
('TN70MN7002', 'Van', 'Maruti', 'Eeco', 23000, 7, 'Available'),
('TN70MN7003', 'Truck', 'Tata', '407', 42000, 7, 'Maintenance'),

-- Branch 8: Namakkal
('TN28OP8001', 'Car', 'Hyundai', 'i20', 13000, 8, 'Available'),
('TN28OP8002', 'Van', 'Mahindra', 'Supro', 26000, 8, 'Available'),
('TN28OP8003', 'Truck', 'Tata', 'Ace', 36000, 8, 'Available'),

-- Branch 9: Bengaluru
('KA01QR9001', 'Car', 'Toyota', 'Innova', 20000, 9, 'Available'),
('KA01QR9002', 'Van', 'Tata', 'Winger', 31000, 9, 'Available'),
('KA01QR9003', 'Truck', 'Ashok Leyland', 'Dost', 45000, 9, 'Available'),

-- Branch 10: Kochi
('KL07ST1001', 'Car', 'Maruti', 'Swift', 9000, 10, 'Available'),
('KL07ST1002', 'Van', 'Mahindra', 'Supro', 24000, 10, 'Available'),
('KL07ST1003', 'Truck', 'Tata', '407', 39000, 10, 'Maintenance');





USE FleetFlowDB;

INSERT INTO Customer
(FirstName, LastName, LicenseNumber, Phone)
WITH RECURSIVE CustomerNumbers AS
(
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM CustomerNumbers
    WHERE n < 50
)
SELECT
    CONCAT('Customer', LPAD(n, 2, '0')),
    CASE
        WHEN MOD(n, 5) = 1 THEN 'Kumar'
        WHEN MOD(n, 5) = 2 THEN 'Raj'
        WHEN MOD(n, 5) = 3 THEN 'Devi'
        WHEN MOD(n, 5) = 4 THEN 'Priya'
        ELSE 'Sharma'
    END,
    CONCAT('DL-TN-2026-', LPAD(n, 4, '0')),
    CONCAT('9', LPAD(n, 9, '0'))
FROM CustomerNumbers;




USE FleetFlowDB;

INSERT INTO Rental
(VehicleID, CustomerID, StartDate, ExpectedReturnDate, ActualReturnDate, DailyRate)

WITH RECURSIVE RentalNumbers AS
(
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM RentalNumbers
    WHERE n < 250
)

SELECT
    CASE
        WHEN n BETWEEN 241 AND 250 THEN
            CASE n
                WHEN 241 THEN 1
                WHEN 242 THEN 2
                WHEN 243 THEN 4
                WHEN 244 THEN 5
                WHEN 245 THEN 6
                WHEN 246 THEN 7
                WHEN 247 THEN 8
                WHEN 248 THEN 10
                WHEN 249 THEN 11
                WHEN 250 THEN 12
            END
        ELSE MOD(n - 1, 30) + 1
    END,

    MOD(n - 1, 50) + 1,

    CASE
        WHEN n <= 240 THEN DATE_SUB(CURDATE(), INTERVAL (MOD(n, 60) + 10) DAY)
        ELSE DATE_SUB(CURDATE(), INTERVAL 5 DAY)
    END,

    CASE
        WHEN n <= 240 THEN
            DATE_ADD(
                DATE_SUB(CURDATE(), INTERVAL (MOD(n, 60) + 10) DAY),
                INTERVAL 5 DAY
            )
        WHEN n <= 245 THEN DATE_SUB(CURDATE(), INTERVAL 2 DAY)
        ELSE DATE_ADD(CURDATE(), INTERVAL 3 DAY)
    END,

    CASE
        WHEN n <= 240 THEN
            DATE_ADD(
                DATE_SUB(CURDATE(), INTERVAL (MOD(n, 60) + 10) DAY),
                INTERVAL (5 + MOD(n, 3)) DAY
            )
        ELSE NULL
    END,

    CASE
        WHEN MOD(n, 3) = 0 THEN 1500.00
        WHEN MOD(n, 3) = 1 THEN 2000.00
        ELSE 2500.00
    END

FROM RentalNumbers;




USE FleetFlowDB;

INSERT INTO MaintenanceLog
(VehicleID, ServiceDate, Description, Cost)

WITH RECURSIVE MaintenanceNumbers AS
(
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM MaintenanceNumbers
    WHERE n < 30
)

SELECT
    n,
    DATE_SUB(CURDATE(), INTERVAL (MOD(n, 90) + 1) DAY),

    CASE
        WHEN MOD(n, 3) = 0 THEN 'Engine Oil Change'
        WHEN MOD(n, 3) = 1 THEN 'Brake Inspection'
        ELSE 'General Vehicle Service'
    END,

    CASE
        WHEN MOD(n, 3) = 0 THEN 2500.00
        WHEN MOD(n, 3) = 1 THEN 1800.00
        ELSE 3500.00
    END

FROM MaintenanceNumbers;

USE FleetFlowDB;
INSERT INTO Invoice
(RentalID, TotalAmount, LateFee, IssuedDate)

SELECT
    r.RentalID,
    r.DailyRate * GREATEST(
        DATEDIFF(
            COALESCE(r.ActualReturnDate, r.ExpectedReturnDate),
            r.StartDate
        ),
        1
    ),
    0.00,
    CURDATE()
FROM Rental r
WHERE r.RentalID BETWEEN 1 AND 245;

