# Expected Results – Insurance Policy Reporting

**Database:** `insurance_policy_reporting_db`  
**MySQL Version:** MySQL 8.4 LTS

## Task 1 – Insurance Policy Reports

### Query 1: Policies Expiring in the Next 30 Days
- Expected columns: `policy_id`, `masked_policy_number`, `customer_name`, `expiry_date`, `days_remaining`.
- The query should display active policies expiring within the next 30 days.
- Policy numbers should be partially masked.
- Days remaining should be calculated using DATEDIFF().

### Query 2: Premium per Product
- Expected columns: `product_name`, `total_premium`, `total_payments`.
- Premium payments should be grouped by insurance product.
- Results should be ordered by total premium in descending order.

### Query 3: Customers with More Than One Active Policy
- Expected columns: `customer_id`, `customer_name`, `active_policy_count`.
- Customers with multiple active policies should appear.
- Customers 1, 2 and 3 should qualify.
- GROUP BY and HAVING should filter the results.

### Query 4: Claim Ratio per Product
- Expected columns: `product_name`, `total_claims`, `total_premiums`, `claim_ratio_percentage`.
- Claim amounts should be compared against premium amounts for each product.
- Products without claims should display zero claim amounts.
- Claim ratios should be expressed as percentages.

### Query 5: Policies Without Claims
- Expected columns: `policy_id`, `policy_number`, `customer_name`, `product_name`, `policy_status`.
- Policies without matching claim records should appear.
- LEFT JOIN and IS NULL should identify policies without claims.

### Query 6: Average Premium by Age Band
- Expected columns: `age_band`, `average_premium`, `customer_count`.
- Customers should be classified into four age groups:
  - 18–30
  - 31–45
  - 46–60
  - Above 60
- Average premiums should be rounded to two decimal places.
- CROSS JOIN should generate all four age groups.

### Query 7: Monthly New Policies
- Expected columns: `policy_month`, `new_policy_count`, `total_premium`.
- Policies should be grouped according to their start month.
- DATE_FORMAT() should display the month in YYYY-MM format.

### Query 8: Top 5 Agents by Premium
- Expected rows: Maximum 5.
- Expected columns: `agent_id`, `agent_name`, `branch`, `policies_sold`, `total_premium`.
- Agents should be ranked by total policy premium in descending order.

## Task 2 – SQL Functions

The queries demonstrate:

| Function | Purpose |
|---|---|
| DATE_ADD() | Calculates the next 30-day expiry period |
| DATEDIFF() | Calculates days remaining |
| CASE | Classifies customers into age bands |
| CONCAT() | Combines policy number components |
| SUBSTRING() | Masks policy numbers |
| DATE_FORMAT() | Formats monthly policy reports |
| ROUND() | Rounds monetary values |
| COALESCE() | Replaces NULL with zero |
| NULLIF() | Prevents division by zero |

## Task 3 – GROUP BY and HAVING

The claim ratio report uses grouped aggregate results.

The HAVING clause can be used to identify products with a claim ratio above 60%.

Example:

```sql
HAVING
    SUM(claim_amount) /
    NULLIF(SUM(premium_amount), 0) * 100 > 60
```

The claim and premium totals should be aggregated separately to prevent duplicate amounts caused by multiple matching records.

## Task 4 – JOIN Types

| JOIN | Purpose |
|---|---|
| INNER JOIN | Retrieves matching customers, policies, agents and products |
| LEFT JOIN | Preserves policies or products even when matching claims or payments are absent |
| CROSS JOIN | Generates all age-band combinations for reporting |

## Validation Notes

- Execute schema.sql before seed_data.sql.
- Execute reports.sql after inserting sample data.
- The next-30-days report depends on the current system date.
- Monetary values should be displayed with two decimal places.
- Actual output values should be verified against the inserted sample records.
- Screenshots can be saved in the Evidence folder after execution.
