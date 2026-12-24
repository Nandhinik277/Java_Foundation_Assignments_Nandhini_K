USE bank_loan_db;

-- Query 1: Loans overdue by more than three instalments

SELECT
    l.loan_id,
    c.customer_name,
    b.branch_name,
    l.loan_type,
    l.overdue_installments
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
INNER JOIN branches b
    ON l.branch_id = b.branch_id
WHERE l.overdue_installments > 3
ORDER BY l.overdue_installments DESC;


-- Query 2: Customers with loans in more than one branch

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT l.branch_id) AS branch_count
FROM customers c
INNER JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1;


-- Query 3: Guarantors who are also borrowers (SELF JOIN)

SELECT DISTINCT
    g.customer_id AS guarantor_id,
    g.customer_name AS guarantor_name,
    b.customer_id AS borrower_id,
    b.customer_name AS borrower_name,
    lg.loan_id
FROM loan_guarantors lg
INNER JOIN customers g
    ON lg.guarantor_customer_id = g.customer_id
INNER JOIN loans l
    ON g.customer_id = l.customer_id
INNER JOIN customers b
    ON lg.guarantor_customer_id = b.customer_id
WHERE lg.guarantor_customer_id IN (
    SELECT customer_id FROM loans
)
ORDER BY lg.loan_id;


-- Query 4: Branches with no loans

SELECT
    b.branch_id,
    b.branch_name,
    b.city
FROM branches b
LEFT JOIN loans l
    ON b.branch_id = l.branch_id
WHERE l.loan_id IS NULL;


-- Query 5: Customers whose total loan exposure
-- exceeds the average customer exposure in their branch
-- Correlated subquery

SELECT
    c.customer_id,
    c.customer_name,
    l.branch_id,
    SUM(l.principal_amount) AS total_exposure
FROM customers c
INNER JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name, l.branch_id
HAVING SUM(l.principal_amount) > (
    SELECT AVG(x.customer_exposure)
    FROM (
        SELECT
            branch_id,
            customer_id,
            SUM(principal_amount) AS customer_exposure
        FROM loans
        GROUP BY branch_id, customer_id
    ) AS x
    WHERE x.branch_id = l.branch_id
);


-- Query 6: Same business question using a CTE
-- and an uncorrelated subquery for branch averages

WITH customer_exposure AS (
    SELECT
        customer_id,
        branch_id,
        SUM(principal_amount) AS total_exposure
    FROM loans
    GROUP BY customer_id, branch_id
),
branch_averages AS (
    SELECT
        branch_id,
        AVG(total_exposure) AS average_exposure
    FROM customer_exposure
    GROUP BY branch_id
)
SELECT
    c.customer_id,
    c.customer_name,
    ce.branch_id,
    ce.total_exposure,
    ba.average_exposure
FROM customer_exposure ce
INNER JOIN customers c
    ON ce.customer_id = c.customer_id
INNER JOIN branch_averages ba
    ON ce.branch_id = ba.branch_id
WHERE ce.total_exposure > ba.average_exposure;


-- Query 7: Customers who have at least one loan
-- Using EXISTS

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.customer_id = c.customer_id
);


-- Query 8: Customers with a loan but no repayment
-- in the last 60 days
-- Using EXISTS and NOT EXISTS

SELECT DISTINCT
    c.customer_id,
    c.customer_name,
    l.loan_id,
    l.loan_type
FROM customers c
INNER JOIN loans l
    ON c.customer_id = l.customer_id
WHERE EXISTS (
    SELECT 1
    FROM loans l2
    WHERE l2.customer_id = c.customer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM repayments r
    WHERE r.loan_id = l.loan_id
      AND r.repayment_date >= DATE_SUB(CURDATE(), INTERVAL 60 DAY)
);


-- Query 9: Branches whose highest loan is greater
-- than the average of all branch maximum loan amounts
-- Nested subquery

SELECT
    b.branch_id,
    b.branch_name,
    MAX(l.principal_amount) AS highest_loan
FROM branches b
INNER JOIN loans l
    ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
HAVING MAX(l.principal_amount) > (
    SELECT AVG(branch_maximum)
    FROM (
        SELECT
            branch_id,
            MAX(principal_amount) AS branch_maximum
        FROM loans
        GROUP BY branch_id
    ) AS branch_statistics
);

-- Query 10: Branch-wise loan and repayment summary

WITH loan_summary AS (
    SELECT
        branch_id,
        COUNT(*) AS total_loans,
        SUM(principal_amount) AS total_loan_amount
    FROM loans
    GROUP BY branch_id
),
repayment_summary AS (
    SELECT
        l.branch_id,
        SUM(r.amount) AS total_repayments
    FROM loans l
    INNER JOIN repayments r
        ON l.loan_id = r.loan_id
    GROUP BY l.branch_id
)
SELECT
    b.branch_name,
    COALESCE(ls.total_loans, 0) AS total_loans,
    COALESCE(ls.total_loan_amount, 0) AS total_loan_amount,
    COALESCE(rs.total_repayments, 0) AS total_repayments
FROM branches b
LEFT JOIN loan_summary ls
    ON b.branch_id = ls.branch_id
LEFT JOIN repayment_summary rs
    ON b.branch_id = rs.branch_id
ORDER BY total_loan_amount DESC;
