# Task 5 – ALTER TABLE Operations

## 1. Objective

The objective of this task is to modify an existing database table using ALTER TABLE statements.

The operations include:

- Adding a new column named kyc_status.
- Renaming an existing table.
- Dropping an existing constraint.
- Verifying the changes after each operation.

## 2. Add a New Column

The ALTER TABLE command is used to add a new column to the accounts table.

**SQL Query:**

```sql
USE bank_branch_accounts_db;

ALTER TABLE accounts
ADD COLUMN kyc_status VARCHAR(20) NOT NULL DEFAULT 'PENDING';
```

Verify the new column:

```sql
DESCRIBE accounts;
```

**Expected Result:**

The accounts table now contains an additional column named kyc_status.

Existing account records automatically receive the default value 'PENDING'.

## 3. Update KYC Status

The UPDATE statement can be used to modify the KYC status of an account.

**SQL Query:**

```sql
UPDATE accounts
SET kyc_status = 'VERIFIED'
WHERE account_number = 'ACC100001';
```

Verify:

```sql
SELECT account_number, kyc_status
FROM accounts;
```

**Explanation:**

The KYC status of the selected account is changed from PENDING to VERIFIED.

## 4. Rename an Existing Table

The RENAME TABLE statement changes the name of an existing table.

**SQL Query:**

```sql
RENAME TABLE relationship_managers
TO bank_relationship_managers;
```

Verify the renamed table:

```sql
SHOW TABLES;
```

**Explanation:**

The table relationship_managers is renamed to bank_relationship_managers.

The existing records and table structure are retained.

MySQL also updates foreign key references associated with the renamed table.

## 5. Drop an Existing Constraint

The ALTER TABLE command can remove an existing constraint.

In this task, the account_type CHECK constraint is removed.

**SQL Query:**

```sql
ALTER TABLE accounts
DROP CHECK chk_account_type;
```

Verify the table definition:

```sql
SHOW CREATE TABLE accounts;
```

**Explanation:**

The chk_account_type constraint is removed from the accounts table.

After removing this constraint, MySQL no longer enforces the original restriction on the allowed account types.

The balance CHECK constraint and foreign key constraints remain unchanged.

## 6. Verify All Changes

Execute the following queries to verify the modifications.

```sql
DESCRIBE accounts;

SHOW TABLES;

SHOW CREATE TABLE accounts;

SELECT account_number, kyc_status
FROM accounts;
```

## 7. Summary of ALTER TABLE Operations

| Operation | SQL Command | Effect |
|---|---|---|
| Add Column | ADD COLUMN | Adds kyc_status to accounts |
| Rename Table | RENAME TABLE | Changes relationship_managers to bank_relationship_managers |
| Drop Constraint | DROP CHECK | Removes chk_account_type |
| Modify Records | UPDATE | Changes the KYC status |

## 8. Conclusion

ALTER TABLE provides a way to modify existing database structures without recreating the entire database.

In this task:

- A kyc_status column was added with a default value.
- The relationship managers table was renamed.
- The account_type CHECK constraint was removed.
- The modifications were verified using DESCRIBE, SHOW TABLES and SHOW CREATE TABLE.

These operations demonstrate how database structures can be modified as business requirements change.
