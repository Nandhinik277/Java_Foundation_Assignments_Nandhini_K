# Task 4 – DML and Data Retrieval

## Objective

To insert, update and delete bank account records using DML commands and retrieve account details using the SQL operators AND, OR, IN, BETWEEN and LIKE.

## 1. Insert a New Account

The INSERT command is used to add a new record to the accounts table.

```sql
USE bank_branch_accounts_db;

INSERT INTO accounts
(account_number, customer_id, account_type, branch_id, manager_id, balance, opened_date)
VALUES
('ACC100011', 1, 'Savings', 1, 1, 25000.00, '2026-11-15');

SELECT * FROM accounts
WHERE account_number = 'ACC100011';
```

**Explanation:**

- A new savings account is inserted for customer ID 1.
- The account is assigned to branch ID 1 and manager ID 1.
- The initial balance is ₹25,000.
- The SELECT statement verifies the inserted record.

## 2. Update an Existing Account

The UPDATE command modifies existing records.

```sql
UPDATE accounts
SET balance = 30000.00
WHERE account_number = 'ACC100011';

SELECT account_number, balance
FROM accounts
WHERE account_number = 'ACC100011';
```

**Explanation:**

The balance of account ACC100011 is updated from ₹25,000 to ₹30,000.

The WHERE condition ensures that only the specified account is updated.

## 3. Delete an Account

The DELETE command removes a record from a table.

```sql
DELETE FROM accounts
WHERE account_number = 'ACC100011';

SELECT * FROM accounts
WHERE account_number = 'ACC100011';
```

**Explanation:**

The account ACC100011 is deleted from the accounts table.

The final SELECT statement returns no records, confirming that the account has been deleted.

## 4. Retrieve Accounts Using AND

The AND operator returns records only when all specified conditions are true.

```sql
SELECT account_number, account_type, balance, branch_id
FROM accounts
WHERE branch_id = 1
AND balance > 50000;
```

**Explanation:**

This query retrieves accounts belonging to branch ID 1 with a balance greater than ₹50,000.

## 5. Retrieve Accounts Using OR

The OR operator returns records when at least one specified condition is true.

```sql
SELECT account_number, account_type, balance
FROM accounts
WHERE account_type = 'Savings'
OR account_type = 'Current';
```

**Explanation:**

This query retrieves accounts that are either Savings or Current accounts.

## 6. Retrieve Accounts Using IN

The IN operator checks whether a value matches any value in a specified list.

```sql
SELECT account_number, account_type, balance
FROM accounts
WHERE account_type IN ('Savings', 'Fixed Deposit');
```

**Explanation:**

This query retrieves all Savings and Fixed Deposit accounts.

## 7. Retrieve Accounts Using BETWEEN

The BETWEEN operator retrieves records within a specified range, including both boundary values.

For this assignment, the last completed quarter is assumed to be Q3 2026 (1 July 2026 to 30 September 2026).

The minimum balance threshold is ₹50,000.

```sql
SELECT account_number, account_type, balance, opened_date
FROM accounts
WHERE opened_date BETWEEN '2026-07-01' AND '2026-09-30'
AND balance > 50000
ORDER BY opened_date;
```

**Explanation:**

This query retrieves accounts that:

- Were opened between 1 July 2026 and 30 September 2026.
- Have a balance greater than ₹50,000.

Based on the provided seed data, the qualifying accounts are:

| Account Number | Account Type | Balance | Opened Date |
|---|---|---:|---|
| ACC100001 | Savings | 75,000.00 | 2026-07-10 |
| ACC100002 | Current | 125,000.00 | 2026-08-15 |
| ACC100003 | Fixed Deposit | 200,000.00 | 2026-09-05 |
| ACC100005 | Current | 90,000.00 | 2026-09-18 |
| ACC100008 | Savings | 65,000.00 | 2026-08-25 |
| ACC100010 | Savings | 110,000.00 | 2026-07-28 |

Accounts with a balance of ₹50,000 or less are excluded.

## 8. Retrieve Accounts Using LIKE

The LIKE operator searches for records matching a specified pattern.

```sql
SELECT account_number, account_type, balance
FROM accounts
WHERE account_number LIKE 'ACC10000%';
```

**Explanation:**

The percentage symbol (%) represents zero or more characters.

This query retrieves account numbers beginning with ACC10000.

## 9. Summary of SQL Operators

| Operator | Purpose |
|---|---|
| AND | All conditions must be true |
| OR | At least one condition must be true |
| IN | Matches any value in a specified list |
| BETWEEN | Checks whether a value falls within a range |
| LIKE | Searches for a specified pattern |

## Conclusion

DML commands were used to insert, update and delete bank account records. Retrieval queries were written using AND, OR, IN, BETWEEN and LIKE operators.

The queries demonstrate how SQL can be used to manage bank account information and retrieve accounts based on branch, account type, balance, account number and opening date.
