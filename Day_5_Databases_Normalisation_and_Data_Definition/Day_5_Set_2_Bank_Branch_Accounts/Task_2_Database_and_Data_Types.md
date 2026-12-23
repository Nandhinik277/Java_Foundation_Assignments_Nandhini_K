# Task 2 – Database Creation and Data Types

## 1. Objective

The objective is to create a bank branch account database using MySQL with AUTO_INCREMENT primary keys, UNIQUE account numbers and CHECK constraints.

The database is designed to maintain customer details, branch information, relationship managers and bank accounts.

## 2. Database Creation

The database is created using the following SQL statement:

```sql
CREATE DATABASE IF NOT EXISTS bank_branch_accounts_db;

USE bank_branch_accounts_db;
```

The IF NOT EXISTS condition prevents an error if the database already exists.

## 3. Tables Created

The database contains four tables:

1. **customers:** Stores customer names and addresses.
2. **branches:** Stores bank branch names and addresses.
3. **relationship_managers:** Stores manager details and their assigned branches.
4. **accounts:** Stores account numbers, account types, balances and related customer, branch and manager details.

## 4. AUTO_INCREMENT Primary Keys

The following columns use AUTO_INCREMENT:

- customers.customer_id
- branches.branch_id
- relationship_managers.manager_id
- accounts.account_id

AUTO_INCREMENT automatically generates a unique numeric identifier whenever a new record is inserted without specifying the ID.

## 5. UNIQUE Account Numbers

The account_number column in the accounts table uses the UNIQUE constraint.

This ensures that two bank accounts cannot have the same account number.

```sql
account_number VARCHAR(20) NOT NULL UNIQUE
```

## 6. CHECK Constraints

Two CHECK constraints are used in the accounts table.

### Balance Constraint

```sql
CHECK (balance >= 0)
```

This prevents negative account balances.

### Account Type Constraint

```sql
CHECK (account_type IN ('Savings', 'Current', 'Fixed Deposit'))
```

This restricts account types to the three supported values.

## 7. Data Type Justification

| Column | Data Type | Reason |
|---|---|---|
| customer_id | INT | Stores numeric customer identifiers. |
| customer_name | VARCHAR(150) | Stores customer names with variable length. |
| customer_address | VARCHAR(255) | Stores customer addresses. |
| branch_name | VARCHAR(100) | Stores branch names. |
| account_id | INT | Stores automatically generated account identifiers. |
| account_number | VARCHAR(20) | Stores account numbers as character strings. |
| account_type | VARCHAR(30) | Stores account categories. |
| balance | DECIMAL(15,2) | Stores monetary values accurately with two decimal places. |
| opened_date | DATE | Stores account opening dates. |

## 8. Why DECIMAL Is Used for Money

The DECIMAL(15,2) data type is used for the account balance because financial values require exact decimal precision.

- It supports up to 15 total digits.
- It allows 2 digits after the decimal point.
- It avoids floating-point approximation errors associated with FLOAT and DOUBLE.

For example, an account balance can be stored as 125000.50.

## 9. Foreign Key Relationships

The following foreign keys are created:

- accounts.customer_id references customers.customer_id.
- accounts.branch_id references branches.branch_id.
- accounts.manager_id references relationship_managers.manager_id.
- relationship_managers.branch_id references branches.branch_id.

All foreign keys use ON DELETE RESTRICT and ON UPDATE CASCADE.

## 10. Storage Engine

All tables use the InnoDB storage engine.

InnoDB supports foreign keys, transactions and referential integrity.

## 11. Conclusion

The bank branch account database uses suitable MySQL data types and constraints to maintain accurate financial information. AUTO_INCREMENT simplifies identifier generation, UNIQUE prevents duplicate account numbers, and CHECK constraints protect account data from invalid values.
