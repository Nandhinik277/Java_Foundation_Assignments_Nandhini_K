USE telecom_usage_billing_db;

-- QUERY 1: Total call minutes per plan.
-- INNER JOIN connects subscribers, plans and their call records.
SELECT
    p.plan_name,
    ROUND(SUM(cr.duration_minutes), 2) AS total_call_minutes
FROM plans p
INNER JOIN subscribers s ON p.plan_id = s.plan_id
INNER JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
GROUP BY p.plan_id, p.plan_name
ORDER BY total_call_minutes DESC;


-- QUERY 2: Subscribers who exceeded their monthly data limit.
-- December 2026 usage is compared with each subscriber's plan limit.
SELECT
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    p.data_limit_gb,
    ROUND(SUM(du.data_used_gb), 2) AS total_data_used_gb,
    ROUND(SUM(du.data_used_gb) - p.data_limit_gb, 2) AS excess_data_gb
FROM subscribers s
INNER JOIN plans p ON s.plan_id = p.plan_id
INNER JOIN data_usage du ON s.subscriber_id = du.subscriber_id
WHERE du.usage_date >= '2026-12-01'
  AND du.usage_date < '2027-01-01'
GROUP BY s.subscriber_id, s.subscriber_name, p.plan_name, p.data_limit_gb
HAVING SUM(du.data_used_gb) > p.data_limit_gb
ORDER BY excess_data_gb DESC;


-- QUERY 3: Month-wise invoice revenue.
-- DATE_FORMAT groups invoices by year and month.
SELECT
    DATE_FORMAT(invoice_date, '%Y-%m') AS billing_month,
    COUNT(*) AS invoice_count,
    ROUND(SUM(invoice_amount), 2) AS total_invoice_revenue
FROM invoices
GROUP BY DATE_FORMAT(invoice_date, '%Y-%m')
ORDER BY billing_month;


-- QUERY 4: Unpaid invoices overdue by more than 15 days.
-- DATEDIFF calculates overdue days. CASE displays the due-date status.
-- SUBSTRING masks part of the invoice number for customer-friendly output.
SELECT
    invoice_id,
    CONCAT(
        SUBSTRING(invoice_number, 1, 8),
        '****'
    ) AS masked_invoice_number,
    invoice_date,
    due_date,
    DATEDIFF(CURDATE(), due_date) AS overdue_days,
    invoice_amount,
    CASE
        WHEN DATEDIFF(CURDATE(), due_date) > 15 THEN 'OVERDUE'
        ELSE 'NOT OVERDUE'
    END AS due_date_status
FROM invoices
WHERE payment_status IN ('UNPAID', 'PARTIAL')
  AND DATEDIFF(CURDATE(), due_date) > 15
ORDER BY overdue_days DESC;


-- QUERY 5: Subscribers with no call or data usage.
-- LEFT JOIN keeps all subscribers, including those without usage records.
SELECT
    s.subscriber_id,
    s.subscriber_name,
    s.phone_number,
    s.circle
FROM subscribers s
LEFT JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
LEFT JOIN data_usage du ON s.subscriber_id = du.subscriber_id
WHERE cr.call_id IS NULL
  AND du.usage_id IS NULL
ORDER BY s.subscriber_id;


-- QUERY 6: Average revenue per user (ARPU) by circle.
-- ARPU here means total invoice value divided by active subscribers
-- in each circle for the invoices present in this sample dataset.
SELECT
    s.circle,
    COUNT(DISTINCT s.subscriber_id) AS active_subscribers,
    ROUND(
        COALESCE(SUM(i.invoice_amount), 0) /
        NULLIF(COUNT(DISTINCT s.subscriber_id), 0),
        2
    ) AS arpu
FROM subscribers s
LEFT JOIN invoices i ON s.subscriber_id = i.subscriber_id
WHERE s.subscriber_status = 'ACTIVE'
GROUP BY s.circle
ORDER BY arpu DESC;


-- QUERY 7: Plan popularity.
-- LEFT JOIN includes plans even when no subscriber has selected them.
SELECT
    p.plan_name,
    p.plan_type,
    COUNT(s.subscriber_id) AS subscriber_count
FROM plans p
LEFT JOIN subscribers s ON p.plan_id = s.plan_id
GROUP BY p.plan_id, p.plan_name, p.plan_type
ORDER BY subscriber_count DESC, p.plan_name;


-- QUERY 8: Top 10 subscribers by total data consumption.
SELECT
    s.subscriber_id,
    s.subscriber_name,
    s.circle,
    ROUND(SUM(du.data_used_gb), 2) AS total_data_used_gb
FROM subscribers s
INNER JOIN data_usage du ON s.subscriber_id = du.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name, s.circle
ORDER BY total_data_used_gb DESC
LIMIT 10;


-- QUERY 9: Demonstrate NULL behaviour of SUM and AVG.
-- Subscribers without data records produce NULL for SUM and AVG.
SELECT
    s.subscriber_id,
    s.subscriber_name,
    SUM(du.data_used_gb) AS total_usage_with_null,
    AVG(du.data_used_gb) AS average_usage_with_null,
    COALESCE(SUM(du.data_used_gb), 0) AS total_usage_fixed,
    COALESCE(AVG(du.data_used_gb), 0) AS average_usage_fixed
FROM subscribers s
LEFT JOIN data_usage du ON s.subscriber_id = du.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY s.subscriber_id;


-- QUERY 10: Revenue per plan and circle.
-- INNER JOIN connects subscriber and plan details.
-- LEFT JOIN includes subscribers even if they have no invoices.
SELECT
    p.plan_name,
    s.circle,
    COUNT(DISTINCT s.subscriber_id) AS subscriber_count,
    ROUND(COALESCE(SUM(i.invoice_amount), 0), 2) AS total_revenue
FROM plans p
INNER JOIN subscribers s ON p.plan_id = s.plan_id
LEFT JOIN invoices i ON s.subscriber_id = i.subscriber_id
GROUP BY p.plan_id, p.plan_name, s.circle
ORDER BY p.plan_name, total_revenue DESC;


-- QUERY 11: CROSS JOIN demonstration.
-- Produces every possible plan and circle combination.
SELECT
    p.plan_name,
    c.circle_name
FROM plans p
CROSS JOIN (
    SELECT DISTINCT circle AS circle_name
    FROM subscribers
) c
ORDER BY p.plan_name, c.circle_name;


-- QUERY 12: Invoice summary with customer-friendly formatting.
SELECT
    CONCAT('Subscriber: ', s.subscriber_name) AS subscriber_display,
    CONCAT('Invoice: ', i.invoice_number) AS invoice_display,
    DATE_FORMAT(i.invoice_date, '%d-%b-%Y') AS formatted_invoice_date,
    DATE_FORMAT(i.due_date, '%d-%b-%Y') AS formatted_due_date,
    i.invoice_amount,
    CASE
        WHEN i.payment_status = 'PAID' THEN 'Payment completed'
        WHEN i.due_date < CURDATE() THEN 'Payment overdue'
        ELSE 'Payment pending'
    END AS payment_message
FROM invoices i
INNER JOIN subscribers s ON i.subscriber_id = s.subscriber_id
ORDER BY i.invoice_date, i.invoice_id;
