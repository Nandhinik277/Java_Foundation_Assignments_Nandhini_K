# Task 5 – Exploring MySQL System Databases

## 1. Objective

The objective of this task is to explore the four MySQL system databases and retrieve information about the tables created in the retail_inventory_db schema.

MySQL provides system databases to manage metadata, user accounts, performance information and database administration.

## 2. MySQL System Databases

### 1. information_schema

- Contains metadata about databases, tables, columns and constraints.
- Provides information about the structure of the database.
- Helps identify table names, storage engines and row statistics.

### 2. mysql

- Stores MySQL user accounts and privileges.
- Contains authentication and access-control information.
- Supports database security and administration.

### 3. performance_schema

- Collects information about MySQL server performance.
- Monitors SQL statements, events, waits and resource usage.
- Helps identify database performance issues.

### 4. sys

- Provides simplified views of performance_schema data.
- Helps administrators monitor database performance.
- Includes useful views for identifying slow queries and resource consumption.

## 3. Display All Databases

**SQL Query:**

```sql
SHOW DATABASES;
```

This statement displays all databases available in the MySQL server, including user-created databases and system databases.

## 4. List Tables in the Retail Inventory Database

**SQL Query:**

```sql
USE retail_inventory_db;

SHOW TABLES;
```

**Expected Tables:**

| Table Name |
|---|
| categories |
| inventory |
| products |
| suppliers |
| warehouses |

## 5. Retrieve Table Names, Storage Engines and Row Counts

The information_schema database contains the TABLES metadata table.

**SQL Query:**

```sql
SELECT
    TABLE_NAME,
    ENGINE,
    TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_inventory_db'
ORDER BY TABLE_NAME;
```

**Expected Result:**

| TABLE_NAME | ENGINE | TABLE_ROWS |
|---|---|---:|
| categories | InnoDB | 10 |
| inventory | InnoDB | 12 |
| products | InnoDB | 10 |
| suppliers | InnoDB | 10 |
| warehouses | InnoDB | 10 |

**Note:** For InnoDB tables, TABLE_ROWS is an approximate row count, not always an exact count. Exact counts can be obtained using COUNT(*) on each table.

## 6. Explore Individual System Databases

**Query 1 – Explore information_schema**

```sql
SELECT TABLE_NAME
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_inventory_db';
```

**Query 2 – Explore mysql**

```sql
SHOW TABLES FROM mysql;
```

**Query 3 – Explore performance_schema**

```sql
SHOW TABLES FROM performance_schema;
```

**Query 4 – Explore sys**

```sql
SHOW TABLES FROM sys;
```

These queries display metadata and available tables in the respective system databases.

## 7. Conclusion

MySQL system databases provide important information for database management and administration.

- information_schema provides database metadata.
- mysql manages user accounts and privileges.
- performance_schema monitors server performance.
- sys simplifies performance analysis.

The information_schema database was used to retrieve the table names, storage engines and estimated row counts of the Retail Inventory Management database.
