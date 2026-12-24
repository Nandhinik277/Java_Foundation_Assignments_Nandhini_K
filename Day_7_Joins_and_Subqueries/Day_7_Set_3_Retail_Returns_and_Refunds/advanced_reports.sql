USE retail_returns_db;

-- Query 1: Products with return rate above 10 percent

SELECT
    p.product_id,
    p.product_name,
    SUM(si.quantity) AS total_units_sold,
    COALESCE(SUM(r.return_quantity), 0) AS returned_units,
    ROUND(
        COALESCE(SUM(r.return_quantity), 0) * 100.0
        / SUM(si.quantity), 2
    ) AS return_rate_percentage
FROM products p
INNER JOIN sale_items si
    ON p.product_id = si.product_id
LEFT JOIN returns r
    ON si.sale_item_id = r.sale_item_id
GROUP BY p.product_id, p.product_name
HAVING return_rate_percentage > 10
ORDER BY return_rate_percentage DESC;


-- Query 2: Customers with returns but no refund

SELECT DISTINCT
    c.customer_id,
    c.customer_name,
    r.return_id,
    r.return_date,
    r.return_reason
FROM customers c
INNER JOIN sales s
    ON c.customer_id = s.customer_id
INNER JOIN sale_items si
    ON s.sale_id = si.sale_id
INNER JOIN returns r
    ON si.sale_item_id = r.sale_item_id
LEFT JOIN refunds rf
    ON r.return_id = rf.return_id
WHERE rf.refund_id IS NULL;


-- Query 3: Stores with the highest refund value

SELECT
    st.store_id,
    st.store_name,
    st.city,
    SUM(rf.refund_amount) AS total_refund_value
FROM stores st
INNER JOIN sales s
    ON st.store_id = s.store_id
INNER JOIN sale_items si
    ON s.sale_id = si.sale_id
INNER JOIN returns r
    ON si.sale_item_id = r.sale_item_id
INNER JOIN refunds rf
    ON r.return_id = rf.return_id
GROUP BY st.store_id, st.store_name, st.city
ORDER BY total_refund_value DESC;


-- Query 4: Employees and their managers (SELF JOIN)

SELECT
    e.employee_id,
    e.employee_name AS employee,
    e.designation,
    m.employee_name AS manager
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id
ORDER BY e.employee_id;


-- Query 5: Demonstrating the NOT IN NULL pitfall

-- This query intentionally returns no rows because
-- the subquery contains NULL.

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE c.customer_id NOT IN (
    SELECT s.customer_id
    FROM sales s

    UNION

    SELECT NULL
);


-- Correct solution using NOT EXISTS

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.customer_id = c.customer_id
);


-- Query 6: Stores with refunds greater than ANY
-- of the other stores in the same region

WITH store_refunds AS (
    SELECT
        st.store_id,
        st.store_name,
        st.region_id,
        COALESCE(SUM(rf.refund_amount), 0) AS total_refunds
    FROM stores st
    LEFT JOIN sales s
        ON st.store_id = s.store_id
    LEFT JOIN sale_items si
        ON s.sale_id = si.sale_id
    LEFT JOIN returns r
        ON si.sale_item_id = r.sale_item_id
    LEFT JOIN refunds rf
        ON r.return_id = rf.return_id
    GROUP BY st.store_id, st.store_name, st.region_id
)
SELECT
    sr.store_name,
    sr.total_refunds
FROM store_refunds sr
WHERE sr.total_refunds > ANY (
    SELECT other.total_refunds
    FROM store_refunds other
    WHERE other.region_id = sr.region_id
      AND other.store_id <> sr.store_id
);


-- Query 7: Stores with refunds greater than ALL
-- of the other stores in the same region

WITH store_refunds AS (
    SELECT
        st.store_id,
        st.store_name,
        st.region_id,
        COALESCE(SUM(rf.refund_amount), 0) AS total_refunds
    FROM stores st
    LEFT JOIN sales s
        ON st.store_id = s.store_id
    LEFT JOIN sale_items si
        ON s.sale_id = si.sale_id
    LEFT JOIN returns r
        ON si.sale_item_id = r.sale_item_id
    LEFT JOIN refunds rf
        ON r.return_id = rf.return_id
    GROUP BY st.store_id, st.store_name, st.region_id
)
SELECT
    sr.store_name,
    sr.total_refunds
FROM store_refunds sr
WHERE sr.total_refunds > ALL (
    SELECT other.total_refunds
    FROM store_refunds other
    WHERE other.region_id = sr.region_id
      AND other.store_id <> sr.store_id
);


-- Query 8: Store-wise return and refund summary

SELECT
    st.store_name,
    COUNT(DISTINCT r.return_id) AS total_returns,
    COUNT(DISTINCT rf.refund_id) AS processed_refunds,
    COALESCE(SUM(rf.refund_amount), 0) AS total_refund_amount
FROM stores st
LEFT JOIN sales s
    ON st.store_id = s.store_id
LEFT JOIN sale_items si
    ON s.sale_id = si.sale_id
LEFT JOIN returns r
    ON si.sale_item_id = r.sale_item_id
LEFT JOIN refunds rf
    ON r.return_id = rf.return_id
GROUP BY st.store_id, st.store_name
ORDER BY total_refund_amount DESC;


-- Query 9: Second-highest distinct refund amount per store
-- Nested correlated subquery

SELECT
    st.store_id,
    st.store_name,
    (
        SELECT MAX(rf1.refund_amount)
        FROM refunds rf1
        INNER JOIN returns r1
            ON rf1.return_id = r1.return_id
        INNER JOIN sale_items si1
            ON r1.sale_item_id = si1.sale_item_id
        INNER JOIN sales s1
            ON si1.sale_id = s1.sale_id
        WHERE s1.store_id = st.store_id
          AND rf1.refund_amount < (
              SELECT MAX(rf2.refund_amount)
              FROM refunds rf2
              INNER JOIN returns r2
                  ON rf2.return_id = r2.return_id
              INNER JOIN sale_items si2
                  ON r2.sale_item_id = si2.sale_item_id
              INNER JOIN sales s2
                  ON si2.sale_id = s2.sale_id
              WHERE s2.store_id = st.store_id
          )
    ) AS second_highest_refund
FROM stores st
ORDER BY st.store_id;


-- Query 10: Stores whose total refund value
-- is greater than the average store refund value
-- Nested subquery

SELECT
    st.store_id,
    st.store_name,
    COALESCE(SUM(rf.refund_amount), 0) AS total_refund_value
FROM stores st
LEFT JOIN sales s
    ON st.store_id = s.store_id
LEFT JOIN sale_items si
    ON s.sale_id = si.sale_id
LEFT JOIN returns r
    ON si.sale_item_id = r.sale_item_id
LEFT JOIN refunds rf
    ON r.return_id = rf.return_id
GROUP BY st.store_id, st.store_name
HAVING total_refund_value > (
    SELECT AVG(store_total)
    FROM (
        SELECT
            st2.store_id,
            COALESCE(SUM(rf2.refund_amount), 0) AS store_total
        FROM stores st2
        LEFT JOIN sales s2
            ON st2.store_id = s2.store_id
        LEFT JOIN sale_items si2
            ON s2.sale_id = si2.sale_id
        LEFT JOIN returns r2
            ON si2.sale_item_id = r2.sale_item_id
        LEFT JOIN refunds rf2
            ON r2.return_id = rf2.return_id
        GROUP BY st2.store_id
    ) AS store_averages
)
ORDER BY total_refund_value DESC;
