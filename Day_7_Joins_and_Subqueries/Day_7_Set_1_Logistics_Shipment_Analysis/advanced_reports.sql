USE logistics_shipment_db;

-- DAY 7 - SET 1
-- LOGISTICS SHIPMENT ANALYSIS
-- ============================================

-- QUERY 1:
-- Shipments delayed by more than two days
-- INNER JOIN connects shipments with carriers and customers.

SELECT
    s.shipment_id,
    c.customer_name,
    cr.carrier_name,
    s.shipment_date,
    s.promised_delivery,
    s.actual_delivery,
    DATEDIFF(s.actual_delivery, s.promised_delivery)
        AS delay_days
FROM shipments s
INNER JOIN customers c
    ON s.customer_id = c.customer_id
INNER JOIN carriers cr
    ON s.carrier_id = cr.carrier_id
WHERE s.actual_delivery IS NOT NULL
  AND DATEDIFF(s.actual_delivery, s.promised_delivery) > 2
ORDER BY delay_days DESC;


-- QUERY 2:
-- Hubs with no outbound shipments
-- LEFT JOIN retains all hubs, including unmatched hubs.

SELECT
    h.hub_id,
    h.hub_name,
    h.city
FROM hubs h
LEFT JOIN shipments s
    ON h.hub_id = s.origin_hub_id
WHERE s.shipment_id IS NULL;


-- QUERY 3:
-- Employees and their supervisors
-- SELF JOIN connects employees to other employees.

SELECT
    e.employee_id,
    e.employee_name,
    e.designation,
    COALESCE(m.employee_name, 'No Supervisor')
        AS supervisor_name
FROM employees e
LEFT JOIN employees m
    ON e.supervisor_id = m.employee_id
ORDER BY e.employee_id;


-- QUERY 4:
-- Complete shipment information
-- INNER JOIN retrieves matching customer, carrier and hub details.

SELECT
    s.shipment_id,
    c.customer_name,
    cr.carrier_name,
    oh.hub_name AS origin_hub,
    dh.hub_name AS destination_hub,
    s.shipping_cost,
    s.shipment_status
FROM shipments s
INNER JOIN customers c
    ON s.customer_id = c.customer_id
INNER JOIN carriers cr
    ON s.carrier_id = cr.carrier_id
INNER JOIN hubs oh
    ON s.origin_hub_id = oh.hub_id
INNER JOIN hubs dh
    ON s.destination_hub_id = dh.hub_id
ORDER BY s.shipment_id;


-- QUERY 5:
-- Customers who shipped to the Mumbai Hub
-- IN checks customer IDs returned by a subquery.

SELECT
    customer_id,
    customer_name,
    city
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM shipments
    WHERE destination_hub_id = 5
);


-- QUERY 6:
-- Customers who shipped to every hub
-- Nested NOT EXISTS checks that no hub is missing
-- from the customer's shipment destinations.

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM hubs h
    WHERE NOT EXISTS (
        SELECT 1
        FROM shipments s
        WHERE s.customer_id = c.customer_id
          AND s.destination_hub_id = h.hub_id
    )
);


-- QUERY 7:
-- Carriers whose average delivery delay is
-- greater than the overall average delay.
-- ALL compares carrier averages against the overall average.

SELECT
    cr.carrier_id,
    cr.carrier_name,
    ROUND(
        AVG(DATEDIFF(
            s.actual_delivery,
            s.promised_delivery
        )), 2
    ) AS average_delay_days
FROM carriers cr
INNER JOIN shipments s
    ON cr.carrier_id = s.carrier_id
WHERE s.actual_delivery IS NOT NULL
GROUP BY cr.carrier_id, cr.carrier_name
HAVING AVG(
    DATEDIFF(s.actual_delivery, s.promised_delivery)
) > ALL (
    SELECT AVG(
        DATEDIFF(actual_delivery, promised_delivery)
    )
    FROM shipments
    WHERE actual_delivery IS NOT NULL
);


-- QUERY 8:
-- Shipments whose shipping cost is greater than
-- at least one shipment originating from Coimbatore.
-- ANY compares against at least one value.

SELECT
    shipment_id,
    shipping_cost,
    origin_hub_id
FROM shipments
WHERE shipping_cost > ANY (
    SELECT shipping_cost
    FROM shipments
    WHERE origin_hub_id = 2
)
ORDER BY shipping_cost DESC;


-- QUERY 9:
-- Customers having at least one delivery event.
-- EXISTS checks whether matching shipment events exist.

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM shipments s
    INNER JOIN delivery_events de
        ON s.shipment_id = de.shipment_id
    WHERE s.customer_id = c.customer_id
)
ORDER BY c.customer_id;


-- QUERY 10:
-- Second-highest shipping cost per origin hub.
-- Nested correlated subqueries find the maximum cost
-- below the highest cost in each hub.

SELECT
    h.hub_id,
    h.hub_name,
    (
        SELECT MAX(s1.shipping_cost)
        FROM shipments s1
        WHERE s1.origin_hub_id = h.hub_id
          AND s1.shipping_cost < (
              SELECT MAX(s2.shipping_cost)
              FROM shipments s2
              WHERE s2.origin_hub_id = h.hub_id
          )
    ) AS second_highest_shipping_cost
FROM hubs h
WHERE EXISTS (
    SELECT 1
    FROM shipments s
    WHERE s.origin_hub_id = h.hub_id
)
ORDER BY h.hub_id;


-- ============================================
-- QUERY 11:
-- REWRITE QUERY 5 USING JOINS
-- Original query uses IN subquery.
-- This version uses INNER JOIN.

SELECT DISTINCT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers c
INNER JOIN shipments s
    ON c.customer_id = s.customer_id
INNER JOIN hubs h
    ON s.destination_hub_id = h.hub_id
WHERE h.hub_id = 5;


-- ============================================
-- QUERY 12:
-- REWRITE QUERY 9 USING JOINS
-- Original query uses EXISTS.
-- This version uses INNER JOIN.

SELECT DISTINCT
    c.customer_id,
    c.customer_name
FROM customers c
INNER JOIN shipments s
    ON c.customer_id = s.customer_id
INNER JOIN delivery_events de
    ON s.shipment_id = de.shipment_id
ORDER BY c.customer_id;
