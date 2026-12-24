# Day 7 – Set 1: Logistics Shipment Analysis

## Database Details

**Database:** `logistics_shipment_db`

**Tables:**
- hubs
- carriers
- customers
- employees
- shipments
- delivery_events

**Sample Data:**
- 5 hubs
- 3 carriers
- 5 customers
- 5 employees
- 12 shipments
- 14 delivery events

---

## Query 1 – Delayed Shipments

**Purpose:** Finds shipments delivered more than two days after the promised delivery date.

**Expected output:** 6 records.

| Shipment ID | Carrier | Delay |
|---:|---|---:|
| 3 | Delhivery Services | 5 days |
| 9 | BlueDart Logistics | 5 days |
| 1 | BlueDart Logistics | 4 days |
| 7 | DTDC Express | 4 days |
| 5 | DTDC Express | 3 days |
| 11 | Delhivery Services | 3 days |

## Query 2 – Hubs Without Outbound Shipments

**Purpose:** Identifies hubs that have no shipments originating from them.

**Expected output:** 1 record.

| Hub ID | Hub Name | City |
|---:|---|---|
| 5 | Mumbai Hub | Mumbai |

## Query 3 – Employees and Supervisors

**Purpose:** Displays employees with their respective supervisors.

**Expected output:** 5 records.

| Employee | Designation | Supervisor |
|---|---|---|
| Ramesh Kumar | Regional Manager | No Supervisor |
| Suresh Babu | Hub Manager | Ramesh Kumar |
| Meena Devi | Shipment Coordinator | Suresh Babu |
| Vijay Anand | Delivery Supervisor | Suresh Babu |
| Anitha Raj | Operations Executive | Ramesh Kumar |

## Query 4 – Complete Shipment Information

**Purpose:** Retrieves customer, carrier, origin hub, destination hub and shipping cost.

**Expected output:** 12 records, one for each shipment.

## Query 5 – Customers Who Shipped to Mumbai

**Purpose:** Uses IN to find customers who have shipped to Mumbai Hub.

**Expected output:** 1 record.

| Customer ID | Customer Name |
|---:|---|
| 1 | Arun Kumar |

## Query 6 – Customers Who Shipped to Every Hub

**Purpose:** Uses nested NOT EXISTS to identify customers who have shipped to all five destination hubs.

**Expected output:** 1 record.

| Customer ID | Customer Name |
|---:|---|
| 1 | Arun Kumar |

## Query 7 – Carriers with Above-average Delivery Delay

**Purpose:** Compares each carrier's average delivery delay with the overall average delay.

**Expected output:** 2 records.

| Carrier | Average Delay |
|---|---:|
| BlueDart Logistics | 3.00 days |
| Delhivery Services | 3.00 days |

**Overall average delivery delay:** 2.36 days (approximately).

## Query 8 – Shipments More Expensive Than at Least One Coimbatore Shipment

**Purpose:** Uses ANY to compare shipping costs against the costs of shipments originating from Coimbatore Hub.

**Expected output:** 10 records.

The query returns shipments with a shipping cost greater than at least one of these values: ₹700, ₹1,000 and ₹1,100.

The minimum qualifying cost is greater than ₹700.

## Query 9 – Customers with Delivery Events

**Purpose:** Uses EXISTS to find customers who have at least one recorded delivery event.

**Expected output:** 5 records.

All five sample customers have delivery events.

## Query 10 – Second-highest Shipping Cost per Hub

**Purpose:** Uses nested correlated subqueries to calculate the second-highest distinct shipping cost for each origin hub.

**Expected output:** 4 records.

| Hub | Second-highest shipping cost |
|---|---:|
| Chennai Central Hub | ₹1,200.00 |
| Coimbatore Hub | ₹1,000.00 |
| Bangalore Hub | ₹900.00 |
| Hyderabad Hub | ₹800.00 |

Mumbai is excluded because it has no outbound shipments.

## Query 11 – IN Subquery Rewritten as INNER JOIN

**Purpose:** Rewrites Query 5 using INNER JOIN.

**Expected output:** 1 record – Arun Kumar.

The result is equivalent to Query 5.

## Query 12 – EXISTS Rewritten as INNER JOIN

**Purpose:** Rewrites Query 9 using INNER JOIN and DISTINCT.

**Expected output:** 5 records – all five customers.

The result is equivalent to Query 9.

---

## SQL Concepts Demonstrated

- INNER JOIN
- LEFT JOIN
- SELF JOIN
- IN and EXISTS
- NOT EXISTS
- ANY and ALL
- Nested subqueries
- Correlated subqueries
- DATEDIFF()
- GROUP BY and HAVING
- DISTINCT
- Subquery-to-join rewriting

## Conclusion

The assignment demonstrates how advanced joins and subqueries can solve logistics reporting problems, identify shipment delays, compare carrier performance, analyse customer shipment destinations and calculate hub-wise shipping costs.
