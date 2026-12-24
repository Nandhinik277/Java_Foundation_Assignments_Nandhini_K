# Day 7 – Set 3: Retail Returns and Refunds

## Database Details

**Database:** `retail_returns_db`

**Tables:**
- regions
- stores
- customers
- employees
- products
- sales
- sale_items
- returns
- refunds

**Sample Data:**
- 3 regions
- 5 stores
- 8 customers
- 8 employees
- 6 products
- 12 sales
- 24 sale items
- 12 returns
- 8 refunds

---

## Query 1 – Products with Return Rate Above 10%

**Purpose:** Identifies products with a return rate greater than 10%.

**Expected output:** 4 records.

| Product | Units Sold | Returned Units | Return Rate |
|---|---:|---:|---:|
| Laptop | 5 | 4 | 80.00% |
| Smartphone | 11 | 4 | 36.36% |
| Monitor | 7 | 2 | 28.57% |
| Office Chair | 9 | 1 | 11.11% |

## Query 2 – Customers with Returns but No Refund

**Purpose:** Finds customers whose returned products do not have matching refund records.

**Expected output:** 5 records.

| Customer | Return ID |
|---|---:|
| Karthik Raj | 3 |
| Meena Lakshmi | 7 |
| Priya Sharma | 9 |
| Karthik Raj | 11 |
| Divya Suresh | 12 |

## Query 3 – Stores with Highest Refund Value

**Purpose:** Calculates and ranks refund amounts by store.

**Expected output:** 4 records.

| Store | Total Refund Value |
|---|---:|
| Chennai Central Store | ₹70,000 |
| Bangalore City Store | ₹62,000 |
| Mumbai Shopping Store | ₹24,000 |
| Coimbatore Retail Store | ₹20,000 |

Delhi Main Store has no processed refunds and is excluded because this query uses INNER JOIN.

## Query 4 – Employees and Their Managers

**Purpose:** Uses a SELF JOIN to display employees and their reporting managers.

**Expected output:** 8 records.

Employees without assigned managers display NULL in the manager column.

## Query 5 – NOT IN NULL Pitfall

**Purpose:** Demonstrates how NULL affects NOT IN comparisons.

**Expected output:** 0 records.

The subquery intentionally includes NULL, causing the NOT IN comparison to evaluate as UNKNOWN.

### Corrected Query Using NOT EXISTS

**Expected output:** 0 records.

All eight customers have at least one sale in the sample database.

## Query 6 – Stores with Refunds Greater Than ANY Other Store in Their Region

**Purpose:** Identifies stores whose refund amount exceeds at least one other store in the same region.

**Expected output:** 2 records.

| Store | Total Refunds |
|---|---:|
| Chennai Central Store | ₹70,000 |
| Bangalore City Store | ₹62,000 |

## Query 7 – Stores with Refunds Greater Than ALL Other Stores in Their Region

**Purpose:** Identifies stores whose refund amount exceeds every other store in their region.

**Expected output:** 1 record.

| Store | Total Refunds |
|---|---:|
| Chennai Central Store | ₹70,000 |

## Query 8 – Store-wise Return and Refund Summary

**Purpose:** Calculates total returns, processed refunds and refund amounts for every store.

**Expected output:** 5 records.

| Store | Total Returns | Processed Refunds | Refund Amount |
|---|---:|---:|---:|
| Chennai Central Store | 3 | 2 | ₹70,000 |
| Bangalore City Store | 2 | 2 | ₹62,000 |
| Mumbai Shopping Store | 3 | 2 | ₹24,000 |
| Coimbatore Retail Store | 3 | 1 | ₹20,000 |
| Delhi Main Store | 1 | 0 | ₹0 |

## Query 9 – Second-highest Distinct Refund Amount per Store

**Purpose:** Uses nested correlated subqueries to find the second-highest distinct refund amount for each store.

**Expected output:** 5 records.

| Store | Second-highest Refund |
|---|---:|
| Chennai Central Store | ₹20,000 |
| Coimbatore Retail Store | NULL |
| Bangalore City Store | ₹12,000 |
| Delhi Main Store | NULL |
| Mumbai Shopping Store | ₹4,000 |

Stores with fewer than two distinct refund amounts return NULL.

## Query 10 – Stores Above Average Refund Value

**Purpose:** Compares each store's refund total against the average refund value across all five stores.

**Expected output:** 2 records.

| Store | Total Refund Value |
|---|---:|
| Chennai Central Store | ₹70,000 |
| Bangalore City Store | ₹62,000 |

**Average refund value across all stores:** ₹35,200.

---

## SQL Concepts Demonstrated

- INNER JOIN
- LEFT JOIN
- SELF JOIN
- GROUP BY and HAVING
- Aggregate functions
- NOT IN and NULL handling
- NOT EXISTS
- ANY and ALL
- Nested subqueries
- Correlated subqueries
- COALESCE()
- DISTINCT

## Conclusion

The assignment demonstrates advanced SQL concepts using retail return and refund information. It helps identify products with high return rates, customers without refunds, store refund performance and employee reporting relationships.
