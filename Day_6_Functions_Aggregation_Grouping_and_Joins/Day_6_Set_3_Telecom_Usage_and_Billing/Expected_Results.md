# Day 6 – Set 3: Telecom Usage and Billing

## Database
`telecom_usage_billing_db`

## Purpose
This assignment demonstrates SQL aggregate functions, grouping, filtering grouped results, joins, NULL handling, and date and string functions using a telecom billing database.

The sample data contains subscribers, plans, call records, data usage records, and invoices.

**Note:** The expected results below are based on the supplied sample data. Queries using `CURDATE()` depend on the date when they are executed.

---

## Query 1 – Total Call Minutes per Plan

**Purpose:** Calculates the total call duration for each plan.

**Joins:** INNER JOIN connects plans with subscribers and call records.

**Expected result:**

| Plan | Total call minutes |
|---|---:|
| Plus 10GB | 285.00 |
| Premium 20GB | 205.00 |
| Smart 5GB | 130.00 |
| Ultra 50GB | 110.00 |
| Basic 2GB | 78.50 |

## Query 2 – Subscribers Exceeding Data Limits

**Purpose:** Identifies subscribers whose December 2026 data consumption is greater than their plan limit.

**Functions:** SUM() calculates total data consumption. HAVING filters grouped results.

**Expected result:**

| Subscriber | Plan | Data used (GB) | Limit (GB) | Excess (GB) |
|---|---|---:|---:|---:|
| Ramesh P | Plus 10GB | 23.00 | 10.00 | 13.00 |
| Vijay Anand | Smart 5GB | 12.50 | 5.00 | 7.50 |
| Anitha K | Ultra 50GB | 27.00 | 50.00 | 7.00 |
| Priya Devi | Smart 5GB | 6.50 | 5.00 | 1.50 |

Correction to interpretation: Anitha K's December usage is below the 50 GB limit, so she is not an exceeding subscriber. The expected exceeding subscribers are Ramesh P, Vijay Anand, and Priya Devi.

## Query 3 – Month-wise Invoice Revenue

**Purpose:** Groups invoices by month and calculates the total invoice amount.

**Function:** DATE_FORMAT() extracts the year and month.

**Expected result:**

| Month | Invoice count | Total invoice amount |
|---|---:|---:|
| 2026-11 | 10 | 4890.00 |
| 2026-12 | 10 | 4890.00 |

## Query 4 – Invoices Overdue by More Than 15 Days

**Purpose:** Finds unpaid or partially paid invoices whose due dates are more than 15 days before the current date.

**Functions:** DATEDIFF() calculates overdue days. CASE displays the status. SUBSTRING() masks part of the invoice number.

**Expected result:** When executed on 24 December 2026, invoices 3, 5, 7, and 9 qualify. The displayed overdue days are calculated from the actual execution date.

## Query 5 – Subscribers with No Usage

**Purpose:** Finds subscribers who have neither call records nor data usage records.

**Join:** LEFT JOIN preserves subscribers even when no matching usage exists.

**Expected result:**

| Subscriber ID | Subscriber name |
|---:|---|
| 11 | Gokul N |
| 12 | Nisha V |

## Query 6 – ARPU by Circle

**Purpose:** Calculates average revenue per active subscriber in each circle using the sample invoice records.

**Formula:** Total invoice amount divided by the number of active subscribers in the circle.

**Expected result:**

| Circle | Active subscribers | ARPU |
|---|---:|---:|
| Salem | 2 | 1698.00 |
| Coimbatore | 2 | 1198.00 |
| Madurai | 2 | 798.00 |
| Trichy | 2 | 698.00 |
| Chennai | 2 | 498.00 |
| Erode | 1 | 0.00 |

## Query 7 – Plan Popularity

**Purpose:** Counts how many subscribers are assigned to each plan.

**Join:** LEFT JOIN includes plans even if they have no subscribers.

**Expected result:**

| Plan | Subscriber count |
|---|---:|
| Smart 5GB | 3 |
| Plus 10GB | 3 |
| Basic 2GB | 2 |
| Premium 20GB | 2 |
| Ultra 50GB | 2 |

## Query 8 – Top 10 Data Consumers

**Purpose:** Ranks subscribers by their total recorded data consumption across the sample dates.

**Functions:** SUM(), GROUP BY, ORDER BY, and LIMIT.

**Expected result:** The highest consumers are Anitha K (27 GB), Ramesh P (23 GB), Divya S (20 GB), and Sathish B (17 GB), followed by the remaining subscribers in descending order.

## Query 9 – NULL Behaviour in SUM() and AVG()

**Purpose:** Demonstrates how aggregate functions behave when a subscriber has no matching data usage records.

**Expected behaviour:**
- SUM() returns NULL when there are no matching usage values.
- AVG() also returns NULL when there are no matching usage values.
- COALESCE() replaces those NULL results with 0.

Gokul N and Nisha V demonstrate this behaviour in the sample data.

## Query 10 – Revenue per Plan and Circle

**Purpose:** Calculates invoice revenue grouped by both plan and telecom circle.

**Joins:** INNER JOIN connects plans and subscribers. LEFT JOIN includes subscribers even if they have no invoices.

**Expected result:** The output contains one row for each plan-and-circle combination represented by the subscribers. It displays subscriber count and total invoice revenue for each group.

## Query 11 – CROSS JOIN Demonstration

**Purpose:** Displays every possible combination of the available plans and subscriber circles.

**Join:** CROSS JOIN creates combinations between the five plans and six circles.

**Expected result:** 30 rows (5 plans × 6 circles).

## Query 12 – Customer-friendly Invoice Summary

**Purpose:** Displays subscriber and invoice details with readable dates and payment messages.

**Functions used:**
- CONCAT() combines text fields.
- SUBSTRING() masks invoice identifiers in Query 4.
- DATE_FORMAT() formats dates.
- CASE displays payment messages.

**Expected result:** One formatted output row for each of the 20 sample invoices.

---

## SQL Concepts Demonstrated

- Aggregate functions: SUM(), AVG(), COUNT()
- Grouping: GROUP BY
- Group filtering: HAVING
- Joins: INNER JOIN, LEFT JOIN, CROSS JOIN
- NULL handling: COALESCE(), NULLIF()
- Date functions: CURDATE(), DATEDIFF(), DATE_FORMAT()
- String functions: CONCAT(), SUBSTRING()
- Conditional expressions: CASE
- Sorting and limiting: ORDER BY, LIMIT

## Conclusion

This assignment demonstrates how SQL can be used to analyse telecom usage, compare data consumption against plan limits, calculate revenue, identify overdue invoices, and prepare customer-friendly billing reports.
