# Task 3 – Difference Between DROP, TRUNCATE and DELETE

## 1. Objective

The objective is to understand the differences between DROP, TRUNCATE and DELETE commands in MySQL by executing them on a separate test table.

The operations are compared based on their effects on table structure, records, AUTO_INCREMENT values and transaction rollback.

## 2. Create a Test Table

The following SQL statement creates a separate table for testing.

```sql
USE bank_branch_accounts_db;

CREATE TABLE account_test (
    test_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    balance DECIMAL(12,2) NOT NULL
) ENGINE = InnoDB;
```

## 3. Insert Sample Records

```sql
INSERT INTO account_test (customer_name, balance)
VALUES
('Arun', 5000.00),
('Priya', 10000.00),
('Rahul', 15000.00);
```

Display the inserted records:

```sql
SELECT * FROM account_test;
```

Expected Result:

| test_id | customer_name | balance |
|---:|---|---:|
| 1 | Arun | 5000.00 |
| 2 | Priya | 10000.00 |
| 3 | Rahul | 15000.00 |

## 4. DELETE Command

DELETE removes selected records or all records from a table without removing the table structure.

### Execute DELETE

```sql
DELETE FROM account_test
WHERE test_id = 2;
```

Verify:

```sql
SELECT * FROM account_test;
```

Expected Result:

| test_id | customer_name | balance |
|---:|---|---:|
| 1 | Arun | 5000.00 |
| 3 | Rahul | 15000.00 |

Insert another record:

```sql
INSERT INTO account_test (customer_name, balance)
VALUES ('Meena', 8000.00);

SELECT * FROM account_test;
```

The newly generated test_id will be 4.

## 5. TRUNCATE Command

TRUNCATE removes all records from a table but retains its structure.

First, execute:

```sql
TRUNCATE TABLE account_test;
```

Verify:

```sql
SELECT * FROM account_test;
```

Expected Result:

No rows returned.

Insert a new record:

```sql
INSERT INTO account_test (customer_name, balance)
VALUES ('Karthik', 12000.00);

SELECT * FROM account_test;
```

Expected Result:

| test_id | customer_name | balance |
|---:|---|---:|
| 1 | Karthik | 12000.00 |

TRUNCATE resets the AUTO_INCREMENT counter to its initial value.

## 6. DROP Command

DROP removes the entire table, including its records and structure.

Execute:

```sql
DROP TABLE account_test;
```

Verify:

```sql
SHOW TABLES;
```

The account_test table will no longer appear in the table list.

## 7. Test Transaction Rollback with DELETE

Create the test table again.

```sql
CREATE TABLE account_test (
    test_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    balance DECIMAL(12,2) NOT NULL
) ENGINE = InnoDB;
```

Insert sample records:

```sql
INSERT INTO account_test (customer_name, balance)
VALUES
('Arun', 5000.00),
('Priya', 10000.00),
('Rahul', 15000.00);
```

Start a transaction:

```sql
START TRANSACTION;

DELETE FROM account_test
WHERE test_id = 1;

SELECT * FROM account_test;
```

Rollback the transaction:

```sql
ROLLBACK;

SELECT * FROM account_test;
```

Expected Result:

All three original records will be restored because DELETE is transactional in InnoDB when executed inside an active transaction.

## 8. Transaction Rollback with TRUNCATE and DROP

TRUNCATE and DROP are DDL operations in MySQL.

They cause an implicit commit and cannot be undone using ROLLBACK.

Therefore, DELETE supports transaction rollback, whereas TRUNCATE and DROP do not.

## 9. Comparison Table

| Feature | DELETE | TRUNCATE | DROP |
|---|---|---|---|
| Command Type | DML | DDL | DDL |
| Removes Records | Yes | Yes, all | Yes |
| Removes Table Structure | No | No | Yes |
| WHERE Clause | Supported | Not supported | Not supported |
| AUTO_INCREMENT | Not reset by ordinary DELETE | Reset | Table removed |
| Rollback | Supported in InnoDB transactions | No | No |
| Table Available Afterwards | Yes | Yes | No |

## 10. Conclusion

DELETE, TRUNCATE and DROP perform different database operations.

- DELETE removes selected records and supports rollback in InnoDB transactions.
- TRUNCATE removes all records and resets the AUTO_INCREMENT counter.
- DROP removes the complete table, including its structure and data.

These commands are useful for different database management requirements. A separate test table was used to avoid affecting the actual bank account records.
