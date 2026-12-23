# Task 3 – Database Management

## 1. Objective

The objective of this task is to understand database management operations in MySQL, including:

- Creating a user-defined database.
- Renaming an existing table.
- Dropping an existing database.
- Recreating a database.
- Understanding how database files are managed.

## 2. Creating a User-Defined Database

A user-defined database can be created using the `CREATE DATABASE` statement.

**SQL Query:**

```sql
CREATE DATABASE IF NOT EXISTS hospital_db_management_test;

SHOW DATABASES;
```

**Explanation:**

- `CREATE DATABASE` creates a new database.
- `IF NOT EXISTS` prevents an error if the database already exists.
- `SHOW DATABASES` displays the available databases.

## 3. Renaming a Table

MySQL supports renaming an existing table using the `RENAME TABLE` statement.

First, select the practice database and create a sample table.

**SQL Query:**

```sql
USE hospital_db_management_test;

CREATE TABLE sample_records (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    record_name VARCHAR(100) NOT NULL
);

INSERT INTO sample_records (record_name)
VALUES
('Patient Record A'),
('Patient Record B');

RENAME TABLE sample_records TO renamed_sample_records;

SHOW TABLES;

SELECT * FROM renamed_sample_records;
```

**Explanation:**

- `USE` selects the database.
- `CREATE TABLE` creates a sample table.
- `INSERT INTO` adds sample records.
- `RENAME TABLE` changes the table name.
- `SHOW TABLES` displays the updated table name.
- The existing records remain available after renaming.

## 4. Dropping an Existing Database

The `DROP DATABASE` statement permanently removes a database and its tables.

**SQL Query:**

```sql
DROP DATABASE hospital_db_management_test;

SHOW DATABASES;
```

**Explanation:**

- `DROP DATABASE` deletes the selected database.
- All tables and records inside that database are removed.
- The operation is destructive and should be performed carefully.

**Note:** A separate practice database is used for this demonstration to protect the main `hospital_patient_records_db` database and its assignment data.

## 5. Recreating the Database

After dropping the practice database, it can be created again using the `CREATE DATABASE` statement.

**SQL Query:**

```sql
CREATE DATABASE hospital_db_management_test;

SHOW DATABASES;
```

**Explanation:**

- The database is created again with the same name.
- The recreated database is empty.
- Previously deleted tables and records are not automatically restored.

## 6. Database File Management

MySQL manages database storage files internally.

- Database files are stored in the MySQL data directory.
- InnoDB manages table data and indexes.
- Creating a database initializes its storage structures.
- Dropping a database removes its database objects and associated storage, as managed by MySQL.
- Recreating a database creates a fresh database without the previous records.

Database files should not be manually deleted or modified because this can damage the database server or cause data loss.

## 7. Conclusion

Database management operations help administrators create, modify, rename, delete, and recreate databases and tables. MySQL provides commands such as `CREATE DATABASE`, `RENAME TABLE`, and `DROP DATABASE` to perform these operations.

A separate practice database was used to demonstrate these operations safely without affecting the main hospital patient records database.
