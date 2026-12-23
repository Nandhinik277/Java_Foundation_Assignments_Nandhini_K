# Expected Results – Retail Sales Reporting

**Database:** `retail_sales_reporting_db`  
**MySQL Version:** MySQL 8.4 LTS

## Task 1 – Retail Sales Reports

### Query 1: Top 5 Products by Revenue
- Expected rows: 5
- Expected columns: `product_id`, `product_name`, `total_revenue`
- Products should be ordered from highest to lowest revenue.

### Query 2: Monthly Sales Report
- Expected rows: 3
- Expected columns: `sales_month`, `monthly_sales`
- The report should display monthly sales for October, November and December 2025.

### Query 3: Customers with More Than 3 Orders
- Expected rows: 1
- Expected columns: `customer_id`, `customer_name`, `total_orders`
- Customer ID 1 should appear with 4 orders.
- Customer names should be displayed in uppercase.

### Query 4: Average Basket Value by City
- Expected columns: `city`, `average_basket_value`
- Each city with at least one order containing items should appear.
- Cities should be ordered by average basket value in descending order.
- Average basket values should be rounded to 2 decimal places.

### Query 5: Orders Without Payment
- Expected rows: 2
- Expected columns: `order_id`, `customer_name`, `order_date`, `order_status`
- Orders 13 and 17 should appear because they do not have matching payment records.

### Query 6: Customers Without Orders
- Expected rows: 1
- Expected columns: `customer_id`, `customer_name`, `city`, `customer_days`
- Customer ID 12 should appear.
- The customer should be displayed even though no order exists.

### Query 7: Revenue Contribution by Product Category
- Expected rows: 3
- Expected columns: `category`, `category_revenue`, `revenue_share_percentage`
- The report should display revenue for each product category.
- Revenue contribution percentages should be calculated against total item revenue.
- The percentages should add up to approximately 100%, allowing for rounding.

### Query 8: Highest Sales Day
- Expected rows: 1
- Expected columns: `order_date`, `formatted_date`, `daily_sales`
- The result should show the date with the highest total item sales.
- The formatted date should use the `DD-Mon-YYYY` style.

## Task 2 – String and Date Functions

The customer function demonstration should return 12 rows.

Expected columns:
- `customer_id`
- `customer_name`
- `customer_location`
- `registration_date`
- `membership_days`
- `membership_years`

Expected behaviour:
- `UPPER()` converts customer names to uppercase.
- `CONCAT()` combines names and city information.
- `DATE_FORMAT()` displays dates in the specified format.
- `DATEDIFF()` calculates the number of days between dates.
- `ROUND()` rounds membership years to one decimal place.

## Task 3 – NULL Handling

### Aggregate Function Demonstration

Expected values:
- `COUNT(*)`: 17 joined order rows.
- `COUNT(payment_id)`: 15 matching payments.
- `COUNT(amount)`: 15 non-NULL payment amounts.
- `SUM(amount)`: Total of the available payment amounts.
- `AVG(amount)`: Average of the available payment amounts.

`SUM()` and `AVG()` ignore NULL values.

### COALESCE Demonstration

Expected rows: 17

Expected behaviour:
- Orders with payments should display their payment amount and status.
- Orders 13 and 17 should display payment amount as `0`.
- Orders 13 and 17 should display payment status as `NOT PAID`.

## Task 4 – WHERE and HAVING

### WHERE Example
- Filters individual order records before grouping.
- Only orders with status `DELIVERED` should be included.
- Results should show delivered-order counts grouped by customer.

### HAVING Example
- Filters grouped results after aggregation.
- Only customers with more than 3 orders should appear.
- Customer ID 1 should appear with 4 orders.

## Validation Notes

- Execute `schema.sql` before `seed_data.sql`.
- Execute `reports.sql` after the database and sample data are created.
- Compare the actual query results with the expected behaviour documented above.
- Capture screenshots of the executed queries and their result grids in the `Evidence` folder.
- All monetary values should be displayed with 2 decimal places where rounding is applied.
