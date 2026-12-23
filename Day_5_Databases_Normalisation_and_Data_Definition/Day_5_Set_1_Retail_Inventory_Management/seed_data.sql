```sql
USE retail_inventory_db;

-- 1. Insert Suppliers
INSERT INTO suppliers (supplier_id, supplier_name, supplier_phone) VALUES
(1, 'ABC Distributors', '+91-9876500001'),
(2, 'Global Supplies', '+91-9876500002'),
(3, 'Prime Traders', '+91-9876500003'),
(4, 'Metro Wholesale', '+91-9876500004'),
(5, 'Smart Source', '+91-9876500005'),
(6, 'Reliable Products', '+91-9876500006'),
(7, 'City Suppliers', '+91-9876500007'),
(8, 'Best Buy Distributors', '+91-9876500008'),
(9, 'National Traders', '+91-9876500009'),
(10, 'Fresh Stock Supplies', '+91-9876500010');

-- 2. Insert Categories
INSERT INTO categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Groceries'),
(4, 'Furniture'),
(5, 'Stationery'),
(6, 'Home Appliances'),
(7, 'Sports'),
(8, 'Footwear'),
(9, 'Toys'),
(10, 'Accessories');

-- 3. Insert Warehouses
INSERT INTO warehouses (warehouse_id, warehouse_name, location) VALUES
(1, 'Chennai Central Warehouse', 'Chennai'),
(2, 'Coimbatore Warehouse', 'Coimbatore'),
(3, 'Bangalore Warehouse', 'Bangalore'),
(4, 'Madurai Warehouse', 'Madurai'),
(5, 'Salem Warehouse', 'Salem'),
(6, 'Trichy Warehouse', 'Trichy'),
(7, 'Erode Warehouse', 'Erode'),
(8, 'Namakkal Warehouse', 'Namakkal'),
(9, 'Vellore Warehouse', 'Vellore'),
(10, 'Tiruppur Warehouse', 'Tiruppur');

-- 4. Insert Products
INSERT INTO products
(sku, product_name, category_id, supplier_id, is_discontinued) VALUES
('SKU001', 'Wireless Mouse', 1, 1, FALSE),
('SKU002', 'Cotton T-Shirt', 2, 2, FALSE),
('SKU003', 'Rice Bag 5kg', 3, 3, FALSE),
('SKU004', 'Office Chair', 4, 4, FALSE),
('SKU005', 'Notebook Pack', 5, 5, FALSE),
('SKU006', 'Electric Kettle', 6, 6, FALSE),
('SKU007', 'Football', 7, 7, FALSE),
('SKU008', 'Running Shoes', 8, 8, FALSE),
('SKU009', 'Building Blocks Toy', 9, 9, FALSE),
('SKU010', 'USB Cable', 10, 10, TRUE);

-- 5. Insert Inventory
INSERT INTO inventory
(sku, warehouse_id, quantity, reorder_level) VALUES
('SKU001', 1, 120, 20),
('SKU002', 2, 80, 15),
('SKU003', 3, 200, 30),
('SKU004', 4, 45, 10),
('SKU005', 5, 150, 25),
('SKU006', 6, 60, 12),
('SKU007', 7, 90, 15),
('SKU008', 8, 55, 10),
('SKU009', 9, 70, 12),
('SKU010', 10, 25, 5),
('SKU001', 2, 40, 10),
('SKU003', 1, 75, 15);
```
