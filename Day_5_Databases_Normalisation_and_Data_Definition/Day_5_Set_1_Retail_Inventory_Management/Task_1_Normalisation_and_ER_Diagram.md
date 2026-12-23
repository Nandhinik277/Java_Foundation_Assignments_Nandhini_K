
# Day 5 – Databases, Normalisation and Data Definition

## Set 1 – Retail Inventory Management

### Task 1 – Normalisation to 3NF and ER Diagram

### 1. Introduction

The retailer originally maintains inventory details in a single spreadsheet containing SKU, product name, category, supplier name, supplier phone, warehouse, quantity and reorder level.

Storing all information in one table creates data redundancy and insertion, update and deletion anomalies.

To solve these problems, the spreadsheet is decomposed into five related tables.

### 2. Original Table

**RETAIL_INVENTORY**

| SKU  | Product Name | Category    | Supplier Name | Supplier Phone | Warehouse   | Quantity | Reorder Level |
| ---- | ------------ | ----------- | ------------- | -------------- | ----------- | -------- | ------------- |
| P101 | Laptop       | Electronics | ABC Suppliers | 9876543210     | Warehouse A | 50       | 10            |
| P102 | Mouse        | Accessories | XYZ Traders   | 9876543211     | Warehouse A | 100      | 20            |
| P101 | Laptop       | Electronics | ABC Suppliers | 9876543210     | Warehouse B | 30       | 5             |

The combination of SKU and Warehouse identifies each inventory record.

### 3. Functional Dependencies

- SKU → Product Name, Category, Supplier
- Supplier ID → Supplier Name, Supplier Phone
- Category ID → Category Name
- Warehouse ID → Warehouse Name
- (SKU, Warehouse ID) → Quantity, Reorder Level

The composite key of the original inventory records is (SKU, Warehouse).

### 4. Anomalies in the Original Table

**Insertion Anomaly**

- A new supplier cannot be stored until a product is associated with that supplier.
- A new warehouse cannot be recorded independently without an inventory entry.

**Update Anomaly**

- If a supplier changes their phone number, every row containing that supplier must be updated.
- Missing an update can result in inconsistent supplier information.

**Deletion Anomaly**

- Deleting the last product associated with a supplier may also remove the only stored information about that supplier.
- Deleting the last inventory record for a warehouse may remove its only recorded details.

### 5. Normalisation Process

**First Normal Form (1NF)**

- Store only atomic values in each column.
- Remove repeating groups.
- Ensure every row is uniquely identifiable.
- Use SKU and Warehouse as the composite key.

**Second Normal Form (2NF)**

- Remove partial dependencies on the composite key.
- Product details depend on SKU, not on the complete composite key.
- Quantity and reorder level depend on both SKU and Warehouse.

**Third Normal Form (3NF)**

- Remove transitive dependencies.
- Store supplier information separately.
- Store category information separately.
- Store warehouse information separately.
- Keep inventory quantities in a separate table linked to products and warehouses.

### 6. Final Normalised Tables

**1. SUPPLIER**

- supplier_id (Primary Key)
- supplier_name
- supplier_phone

**2. CATEGORY**

- category_id (Primary Key)
- category_name

**3. WAREHOUSE**

- warehouse_id (Primary Key)
- warehouse_name

**4. PRODUCT**

- sku (Primary Key)
- product_name
- category_id (Foreign Key)
- supplier_id (Foreign Key)

**5. INVENTORY**

- sku (Primary Key, Foreign Key)
- warehouse_id (Primary Key, Foreign Key)
- quantity
- reorder_level

The composite primary key of INVENTORY is (sku, warehouse_id).

### 7. ER Diagram Relationships

- One supplier can supply many products.
- One category can contain many products.
- One product can have inventory records in multiple warehouses.
- One warehouse can store multiple products.

**Relationships:**

- SUPPLIER (1) → (M) PRODUCT
- CATEGORY (1) → (M) PRODUCT
- PRODUCT (1) → (M) INVENTORY
- WAREHOUSE (1) → (M) INVENTORY

### 8. Conclusion

The original spreadsheet has been decomposed into five related tables following 3NF principles.

This design reduces data redundancy, prevents insertion, update and deletion anomalies, and maintains data consistency through primary and foreign key relationships.
