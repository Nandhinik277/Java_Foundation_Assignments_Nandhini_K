# Day 7 – Set 3: Retail Returns and Refunds

## 1. Join and Subquery Explanation

| Query | Business Question | SQL Technique | Reason |
|---|---|---|---|
| 1 | Products with return rate above 10% | INNER JOIN, LEFT JOIN, GROUP BY and HAVING | Combines sales and returns to calculate product return percentages. |
| 2 | Customers with returns but no refund | INNER JOIN and LEFT JOIN | Identifies return records without matching refund records. |
| 3 | Stores with the highest refund value | INNER JOIN and GROUP BY | Calculates refund totals for each store. |
| 4 | Employees and their managers | SELF JOIN with LEFT JOIN | Connects employees to their managers while retaining employees without managers. |
| 5 | Demonstrating NOT IN NULL pitfall | NOT IN and NOT EXISTS | Demonstrates how NULL affects comparisons and provides the correct alternative. |
| 6 | Stores with refunds greater than ANY other store in their region | ANY subquery | Checks whether a store's refund value exceeds at least one other store's value. |
| 7 | Stores with refunds greater than ALL other stores in their region | ALL subquery | Checks whether a store's refund value exceeds every other store's value. |
| 8 | Store-wise return and refund summary | LEFT JOIN and GROUP BY | Includes stores even when they have no returns or refunds. |
| 9 | Second-highest refund amount per store | Nested correlated subquery | Finds the second-highest distinct refund amount for each store. |
| 10 | Stores above average refund value | Nested subquery and HAVING | Compares each store's total refund value with the average across all stores. |

## 2. Understanding the NOT IN NULL Pitfall

The NOT IN operator can produce unexpected results when its subquery returns NULL.

For example:

```sql
SELECT customer_id
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id FROM sales
    UNION
    SELECT NULL
);
```

This query returns no records because the NULL value makes the comparison UNKNOWN.

### Correct approach using NOT EXISTS

```sql
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.customer_id = c.customer_id
);
```

NOT EXISTS checks for the absence of matching records without the same NULL comparison problem.

## 3. Understanding ANY and ALL

### ANY

ANY returns TRUE when the comparison succeeds for at least one value returned by the subquery.

Example: A store qualifies if its refund amount is greater than at least one other store in the same region.

### ALL

ALL returns TRUE when the comparison succeeds for every value returned by the subquery.

Example: A store qualifies if its refund amount is greater than every other store in its region.

## 4. Nested Subqueries

### Query 9

Finds the second-highest distinct refund amount for each store.

The inner subquery identifies the highest refund amount. The outer subquery then finds the highest amount below that value.

### Query 10

Calculates the total refund value for each store and compares it against the average refund value across all stores.

The nested query calculates the average, while the outer query identifies stores exceeding that average.

## 5. Impact of 100 Times More Data

If the retail database grows by 100 times, the following improvements would be useful:

1. Create indexes on foreign keys and frequently filtered columns.
2. Add indexes on sale_item_id, product_id, store_id and return_date.
3. Index refund return_id for faster refund lookups.
4. Use EXPLAIN to examine query execution plans.
5. Avoid unnecessary DISTINCT operations.
6. Consider partitioning large sales and returns tables by date.
7. Use summary tables or materialized reporting tables where appropriate.
8. Avoid repeatedly calculating the same aggregate values.
9. Use pagination when displaying large result sets.
10. Monitor query execution time and optimize expensive joins.

## Conclusion

This assignment demonstrates advanced SQL reporting through retail returns and refunds. It covers joins, self joins, NULL handling, NOT IN, NOT EXISTS, ANY, ALL and nested subqueries. These techniques help retailers understand return behaviour, refund performance and store operations.
