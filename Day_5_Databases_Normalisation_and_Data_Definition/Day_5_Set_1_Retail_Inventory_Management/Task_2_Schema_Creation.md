# Task 2 – Schema Creation Using MySQL

## 1. Database Creation

The database `retail_inventory_db` is created using:

```sql
CREATE DATABASE IF NOT EXISTS retail_inventory_db;
USE retail_inventory_db;
```

The `IF NOT EXISTS` condition prevents an error if the database already exists.

## 2. Tables Created

The database contains five tables:

1. **suppliers** – Stores supplier details.
2. **categories** – Stores product category details.
3. **warehouses** – Stores warehouse names and locations.
4. **products** – Stores product details and connects each product to a supplier and category.
5. **inventory** – Stores product quantities and reorder levels for each warehouse.

## 3. Primary Keys

Primary keys uniquely identify records in each table.

| Table | Primary Key |
|---|---|
| suppliers | supplier_id |
| categories | category_id |
| warehouses | warehouse_id |
| products | sku |
| inventory | (sku, warehouse_id) |

The inventory table uses a composite primary key because the same product can be stored in different warehouses, but it should have only one inventory record per warehouse.

## 4. Foreign Keys

Foreign keys maintain relationships between tables.

| Table | Foreign Key | References |
|---|---|---|
| products | category_id | categories(category_id) |
| products | supplier_id | suppliers(supplier_id) |
| inventory | sku | products(sku) |
| inventory | warehouse_id | warehouses(warehouse_id) |

These constraints prevent records from referring to non-existing parent records.

## 5. Constraints Used

- **PRIMARY KEY:** Uniquely identifies each record.
- **FOREIGN KEY:** Maintains relationships between tables.
- **UNIQUE:** Prevents duplicate supplier phone numbers, category names and warehouse names.
- **NOT NULL:** Ensures mandatory columns contain values.
- **CHECK:** Ensures quantity and reorder level are not negative.
- **DEFAULT:** Provides predefined values when optional values are not supplied.
- **AUTO_INCREMENT:** Automatically generates IDs for suppliers, categories and warehouses.

## 6. Default Values

| Table | Column | Default Value |
|---|---|---|
| warehouses | location | Chennai |
| products | is_discontinued | FALSE |
| inventory | quantity | 0 |
| inventory | reorder_level | 10 |

## 7. Referential Actions

The schema uses the following foreign key actions:

- **ON DELETE RESTRICT:** Prevents deleting a parent record while related child records exist.
- **ON UPDATE CASCADE:** Automatically updates related foreign key values when a referenced key changes.

These actions are applied to the foreign keys in the products and inventory tables.

## 8. Storage Engine

All five tables use the **InnoDB** storage engine.

InnoDB supports transactions, foreign keys and referential integrity. The CHECK constraints in this schema are supported by MySQL 8.4.

## 9. Conclusion

The database schema is designed using five related tables with primary keys, foreign keys and appropriate constraints. It maintains data integrity, avoids unnecessary duplication and supports reliable retail inventory management.
