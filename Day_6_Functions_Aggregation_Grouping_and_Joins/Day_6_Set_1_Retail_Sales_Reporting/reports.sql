
USE retail_sales_reporting_db;

-- =====================================================
-- DAY 6 - SET 1: RETAIL SALES REPORTING
-- =====================================================


-- QUERY 1: TOP 5 PRODUCTS BY REVENUE

SELECT
    p.product_id,
    p.product_name,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;


-- QUERY 2: MONTH-WISE SALES

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS monthly_sales
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;


-- QUERY 3: CUSTOMERS WITH MORE THAN THREE ORDERS

SELECT
    c.customer_id,
    UPPER(CONCAT(c.first_name, ' ', c.last_name)) AS customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(o.order_id) > 3;


-- QUERY 4: AVERAGE BASKET VALUE PER CITY

SELECT
    c.city,
    ROUND(AVG(order_totals.order_value), 2) AS average_basket_value
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS order_value
    FROM order_items
    GROUP BY order_id
) order_totals
    ON o.order_id = order_totals.order_id
GROUP BY c.city
ORDER BY average_basket_value DESC;


-- QUERY 5: ORDERS WITHOUT PAYMENT (LEFT JOIN)

SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.order_date,
    o.order_status
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
LEFT JOIN payments p
    ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;


-- QUERY 6: CUSTOMERS WITH NO ORDERS

SELECT
    c.customer_id,
    UPPER(CONCAT(c.first_name, ' ', c.last_name)) AS customer_name,
    c.city,
    DATEDIFF('2025-12-31', c.created_at) AS customer_days
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- QUERY 7: PRODUCT-CATEGORY REVENUE SHARE

SELECT
    p.category,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS category_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price) * 100.0 /
        (SELECT SUM(quantity * unit_price) FROM order_items),
        2
    ) AS revenue_share_percentage
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;


-- QUERY 8: DAY WITH THE HIGHEST SALES

SELECT
    o.order_date,
    DATE_FORMAT(o.order_date, '%d-%b-%Y') AS formatted_date,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS daily_sales
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY daily_sales DESC
LIMIT 1;


-- =====================================================
-- TASK 2: STRING, DATE AND MATHEMATICAL FUNCTIONS
-- =====================================================

SELECT
    customer_id,
    UPPER(CONCAT(first_name, ' ', last_name)) AS customer_name,
    CONCAT(city, ' - India') AS customer_location,
    DATE_FORMAT(created_at, '%d-%b-%Y') AS registration_date,
    DATEDIFF('2025-12-31', created_at) AS membership_days,
    ROUND(DATEDIFF('2025-12-31', created_at) / 365, 1) AS membership_years
FROM customers;


-- =====================================================
-- TASK 3: NULL BEHAVIOUR IN AGGREGATE FUNCTIONS
-- =====================================================

SELECT
    COUNT(*) AS total_joined_rows,
    COUNT(p.payment_id) AS payment_count,
    COUNT(p.amount) AS non_null_amount_count,
    SUM(p.amount) AS total_payment_amount,
    AVG(p.amount) AS average_payment_amount
FROM orders o
LEFT JOIN payments p
    ON o.order_id = p.order_id;


-- Demonstrate NULL handling using COALESCE

SELECT
    o.order_id,
    COALESCE(p.amount, 0) AS payment_amount,
    COALESCE(p.payment_status, 'NOT PAID') AS payment_status
FROM orders o
LEFT JOIN payments p
    ON o.order_id = p.order_id
ORDER BY o.order_id;


-- =====================================================
-- TASK 4: WHERE VS HAVING
-- =====================================================

-- WHERE filters individual rows before grouping.

SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM orders
WHERE order_status = 'DELIVERED'
GROUP BY customer_id;


-- HAVING filters groups after aggregation.

SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 3;
