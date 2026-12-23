# Task 3 – Data Insertion and Constraint Validation

## 1. Objective

The objective is to insert sample records into all five tables and demonstrate how database constraints prevent invalid data.

## 2. Sample Data Insertion

The `seed_data.sql` file inserts records into the following tables:

| Table | Records Inserted |
|---|---:|
| suppliers | 10 |
| categories | 10 |
| warehouses | 10 |
| products | 10 |
| inventory | 12 |
| **Total** | **52** |

The inventory table contains 12 records because some products are stored in multiple warehouses.

## 3. Insertion Order

Records are inserted in the following order:

1. Suppliers
2. Categories
3. Warehouses
4. Products
5. Inventory

This order is followed because products reference suppliers and categories, while inventory references products and warehouses.

## 4. Deliberately Failing INSERT Statements

The following statements are designed to demonstrate constraint violations. Execute each statement separately after inserting the valid sample data.

### Test 1 – Duplicate Primary Key

```sql
INSERT INTO products
(sku, product_name, category_id, supplier_id)
VALUES
('SKU001', 'Duplicate Wireless Mouse', 1, 1);
```

**Expected result:** Error due to duplicate primary key `SKU001`.

### Test 2 – Missing Parent Record

```sql
INSERT INTO products
(sku, product_name, category_id, supplier_id)
VALUES
('SKU011', 'Bluetooth Speaker', 999, 1);
```

**Expected result:** Error because category ID 999 does not exist in the categories table.

### Test 3 – Negative Quantity

```sql
INSERT INTO inventory
(sku, warehouse_id, quantity, reorder_level)
VALUES
('SKU001', 3, -10, 5);
```

**Expected result:** Error because the CHECK constraint requires quantity to be greater than or equal to zero.

### Test 4 – NULL in a Mandatory Column

```sql
INSERT INTO suppliers
(supplier_name, supplier_phone)
VALUES
(NULL, '+91-9876500099');
```

**Expected result:** Error because supplier_name is defined as NOT NULL.

## 5. Constraint Validation

| Test | Constraint | Expected Behaviour |
|---|---|---|
| Duplicate SKU | PRIMARY KEY | Reject duplicate |
| Invalid category ID | FOREIGN KEY | Reject missing parent |
| Negative quantity | CHECK | Reject negative value |
| NULL supplier name | NOT NULL | Reject NULL value |

## 6. Conclusion

The sample records demonstrate successful insertion into all five tables. The four invalid insertion tests demonstrate that primary key, foreign key, CHECK and NOT NULL constraints protect the database against invalid data.

The failing statements are intentionally excluded from `seed_data.sql` so that the valid sample data can be inserted successfully.
