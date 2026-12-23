# Task 4 – Update and Delete Operations

## Objective

Perform UPDATE and DELETE operations using the WHERE clause to correct a supplier's phone number and remove discontinued products from the retail inventory database.

## 1. Correct a Supplier Phone Number

Before updating the supplier's phone number, retrieve the existing details.

**SQL Query:**

```sql
USE retail_inventory_db;

SELECT supplier_id, supplier_name, supplier_phone
FROM suppliers
WHERE supplier_id = 1;
```

**Expected Result Before Update:**

| supplier_id | supplier_name | supplier_phone |
|---|---|---|
| 1 | ABC Distributors | +91-9876500001 |

Update the supplier's phone number using the UPDATE statement.

**SQL Query:**

```sql
UPDATE suppliers
SET supplier_phone = '+91-9876500091'
WHERE supplier_id = 1;
```

Retrieve the supplier details again to verify the change.

**SQL Query:**

```sql
SELECT supplier_id, supplier_name, supplier_phone
FROM suppliers
WHERE supplier_id = 1;
```

**Expected Result After Update:**

| supplier_id | supplier_name | supplier_phone |
|---|---|---|
| 1 | ABC Distributors | +91-9876500091 |

**Explanation:**

The UPDATE statement modifies the phone number of the supplier whose supplier_id is 1. The WHERE clause ensures that only the selected supplier's record is updated.

## 2. Identify Discontinued Products

Retrieve all products marked as discontinued.

**SQL Query:**

```sql
SELECT sku, product_name, is_discontinued
FROM products
WHERE is_discontinued = TRUE;
```

**Expected Result Before Delete:**

| sku | product_name | is_discontinued |
|---|---|---|
| SKU010 | USB Cable | 1 |

Check the inventory records associated with the discontinued product.

**SQL Query:**

```sql
SELECT *
FROM inventory
WHERE sku = 'SKU010';
```

**Expected Result:**

| sku | warehouse_id | quantity | reorder_level |
|---|---:|---:|---:|
| SKU010 | 10 | 25 | 5 |

## 3. Delete Discontinued Products

The inventory table references the products table through a foreign key with ON DELETE RESTRICT. Therefore, the related inventory records must be deleted before deleting the product.

**Step 1: Delete the associated inventory records.**

```sql
DELETE FROM inventory
WHERE sku IN (
    SELECT sku
    FROM products
    WHERE is_discontinued = TRUE
);
```

**Step 2: Delete discontinued products.**

```sql
DELETE FROM products
WHERE is_discontinued = TRUE;
```

## 4. Verify the Deletion

Check whether any discontinued products remain.

**SQL Query:**

```sql
SELECT sku, product_name, is_discontinued
FROM products
WHERE is_discontinued = TRUE;
```

**Expected Result:**

No rows returned.

Check whether the associated inventory records have also been removed.

**SQL Query:**

```sql
SELECT *
FROM inventory
WHERE sku = 'SKU010';
```

**Expected Result:**

No rows returned.

## 5. Conclusion

- Used SELECT statements to view supplier and product records before modification.
- Used UPDATE with WHERE to correct a supplier's phone number.
- Identified discontinued products using the is_discontinued column.
- Deleted associated inventory records before deleting discontinued products because of the ON DELETE RESTRICT constraint.
- Verified the changes using SELECT statements after the operations.

The UPDATE and DELETE operations were performed successfully while maintaining referential integrity between the database tables.
