# Task 5 – SQL vs NoSQL Comparison

## 1. Objective

To understand the differences between SQL and NoSQL databases and identify which database type is suitable for managing hospital patient records.

## 2. Introduction

SQL and NoSQL are two major types of database management systems.

- **SQL databases** store data in structured tables containing rows and columns.
- **NoSQL databases** store data using different models such as documents, key-value pairs, graphs, and wide-column structures.

MySQL is an example of a relational SQL database. MongoDB is an example of a document-oriented NoSQL database.

## 3. SQL vs NoSQL Comparison

| Feature | SQL | NoSQL |
|---|---|---|
| Data Structure | Tables with rows and columns | Documents, key-value pairs, graphs, or columns |
| Schema | Generally predefined schema | Often flexible schema |
| Relationships | Supports primary keys and foreign keys | Relationships are commonly handled through embedded data or references |
| Query Language | Uses SQL | Uses database-specific query methods |
| Consistency | Supports ACID transactions | Consistency guarantees vary by database |
| Scalability | Commonly scales vertically; horizontal scaling is also possible | Often designed to support horizontal scaling |
| Data Type | Suitable for structured data | Suitable for flexible, semi-structured, and unstructured data |
| Examples | MySQL, PostgreSQL, Oracle | MongoDB, Cassandra, Redis |

## 4. Application in Hospital Patient Records

### SQL Database – MySQL

SQL is suitable for the hospital patient management system because the data contains clearly defined relationships.

The hospital system uses separate tables:

- Patients
- Doctors
- Departments
- Visits
- Billing

Primary keys uniquely identify records, while foreign keys maintain relationships between tables.

SQL transactions help maintain data consistency during operations such as recording visits and processing bills.

### NoSQL Database – MongoDB

NoSQL can be useful when a hospital needs to store flexible or frequently changing information.

Examples include:

- Medical notes with varying structures.
- Medical device readings.
- Application activity logs.
- Flexible patient document information.

A NoSQL database can be useful for these requirements, depending on the application's data model and consistency needs.

## 5. Advantages and Disadvantages

### SQL Advantages

- Provides structured data storage.
- Supports primary keys and foreign keys.
- Supports ACID transactions.
- Allows complex queries using JOIN operations.
- Maintains relationships between related records.

### SQL Disadvantages

- Schema changes may require careful planning.
- Complex relational structures can require multiple JOIN operations.
- Scaling large systems horizontally may require additional architecture.

### NoSQL Advantages

- Supports flexible data structures.
- Can handle different types of data.
- Many NoSQL systems support horizontal scaling.
- Useful for applications with changing data requirements.

### NoSQL Disadvantages

- Relationship management may require additional application logic.
- Query capabilities differ between database systems.
- Consistency and transaction support vary depending on the database.

## 6. Conclusion

SQL is the preferred choice for the hospital patient records system because patient, doctor, department, visit, and billing information has structured relationships and requires reliable transaction processing.

NoSQL can complement the system when handling flexible medical documents, device readings, and application logs.

The choice between SQL and NoSQL depends on the application's data structure, consistency requirements, scalability needs, and use cases.
