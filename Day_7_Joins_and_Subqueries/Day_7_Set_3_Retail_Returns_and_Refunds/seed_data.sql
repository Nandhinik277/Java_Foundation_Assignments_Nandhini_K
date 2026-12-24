USE retail_returns_db;

INSERT INTO regions (region_id, region_name) VALUES
(1, 'South'),
(2, 'North'),
(3, 'West');

INSERT INTO stores (store_id, store_name, region_id, city) VALUES
(1, 'Chennai Central Store', 1, 'Chennai'),
(2, 'Coimbatore Retail Store', 1, 'Coimbatore'),
(3, 'Bangalore City Store', 1, 'Bangalore'),
(4, 'Delhi Main Store', 2, 'Delhi'),
(5, 'Mumbai Shopping Store', 3, 'Mumbai');

INSERT INTO customers (customer_id, customer_name, email) VALUES
(1, 'Arun Kumar', 'arun@example.com'),
(2, 'Priya Sharma', 'priya@example.com'),
(3, 'Karthik Raj', 'karthik@example.com'),
(4, 'Divya Suresh', 'divya@example.com'),
(5, 'Rahul Verma', 'rahul@example.com'),
(6, 'Meena Lakshmi', 'meena@example.com'),
(7, 'Vijay Anand', 'vijay@example.com'),
(8, 'Anitha Devi', 'anitha@example.com');

INSERT INTO employees
(employee_id, employee_name, store_id, manager_id, designation) VALUES
(1, 'Ramesh Kumar', 1, NULL, 'Regional Manager'),
(2, 'Suresh Babu', 1, 1, 'Store Manager'),
(3, 'Meena Devi', 1, 2, 'Sales Executive'),
(4, 'Vijay Anand', 2, 1, 'Store Manager'),
(5, 'Anitha Raj', 2, 4, 'Sales Executive'),
(6, 'Karthik Kumar', 3, 1, 'Store Manager'),
(7, 'Priya Devi', 3, 6, 'Sales Executive'),
(8, 'Rahul Anand', 4, NULL, 'Store Manager');

INSERT INTO products
(product_id, product_name, category, unit_price) VALUES
(1, 'Laptop', 'Electronics', 50000),
(2, 'Smartphone', 'Electronics', 20000),
(3, 'Headphones', 'Accessories', 2000),
(4, 'Office Chair', 'Furniture', 8000),
(5, 'Keyboard', 'Accessories', 1500),
(6, 'Monitor', 'Electronics', 12000);

INSERT INTO sales
(sale_id, customer_id, store_id, sale_date) VALUES
(101, 1, 1, '2026-01-05'),
(102, 2, 1, '2026-01-08'),
(103, 3, 2, '2026-01-10'),
(104, 4, 2, '2026-01-12'),
(105, 5, 3, '2026-01-15'),
(106, 1, 3, '2026-01-18'),
(107, 6, 4, '2026-01-20'),
(108, 7, 4, '2026-01-22'),
(109, 2, 5, '2026-01-25'),
(110, 8, 5, '2026-01-28'),
(111, 3, 1, '2026-02-02'),
(112, 4, 2, '2026-02-05');

INSERT INTO sale_items
(sale_item_id, sale_id, product_id, quantity, unit_price) VALUES
(1, 101, 1, 2, 50000),
(2, 101, 3, 5, 2000),
(3, 102, 2, 3, 20000),
(4, 102, 5, 10, 1500),
(5, 103, 1, 1, 50000),
(6, 103, 4, 4, 8000),
(7, 104, 2, 2, 20000),
(8, 104, 3, 5, 2000),
(9, 105, 6, 3, 12000),
(10, 105, 5, 5, 1500),
(11, 106, 1, 1, 50000),
(12, 106, 2, 2, 20000),
(13, 107, 4, 3, 8000),
(14, 107, 3, 4, 2000),
(15, 108, 2, 4, 20000),
(16, 108, 5, 8, 1500),
(17, 109, 1, 1, 50000),
(18, 109, 6, 2, 12000),
(19, 110, 3, 10, 2000),
(20, 110, 5, 6, 1500),
(21, 111, 2, 2, 20000),
(22, 111, 4, 2, 8000),
(23, 112, 6, 2, 12000),
(24, 112, 3, 3, 2000);

INSERT INTO returns
(return_id, sale_item_id, return_date, return_quantity, return_reason) VALUES
(1, 1, '2026-01-12', 1, 'Damaged product'),
(2, 3, '2026-01-15', 1, 'Defective product'),
(3, 5, '2026-01-18', 1, 'Wrong item'),
(4, 7, '2026-01-20', 1, 'Damaged product'),
(5, 9, '2026-01-22', 1, 'Quality issue'),
(6, 11, '2026-01-25', 1, 'Defective product'),
(7, 13, '2026-01-27', 1, 'Wrong item'),
(8, 15, '2026-01-29', 1, 'Damaged product'),
(9, 17, '2026-02-01', 1, 'Quality issue'),
(10, 19, '2026-02-04', 2, 'Defective product'),
(11, 21, '2026-02-07', 1, 'Wrong item'),
(12, 23, '2026-02-10', 1, 'Damaged product');

INSERT INTO refunds
(refund_id, return_id, refund_date, refund_amount, refund_status) VALUES
(1, 1, '2026-01-13', 50000, 'PROCESSED'),
(2, 2, '2026-01-16', 20000, 'PROCESSED'),
(3, 4, '2026-01-21', 20000, 'PROCESSED'),
(4, 5, '2026-01-23', 12000, 'PROCESSED'),
(5, 6, '2026-01-26', 50000, 'PROCESSED'),
(6, 8, '2026-01-30', 20000, 'PROCESSED'),
(7, 10, '2026-02-05', 4000, 'PROCESSED'),
(8, 11, '2026-02-08', 20000, 'PROCESSED');
