# Day 7 – Set 1: Logistics Shipment Analysis

## Join Choice and Justification

| Query | Business Question | Join Type | Reason |
|---|---|---|---|
| 1 | Shipments delayed by more than two days | INNER JOIN | Retrieves shipments with matching customers and carriers. |
| 2 | Hubs with no outbound shipments | LEFT JOIN | Retains every hub, including hubs without shipments. |
| 3 | Employees and their supervisors | SELF JOIN with LEFT JOIN | Connects employees to their supervisors while retaining employees without supervisors. |
| 4 | Complete shipment information | INNER JOIN | Retrieves matching customer, carrier, origin hub and destination hub details. |
| 5 | Customers who shipped to Mumbai | Subquery with IN | Checks customer IDs against the matching shipment records. |
| 6 | Customers who shipped to every hub | Nested NOT EXISTS | Identifies customers for whom no destination hub is missing. |
| 7 | Carriers with above-average delivery delay | INNER JOIN with ALL | Compares each carrier's average delay against the overall average. |
| 8 | Shipments costing more than at least one Coimbatore shipment | Subquery with ANY | Returns costs greater than at least one value from the subquery. |
| 9 | Customers with delivery events | EXISTS | Checks whether matching delivery events exist. |
| 10 | Second-highest shipping cost per hub | Nested correlated subquery | Calculates the second-highest distinct shipping cost for each hub. |

## Query Rewriting: Subqueries vs Joins

### Example 1 – IN vs INNER JOIN

**Original approach:** Query 5 uses an IN subquery to find customers who shipped to Mumbai.

**Alternative approach:** Query 11 uses INNER JOIN to retrieve the same customers.

Both approaches produce the same customer records for the sample data.

### Example 2 – EXISTS vs INNER JOIN

**Original approach:** Query 9 uses EXISTS to find customers with delivery events.

**Alternative approach:** Query 12 uses INNER JOIN with DISTINCT to retrieve the same customers.

DISTINCT is required because a customer can have multiple shipments and delivery events.

## Readability and Performance Comparison

- IN is readable when filtering a column using values returned by another query.
- EXISTS is useful when checking whether related records are present.
- INNER JOIN is useful when columns from multiple related tables are required.
- DISTINCT may be necessary when joins produce duplicate parent records.
- Neither subqueries nor joins are always faster. MySQL's optimizer, indexes, table size and data distribution influence execution performance.

For this sample dataset, readability and correctness are more useful comparison criteria than execution time alone.

## Conclusion

Different join types and subqueries solve different business problems. INNER JOIN retrieves matching records, LEFT JOIN preserves unmatched records from the left table, and SELF JOIN connects related rows within the same table. IN, EXISTS, ANY, ALL and nested subqueries provide additional ways to perform complex comparisons and filtering.
