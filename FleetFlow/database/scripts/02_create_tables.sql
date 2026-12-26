
USE FleetFlowDB;

-- 1. Create Branche table
CREATE TABLE Branche (
    BranchID INT PRIMARY KEY AUTO_INCREMENT,
    BranchName VARCHAR(100),
    City VARCHAR(50)
) ENGINE = InnoDB;


-- 2. Create Vehicle table
CREATE TABLE Vehicle (
    VehicleID INT PRIMARY KEY AUTO_INCREMENT,
    PlateNumber VARCHAR(20) UNIQUE NOT NULL,
    Category VARCHAR(30),
    Make VARCHAR(50),
    Model VARCHAR(50),
    Mileage INT DEFAULT 0,
    BranchID INT,
    Status VARCHAR(20) DEFAULT 'Available',

    CONSTRAINT fk_vehicle_branch
        FOREIGN KEY (BranchID)
        REFERENCES Branche(BranchID)
) ENGINE = InnoDB;


-- 3. Create Customer table
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    LicenseNumber VARCHAR(30) UNIQUE,
    Phone VARCHAR(20)
) ENGINE = InnoDB;


-- 4. Create Rental table
CREATE TABLE Rental (
    RentalID INT PRIMARY KEY AUTO_INCREMENT,
    VehicleID INT,
    CustomerID INT,
    StartDate DATE NOT NULL,
    ExpectedReturnDate DATE NOT NULL,
    ActualReturnDate DATE,
    DailyRate DECIMAL(10,2),

    CONSTRAINT chk_rental_daily_rate
        CHECK (DailyRate >= 0),

    CONSTRAINT fk_rental_vehicle
        FOREIGN KEY (VehicleID)
        REFERENCES Vehicle(VehicleID),

    CONSTRAINT fk_rental_customer
        FOREIGN KEY (CustomerID)
        REFERENCES Customer(CustomerID)
) ENGINE = InnoDB;


-- 5. Create MaintenanceLog table
CREATE TABLE MaintenanceLog (
    LogID INT PRIMARY KEY AUTO_INCREMENT,
    VehicleID INT,
    ServiceDate DATE,
    Description VARCHAR(200),
    Cost DECIMAL(10,2),

    CONSTRAINT chk_maintenance_cost
        CHECK (Cost >= 0),

    CONSTRAINT fk_maintenance_vehicle
        FOREIGN KEY (VehicleID)
        REFERENCES Vehicle(VehicleID)
) ENGINE = InnoDB;


-- 6. Create Invoice table
CREATE TABLE Invoice (
    InvoiceID INT PRIMARY KEY AUTO_INCREMENT,
    RentalID INT,
    TotalAmount DECIMAL(10,2),
    LateFee DECIMAL(10,2) DEFAULT 0,
    IssuedDate DATE,

    CONSTRAINT fk_invoice_rental
        FOREIGN KEY (RentalID)
        REFERENCES Rental(RentalID)
) ENGINE = InnoDB;
