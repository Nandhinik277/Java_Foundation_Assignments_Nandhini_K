# Task 1 – Normalisation and ER Diagram

## 1. Original De-normalised Structure

The bank originally maintained account information in a single spreadsheet containing:

- Customer
- Address
- Account Number
- Account Type
- Branch
- Relationship Manager
- Balance

This structure combines customer, branch, manager and account information in one place. It can lead to duplicate data and database anomalies.

## 2. Functional Dependencies

The following functional dependencies are identified:

- Customer_ID → Customer_Name, Customer_Address
- Account_Number → Customer_ID, Account_Type, Branch_ID, Manager_ID, Balance, Opened_Date
- Branch_ID → Branch_Name, Branch_Address
- Manager_ID → Manager_Name, Branch_ID

Each account number uniquely identifies an account. Each manager belongs to a particular branch.

## 3. Normalisation Process

### First Normal Form (1NF)

The original spreadsheet is converted into 1NF by:

- Ensuring every column contains atomic values.
- Removing repeating groups.
- Assigning a unique identifier to each customer, branch, manager and account.
- Storing one account record per row.

### Second Normal Form (2NF)

The database is converted into 2NF by:

- Identifying primary keys for each entity.
- Separating customer information from account information.
- Separating branch and relationship manager information from account records.
- Ensuring non-key attributes depend on the complete primary key.

Since the selected primary keys are single-column keys, partial dependencies do not exist in the individual tables.

### Third Normal Form (3NF)

To achieve 3NF:

- Customer details are stored in the customers table.
- Branch information is stored in the branches table.
- Relationship manager information is stored in the relationship_managers table.
- Account-specific information is stored in the accounts table.

This removes transitive dependencies from the account records.

## 4. Candidate Keys

A candidate key is a minimal attribute or combination of attributes that uniquely identifies a record.

| Table | Candidate Key |
|---|---|
| customers | customer_id |
| branches | branch_id |
| relationship_managers | manager_id |
| accounts | account_id, account_number |

Both account_id and account_number uniquely identify an account. They are candidate keys, and account_id is selected as the primary key.

## 5. Composite Keys

A composite key consists of two or more columns used together to uniquely identify a record.

In this database, the accounts table does not require a composite primary key because every account has a unique account_id and account_number.

The combination of customer_id and branch_id is not guaranteed to be unique because a customer may maintain multiple accounts at the same branch.

## 6. BCNF Consideration

Boyce-Codd Normal Form (BCNF) requires every determinant in a non-trivial functional dependency to be a candidate key.

In this design:

- customer_id determines customer details.
- branch_id determines branch details.
- manager_id determines manager details.
- account_id and account_number each uniquely identify account details.

All identified determinants are candidate keys in their respective tables. Therefore, the design satisfies BCNF under the stated functional dependencies.

## 7. Final Normalised Tables

The final database contains four tables:

1. **customers:** customer_id, customer_name, customer_address.
2. **branches:** branch_id, branch_name, branch_address.
3. **relationship_managers:** manager_id, manager_name, branch_id.
4. **accounts:** account_id, account_number, customer_id, account_type, branch_id, manager_id, balance, opened_date.

## 8. Relationships

- One customer can have multiple accounts.
- One branch can manage multiple accounts.
- One branch can have multiple relationship managers.
- One relationship manager can manage multiple accounts.

## 9. Conclusion

The original bank spreadsheet is decomposed into four related tables to achieve 3NF and BCNF under the identified functional dependencies. Candidate keys and foreign keys maintain uniqueness and referential integrity. The normalised structure reduces redundancy and prevents insertion, update and deletion anomalies.
