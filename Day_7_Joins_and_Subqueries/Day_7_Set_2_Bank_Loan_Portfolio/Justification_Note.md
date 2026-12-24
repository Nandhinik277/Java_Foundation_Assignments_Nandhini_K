# Day 7 – Set 2: Bank Loan Portfolio

## Join and Subquery Justification

### 1. Join Selection

| Query | Business Question | Join / Technique | Reason |
|---|---|---|---|
| 1 | Loans overdue by more than three instalments | INNER JOIN | Retrieves matching customer and branch information for loans. |
| 2 | Customers with loans in multiple branches | INNER JOIN | Combines customer and loan records to count distinct branches. |
| 3 | Guarantors who are also borrowers | SELF JOIN / INNER JOIN | Connects guarantor customer records with borrower loan records. |
| 4 | Branches without loans | LEFT JOIN | Preserves every branch and identifies unmatched loans. |
| 5 | Customer exposure above branch average | Correlated subquery | Calculates the average exposure for the current loan branch. |
| 6 | Customer exposure above branch average | CTE and JOIN | Separates customer exposure and branch average calculations. |
| 7 | Customers who have loans | EXISTS | Checks whether at least one loan exists for each customer. |
| 8 | Loans without recent repayments | EXISTS and NOT EXISTS | Checks loan existence and absence of recent repayment records. |
| 9 | Branches with high-value loans | Nested subquery | Compares branch maximums against the average of all branch maximums. |
| 10 | Branch-wise loan and repayment summary | LEFT JOIN | Includes branches even when they do not have loans or repayments. |

## 2. Correlated and Uncorrelated Subqueries

### Correlated Subquery

Query 5 calculates the average customer loan exposure for the same branch as the current customer.

The inner query depends on the branch ID from the outer query.

### Uncorrelated Subquery

Query 6 calculates branch-wise customer exposure averages using separate CTEs.

The branch averages are calculated independently and then joined with customer exposure records.

## 3. EXISTS and NOT EXISTS

- EXISTS checks whether a customer has at least one loan.
- NOT EXISTS checks whether a loan has no repayment within the previous 60 days.
- These operators are useful when checking the presence or absence of related records.

## 4. Nested Subquery

Query 9 calculates the maximum loan amount for each branch and compares it against the average of all branch maximums.

This demonstrates nested aggregation and subquery usage.

## 5. Performance Considerations

For a larger banking database:

- Create indexes on customer_id, branch_id and loan_id.
- Index repayment_date for recent repayment searches.
- Avoid unnecessary SELECT * operations.
- Use EXPLAIN to examine query execution plans.
- Use EXISTS when only the existence of related records needs to be checked.
- Avoid unnecessary DISTINCT operations.
- Consider composite indexes for frequently used filtering conditions.

## Conclusion

This assignment demonstrates INNER JOIN, LEFT JOIN, SELF JOIN, correlated and uncorrelated subqueries, EXISTS, NOT EXISTS and nested subqueries through practical banking scenarios.
