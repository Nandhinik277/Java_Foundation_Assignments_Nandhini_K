# Day 7 – Set 1: Logistics Shipment Analysis

## Database
`logistics_shipment_db`

## Business Scenario
A logistics company analyses shipments across hubs, carriers, customers and delivery events.

This assignment demonstrates INNER JOIN, LEFT JOIN, RIGHT JOIN, SELF JOIN, IN, EXISTS, ANY, ALL and nested subqueries.

---

## Query 1 – Shipments Delayed by More Than Two Days

**Purpose:** Identifies shipments delivered more than two days after their expected delivery date.

**Expected result:** Shipments 1, 3, 5, 9, 12 and 17.

The output includes carrier names, customer names, destination hubs and delay duration.

## Query 2 – Hubs with No Outbound Shipments

**Purpose:** Identifies hubs that have not dispatched any shipments.

**Expected result:**

| Hub ID | Hub name |
|---:|---|
| 6 | Tirunelveli Hub |

## Query 3 – Employees and Their Supervisors

**Purpose:** Displays employees and their reporting supervisors.

**Expected result:** Eight employee records.

Ravi Kumar has no supervisor. Suresh B and Anand P report to Ravi Kumar. Other employees are connected to their respective supervisors.

## Query 4 – Customers Who Shipped to Every Hub

**Purpose:** Identifies customers who have shipped to all six destination hubs.

**Expected result:**

| Customer ID | Customer name |
|---:|---|
| 1 | Arun Kumar |

## Query 5 – Customers Who Have Shipped

**Purpose:** Finds customers with at least one shipment using EXISTS.

**Expected result:** Seven customers, excluding Meena R.

## Query 6 – Shipments Costing More Than ANY Shipment from Hub 1

**Purpose:** Identifies shipments whose cost exceeds at least one shipping cost originating from Hub 1.

**Expected result:** Shipments satisfying the ANY comparison, displayed in descending shipping-cost order.

## Query 7 – Shipments Costing More Than ALL Shipments from Hub 2

**Purpose:** Identifies shipments whose cost exceeds every shipping cost originating from Hub 2.

**Expected result:** Only shipments with costs greater than the maximum cost originating from Hub 2.

## Query 8 – Carriers with Above-average Delivery Delay

**Purpose:** Compares each carrier's average delivery delay against the overall average delay.

**Expected result:** Carrier names and average delay values for carriers whose average delay is above the overall average.

Undelivered shipments are excluded from the delay calculation.

## Query 9 – Shipment Count and Average Shipping Cost per Hub

**Purpose:** Calculates the number of outbound shipments and average shipping cost for each hub.

**Expected result:** One row for each hub with outbound shipments. Tirunelveli Hub is excluded because it has no outbound shipments.

## Query 10 – Shipment Delivery Event History

**Purpose:** Displays shipment details and their associated delivery events.

**Expected result:** Includes shipment, customer, carrier, event description, event location and event date.

Shipments without delivery events are retained through LEFT JOIN.

## Additional RIGHT JOIN Demonstration

**Purpose:** Displays all carriers and their matching shipments.

**Expected result:** Four carrier groups, with matching shipment details.

## Subquery-to-Join Rewriting

### Rewrite 1 – Customers Without Shipments

Both NOT EXISTS and LEFT JOIN with IS NULL return Meena R.

### Rewrite 2 – Shipments Above Average Cost

Both the scalar subquery and CROSS JOIN with a derived table return the same shipments whose shipping cost exceeds the overall average.

The scalar subquery is concise, while the derived-table approach makes the calculated average explicit.

## Nested Subquery – Second-highest Shipping Cost per Hub

**Purpose:** Finds the second-highest distinct shipping cost for every hub with outbound shipments.

**Expected result:**

| Hub | Second-highest cost |
|---|---:|
| Chennai Central Hub | 850.00 |
| Coimbatore Hub | 950.00 |
| Bangalore Hub | 1000.00 |
| Salem Hub | 450.00 |
| Madurai Hub | 500.00 |

The Tirunelveli Hub is excluded because it has no outbound shipments.

## SQL Concepts Demonstrated

- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- SELF JOIN
- IN subquery
- EXISTS and NOT EXISTS
- ANY and ALL
- Correlated subqueries
- Nested subqueries
- GROUP BY and HAVING
- Aggregate functions
- DATEDIFF()
- CROSS JOIN
- Query rewriting and performance comparison

## Conclusion

This assignment demonstrates how joins and subqueries can be used to solve real-world logistics reporting problems. It also explains how different SQL approaches can retrieve equivalent results and how indexes and execution plans help improve query performance.
