# Task 1 – Normalisation and ER Diagram

## 1. Original Spreadsheet Structure

The retailer originally maintained all inventory information in a single spreadsheet containing the following columns:

- SKU
- Product Name
- Category
- Supplier Name
- Supplier Phone
- Warehouse
- Quantity
- Reorder Level

This structure stores product, supplier, category, warehouse and inventory information together. It creates data redundancy and makes database maintenance difficult.

## 2. Functional Dependencies

The following functional dependencies are identified:

- SKU → Product Name, Category, Supplier
- Supplier Name → Supplier Phone
- Category → Category Name
- Warehouse → Warehouse Name, Location
- (SKU, Warehouse) → Quantity, Reorder Level

These dependencies help identify the separate entities and their relationships.

## 3. Normalisation Process

### First Normal Form (1NF)

The original spreadsheet is converted into 1NF by ensuring:

- Every column contains a single atomic value.
- Each row represents one product's stock record at a warehouse.
- No repeating groups or multiple values are stored in a single cell.
- The combination of SKU and Warehouse uniquely identifies an inventory record.

### Second Normal Form (2NF)

To achieve 2NF:

- Product details are separated from inventory quantities.
- Product information depends on SKU.
- Inventory quantity and reorder level depend on the complete composite key (SKU, Warehouse).

This removes partial dependencies on parts of the composite key.

### Third Normal Form (3NF)

To achieve 3NF, transitive dependencies are removed by separating supplier, category and warehouse information.

The final database contains five tables:

1. **Suppliers:** Stores supplier ID, supplier name and supplier phone.
2. **Categories:** Stores category ID and category name.
3. **Warehouses:** Stores warehouse ID, warehouse name and location.
4. **Products:** Stores SKU, product name, category ID, supplier ID and discontinued status.
5. **Inventory:** Stores SKU, warehouse ID, quantity and reorder level.

Non-key attributes depend on the key, the whole key and nothing but the key.

## 4. Anomalies in the Original Spreadsheet

### Insert Anomaly

- A new supplier cannot be stored without entering a product record.
- A new category or warehouse cannot be maintained independently.
- Supplier information must be repeated when adding multiple products.

### Update Anomaly

- If a supplier changes their phone number, every spreadsheet row containing that supplier must be updated.
- Missing an update can result in inconsistent supplier contact information.

### Delete Anomaly

- Deleting the only product associated with a supplier may accidentally remove the supplier's contact information.
- Deleting the last product in a category may remove the only record of that category.

## 5. Final 3NF Table Structure

| Table | Primary Key | Foreign Keys |
|---|---|---|
| suppliers | supplier_id | None |
| categories | category_id | None |
| warehouses | warehouse_id | None |
| products | sku | category_id, supplier_id |
| inventory | sku, warehouse_id | sku, warehouse_id |

## 6. Relationships

- One supplier can supply many products.
- One category can contain many products.
- One product can have inventory records in multiple warehouses.
- One warehouse can store multiple products.

The inventory table uses a composite primary key consisting of SKU and warehouse_id to prevent duplicate stock records for the same product in the same warehouse.

## 7. Conclusion

The original spreadsheet was decomposed into five related tables to achieve Third Normal Form (3NF). This design reduces redundant data, prevents insertion, update and deletion anomalies, maintains referential integrity and makes inventory management easier.
