# Day 7 – Set 2: Bank Loan Portfolio

## Database Details

**Database:** `bank_loan_db`

**Tables:**
- branches
- customers
- loans
- repayments
- loan_guarantors

**Sample Data:**
- 4 branches
- 8 customers
- 10 loans
- 10 repayment records
- 8 guarantor relationships

---

## Query 1 – Loans Overdue by More Than Three Instalments

**Purpose:** Identifies loans having more than three overdue instalments.

**Expected output:** 3 records.

| Loan ID | Customer | Overdue Instalments |
|---:|---|---:|
| 104 | Karthik Raj | 5 |
| 101 | Arun Kumar | 4 |
| 108 | Vijay Anand | 4 |

## Query 2 – Customers with Loans in Multiple Branches

**Purpose:** Finds customers who have loans in more than one branch.

**Expected output:** 2 records.

| Customer | Number of Branches |
|---|---:|
| Arun Kumar | 2 |
| Karthik Raj | 2 |

## Query 3 – Guarantors Who Are Also Borrowers

**Purpose:** Identifies customers who act as guarantors and also have loans.

**Expected output:** 7 records.

The query excludes Anitha Devi because she is a guarantor but does not have a loan.

## Query 4 – Branches Without Loans

**Purpose:** Identifies branches that have no associated loan records.

**Expected output:** 1 record.

| Branch | City |
|---|---|
| Madurai Branch | Madurai |

## Query 5 – Customer Exposure Above Branch Average

**Purpose:** Uses a correlated subquery to compare customer loan exposure against the average customer exposure in the same branch.

**Expected output:** 3 records.

| Customer | Branch | Total Exposure |
|---|---|---:|
| Arun Kumar | Chennai Main Branch | 25,00,000 |
| Karthik Raj | Coimbatore Branch | 15,00,000 |
| Rahul Verma | Bangalore Branch | 32,00,000 |

## Query 6 – Uncorrelated Subquery Using CTE

**Purpose:** Calculates customer exposure and branch averages separately, then compares the results.

**Expected output:** 3 records.

The same three customers from Query 5 should appear.

## Query 7 – Customers Who Have Loans

**Purpose:** Uses EXISTS to find customers with at least one loan.

**Expected output:** 8 records.

All eight sample customers have at least one loan.

## Query 8 – Loans Without Repayments in the Last 60 Days

**Purpose:** Uses EXISTS and NOT EXISTS to find loans without recent repayment records.

**Expected output:** 5 records.

| Loan ID | Customer |
|---:|---|
| 103 | Arun Kumar |
| 104 | Karthik Raj |
| 107 | Meena Lakshmi |
| 108 | Vijay Anand |
| 110 | Karthik Raj |

The result depends on the date when the query is executed.

## Query 9 – Branches with Highest Loans Above Average

**Purpose:** Uses a nested subquery to compare each branch's highest loan with the average of all branch maximum loan amounts.

**Expected output:** 2 records.

| Branch | Highest Loan |
|---|---:|
| Chennai Main Branch | 25,00,000 |
| Bangalore Branch | 32,00,000 |

## Query 10 – Branch-wise Loan and Repayment Summary

**Purpose:** Calculates total loans, loan amounts and repayments for every branch.

**Expected output:** 4 records.

| Branch | Total Loans | Total Loan Amount | Total Repayments |
|---|---:|---:|---:|
| Bangalore Branch | 3 | 49,00,000 | 69,000 |
| Chennai Main Branch | 4 | 34,50,000 | 75,000 |
| Coimbatore Branch | 3 | 32,00,000 | 68,000 |
| Madurai Branch | 0 | 0 | 0 |

---

## SQL Concepts Demonstrated

- INNER JOIN
- LEFT JOIN
- SELF JOIN
- Correlated subqueries
- Uncorrelated subqueries
- EXISTS and NOT EXISTS
- Nested subqueries
- Common Table Expressions (CTEs)
- GROUP BY and HAVING
- Aggregate functions
- COALESCE()
- DATE_SUB()

## Conclusion

This assignment demonstrates advanced SQL techniques for banking loan analysis. The queries identify overdue loans, analyse customer exposure, evaluate guarantor relationships, detect branches without loans and monitor repayment activity.
