\# FleetFlow – Sprint 1 Testing Summary



\## 1. Testing Environment



\- Database: FleetFlowDB

\- DBMS: MySQL 9.7.0

\- Storage Engine: InnoDB



\## 2. Record Count Verification



The following records were verified in the database:



| Table | Record Count |

|---|---:|

| Branche | 10 |

| Vehicle | 31 |

| Customer | 50 |

| Rental | 252 |

| MaintenanceLog | 32 |

| Invoice | 248 |

| \*\*Total\*\* | \*\*623\*\* |



\## 3. Constraint Testing



The following constraints were tested:



\- Primary Key: Duplicate primary key insertion was rejected.

\- UNIQUE: Duplicate vehicle plate numbers were rejected.

\- UNIQUE: Duplicate customer license numbers were rejected.

\- NOT NULL: NULL values in mandatory columns were rejected.

\- Foreign Key: Invalid references to related records were rejected.

\- CHECK: Negative rental daily rates were rejected.

\- CHECK: Negative maintenance costs were rejected.



\## 4. CRUD Testing



Customer table CRUD operations were tested:



\- INSERT: A test customer record was inserted successfully.

\- UPDATE: An update operation was tested.

\- DELETE: The test customer record was deleted successfully.

\- SELECT: Verified that the deleted test record was no longer present.



\## 5. JOIN Testing



The following table relationships were tested using JOIN queries:



\- Invoice and Rental

\- Rental, Vehicle, and Customer

\- Vehicle and Branche

\- MaintenanceLog and Vehicle



\## 6. Index and Query Plan Verification



\- Database indexes were inspected using INFORMATION\_SCHEMA.

\- EXPLAIN was used to inspect query execution plans.

\- Index lookups were observed for relevant Rental and Invoice queries.



\## 7. Final Verification



The following areas were verified:



\- Database and table creation

\- Sample data insertion

\- Primary and foreign key relationships

\- UNIQUE, NOT NULL, DEFAULT, and CHECK constraints

\- CRUD operations

\- JOIN queries

\- Index information

\- Query execution plans



\## 8. Conclusion



Sprint 1 database implementation and testing were completed successfully. The FleetFlowDB database contains six relational tables and 623 verified records.

