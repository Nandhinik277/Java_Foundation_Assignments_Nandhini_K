USE FleetFlowDB;

-- FLEETFLOW - JOINS AND BUSINESS REPORTS

-- 1. Vehicle Details with Branch Information

SELECT
    v.VehicleID,
    v.PlateNumber,
    v.Category,
    v.Make,
    v.Model,
    b.BranchName,
    b.City,
    v.Status
FROM Vehicle v
INNER JOIN Branche b
ON v.BranchID = b.BranchID;


-- 2. Customer Rental History

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    r.RentalID,
    r.StartDate,
    r.ExpectedReturnDate,
    r.ActualReturnDate,
    r.DailyRate
FROM Customer c
INNER JOIN Rental r
ON c.CustomerID = r.CustomerID
ORDER BY c.CustomerID;


-- 3. Rental Details with Customer and Vehicle

SELECT
    r.RentalID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    v.PlateNumber,
    v.Category,
    r.StartDate,
    r.ExpectedReturnDate,
    r.ActualReturnDate,
    r.DailyRate
FROM Rental r
INNER JOIN Customer c
ON r.CustomerID = c.CustomerID
INNER JOIN Vehicle v
ON r.VehicleID = v.VehicleID;


-- 4. Overdue Rental Report

SELECT
    r.RentalID,
    c.FirstName,
    c.LastName,
    v.PlateNumber,
    r.ExpectedReturnDate,
    DATEDIFF(CURDATE(), r.ExpectedReturnDate) AS DaysOverdue
FROM Rental r
INNER JOIN Customer c
ON r.CustomerID = c.CustomerID
INNER JOIN Vehicle v
ON r.VehicleID = v.VehicleID
WHERE r.ActualReturnDate IS NULL
AND r.ExpectedReturnDate < CURDATE();


-- 5. Active Rental Report

SELECT
    r.RentalID,
    c.FirstName,
    c.LastName,
    v.PlateNumber,
    r.StartDate,
    r.ExpectedReturnDate
FROM Rental r
INNER JOIN Customer c
ON r.CustomerID = c.CustomerID
INNER JOIN Vehicle v
ON r.VehicleID = v.VehicleID
WHERE r.ActualReturnDate IS NULL
AND r.ExpectedReturnDate >= CURDATE();


-- 6. Vehicle Maintenance History

SELECT
    m.LogID,
    v.PlateNumber,
    v.Category,
    m.ServiceDate,
    m.Description,
    m.Cost
FROM MaintenanceLog m
INNER JOIN Vehicle v
ON m.VehicleID = v.VehicleID
ORDER BY m.ServiceDate DESC;


-- 7. Invoice Details

SELECT
    i.InvoiceID,
    r.RentalID,
    c.FirstName,
    c.LastName,
    v.PlateNumber,
    i.TotalAmount,
    i.LateFee,
    i.IssuedDate
FROM Invoice i
INNER JOIN Rental r
ON i.RentalID = r.RentalID
INNER JOIN Customer c
ON r.CustomerID = c.CustomerID
INNER JOIN Vehicle v
ON r.VehicleID = v.VehicleID;


-- 8. Revenue Report by Branch

SELECT
    b.BranchName,
    b.City,
    COUNT(i.InvoiceID) AS TotalInvoices,
    SUM(i.TotalAmount) AS TotalRevenue
FROM Branche b
INNER JOIN Vehicle v
ON b.BranchID = v.BranchID
INNER JOIN Rental r
ON v.VehicleID = r.VehicleID
INNER JOIN Invoice i
ON r.RentalID = i.RentalID
GROUP BY b.BranchID, b.BranchName, b.City
ORDER BY TotalRevenue DESC;


-- 9. Vehicle Availability Report

SELECT
    b.BranchName,
    COUNT(v.VehicleID) AS TotalVehicles,
    SUM(CASE WHEN v.Status = 'Available' THEN 1 ELSE 0 END) AS AvailableVehicles,
    SUM(CASE WHEN v.Status = 'Maintenance' THEN 1 ELSE 0 END) AS VehiclesUnderMaintenance
FROM Branche b
LEFT JOIN Vehicle v
ON b.BranchID = v.BranchID
GROUP BY b.BranchID, b.BranchName;


-- 10. Overall Rental and Revenue Summary

SELECT
    (SELECT COUNT(*) FROM Rental) AS TotalRentals,
    (SELECT COUNT(*) FROM Invoice) AS TotalInvoices,
    (SELECT SUM(TotalAmount) FROM Invoice) AS TotalRevenue,
    (SELECT SUM(LateFee) FROM Invoice) AS TotalLateFees;