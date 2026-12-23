
-- Database: insurance_policy_reporting_db

USE insurance_policy_reporting_db;

-- QUERY 1: Policies Expiring in the Next 30 Days
-- INNER JOIN: Retrieves matching customer details.

SELECT
    p.policy_id,
    CONCAT(SUBSTRING(p.policy_number, 1, 3), '****',
           SUBSTRING(p.policy_number, -2)) AS masked_policy_number,
    c.customer_name,
    p.expiry_date,
    DATEDIFF(p.expiry_date, CURDATE()) AS days_remaining
FROM policies p
INNER JOIN customers c
    ON p.customer_id = c.customer_id
WHERE p.policy_status = 'ACTIVE'
AND p.expiry_date BETWEEN CURDATE()
AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
ORDER BY p.expiry_date;


-- QUERY 2: Premium per Product
-- INNER JOIN: Combines premiums, policies and products.

SELECT
    pr.product_name,
    ROUND(SUM(pm.premium_amount), 2) AS total_premium,
    COUNT(pm.premium_id) AS total_payments
FROM premiums pm
INNER JOIN policies p
    ON pm.policy_id = p.policy_id
INNER JOIN products pr
    ON p.product_id = pr.product_id
GROUP BY pr.product_id, pr.product_name
ORDER BY total_premium DESC;


-- QUERY 3: Customers with More Than One Active Policy
-- INNER JOIN: Matches customers with their active policies.
-- HAVING filters aggregated customer groups.

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(p.policy_id) AS active_policy_count
FROM customers c
INNER JOIN policies p
    ON c.customer_id = p.customer_id
WHERE p.policy_status = 'ACTIVE'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(p.policy_id) > 1
ORDER BY active_policy_count DESC;


-- QUERY 4: Claim Ratio per Product
-- Separate aggregate subqueries prevent duplicate totals
-- when joining multiple one-to-many tables.

SELECT
    pr.product_name,
    ROUND(COALESCE(cl.total_claims, 0), 2) AS total_claims,
    COALESCE(pm.total_premiums, 0) AS total_premiums,
    ROUND(
        COALESCE(cl.total_claims, 0) /
        NULLIF(pm.total_premiums, 0) * 100,
        2
    ) AS claim_ratio_percentage
FROM products pr
LEFT JOIN (
    SELECT
        p.product_id,
        SUM(c.claim_amount) AS total_claims
    FROM policies p
    INNER JOIN claims c
        ON p.policy_id = c.policy_id
    GROUP BY p.product_id
) cl
    ON pr.product_id = cl.product_id
LEFT JOIN (
    SELECT
        p.product_id,
        SUM(pm.premium_amount) AS total_premiums
    FROM policies p
    INNER JOIN premiums pm
        ON p.policy_id = pm.policy_id
    GROUP BY p.product_id
) pm
    ON pr.product_id = pm.product_id
ORDER BY claim_ratio_percentage DESC;


-- QUERY 5: Policies Without Claims
-- LEFT JOIN: Preserves policies even when no claim exists.

SELECT
    p.policy_id,
    p.policy_number,
    c.customer_name,
    pr.product_name,
    p.policy_status
FROM policies p
INNER JOIN customers c
    ON p.customer_id = c.customer_id
INNER JOIN products pr
    ON p.product_id = pr.product_id
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL
ORDER BY p.policy_id;


-- QUERY 6: Average Premium by Customer Age Band
-- CROSS JOIN: Generates every age band.
-- LEFT JOIN: Includes age bands even if they have no customers.

SELECT
    bands.age_band,
    ROUND(AVG(p.premium_amount), 2) AS average_premium,
    COUNT(DISTINCT c.customer_id) AS customer_count
FROM (
    SELECT 18 AS min_age, 30 AS max_age, '18-30' AS age_band
    UNION ALL
    SELECT 31, 45, '31-45'
    UNION ALL
    SELECT 46, 60, '46-60'
    UNION ALL
    SELECT 61, 120, 'Above 60'
) bands
CROSS JOIN customers c
LEFT JOIN policies p
    ON c.customer_id = p.customer_id
    AND p.policy_status = 'ACTIVE'
    AND TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE())
        BETWEEN bands.min_age AND bands.max_age
GROUP BY bands.age_band, bands.min_age
ORDER BY bands.min_age;


-- QUERY 7: Monthly New Policies
-- DATE_FORMAT: Groups policy creation dates by month.

SELECT
    DATE_FORMAT(start_date, '%Y-%m') AS policy_month,
    COUNT(*) AS new_policy_count,
    ROUND(SUM(premium_amount), 2) AS total_premium
FROM policies
GROUP BY DATE_FORMAT(start_date, '%Y-%m')
ORDER BY policy_month;


-- QUERY 8: Top 5 Agents by Premium
-- INNER JOIN: Retrieves agents with their policy records.

SELECT
    a.agent_id,
    a.agent_name,
    a.branch,
    COUNT(p.policy_id) AS policies_sold,
    ROUND(SUM(p.premium_amount), 2) AS total_premium
FROM agents a
INNER JOIN policies p
    ON a.agent_id = p.agent_id
GROUP BY a.agent_id, a.agent_name, a.branch
ORDER BY total_premium DESC
LIMIT 5;
