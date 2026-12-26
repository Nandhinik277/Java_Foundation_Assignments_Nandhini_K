# FleetFlow – Database Design Documentation

## 1. Project Overview

FleetFlow is a console-based Fleet Management System designed to manage vehicle rentals, customers, branch information, vehicle maintenance, and invoices.

The database was developed using MySQL.

**Database Name:** FleetFlowDB  
**Database Version:** MySQL 9.7.0  
**Storage Engine:** InnoDB  
**Character Set:** utf8mb4

## 2. Database Tables

The database consists of six tables:

1. **Branche** – Stores branch details, including branch name and city.
2. **Vehicle** – Stores vehicle information, registration numbers, category, mileage, status, and branch association.
3. **Customer** – Stores customer details, license numbers, and contact information.
4. **Rental** – Stores vehicle rental transactions, customer details, rental dates, and daily rates.
5. **MaintenanceLog** – Stores vehicle maintenance records, service dates, descriptions, and costs.
6. **Invoice** – Stores rental invoice details, total amounts, late fees, and issue dates.

## 3. Table Relationships

- One branch can have multiple vehicles.
- One vehicle can have multiple rental records.
- One customer can have multiple rental records.
- One vehicle can have multiple maintenance records.
- One rental can be associated with invoice records.

## 4. Database Constraints

The following constraints were implemented and tested:

- Primary Key: Ensures unique identification of records.
- Foreign Key: Maintains relationships between related tables.
- UNIQUE: Prevents duplicate vehicle plate numbers and customer license numbers.
- NOT NULL: Ensures mandatory fields contain values.
- DEFAULT: Provides default values for selected columns.
- CHECK: Prevents negative rental daily rates and maintenance costs.

## 5. Storage and Transaction Support

All six tables use the InnoDB storage engine.

InnoDB provides:
- Transaction support.
- Foreign key enforcement.
- Row-level locking.
- Commit and rollback functionality.

## 6. Database Verification

The database structure, constraints, indexes, and relationships were verified using MySQL INFORMATION_SCHEMA queries.

The EXPLAIN command was also used to inspect query execution plans and index lookups.

## 7. Conclusion

The FleetFlow database provides the required relational structure for managing fleet operations. Database creation, sample data insertion, CRUD operations, joins, constraint testing, and verification were completed as part of Sprint 1.