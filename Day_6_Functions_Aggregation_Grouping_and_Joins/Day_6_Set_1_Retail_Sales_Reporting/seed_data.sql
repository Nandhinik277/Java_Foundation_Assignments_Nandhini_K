
USE retail_sales_reporting_db;

INSERT INTO customers
(customer_id, first_name, last_name, email, phone, city, date_of_birth, created_at)
VALUES
(1, 'Arun', 'Kumar', 'arun@gmail.com', '9876500001', 'Chennai', '1995-04-12', '2025-01-10'),
(2, 'Priya', 'Sharma', 'priya@gmail.com', '9876500002', 'Coimbatore', '1998-08-20', '2025-01-15'),
(3, 'Rahul', 'Verma', 'rahul@gmail.com', '9876500003', 'Chennai', '1992-03-15', '2025-02-01'),
(4, 'Divya', 'Rajan', 'divya@gmail.com', '9876500004', 'Madurai', '1997-11-25', '2025-02-10'),
(5, 'Karthik', 'Mohan', 'karthik@gmail.com', '9876500005', 'Coimbatore', '1994-06-18', '2025-03-05'),
(6, 'Sneha', 'Reddy', 'sneha@gmail.com', '9876500006', 'Salem', '1999-01-30', '2025-03-15'),
(7, 'Vijay', 'Kumar', 'vijay@gmail.com', '9876500007', 'Chennai', '1991-09-12', '2025-04-01'),
(8, 'Meena', 'Devi', 'meena@gmail.com', '9876500008', 'Madurai', '1996-12-05', '2025-04-12'),
(9, 'Suresh', 'Babu', 'suresh@gmail.com', '9876500009', 'Salem', '1993-07-22', '2025-05-01'),
(10, 'Anitha', 'Raj', 'anitha@gmail.com', '9876500010', 'Coimbatore', '1998-02-14', '2025-05-10'),
(11, 'Ramesh', 'Kannan', 'ramesh@gmail.com', '9876500011', 'Chennai', '1990-05-19', '2025-06-01'),
(12, 'Lakshmi', 'Devi', 'lakshmi@gmail.com', '9876500012', 'Trichy', '1995-10-10', '2025-06-15');

INSERT INTO products
(product_id, product_name, category, unit_price, is_active)
VALUES
(1, 'Laptop', 'Electronics', 55000.00, TRUE),
(2, 'Smartphone', 'Electronics', 25000.00, TRUE),
(3, 'Headphones', 'Accessories', 2000.00, TRUE),
(4, 'Office Chair', 'Furniture', 8000.00, TRUE),
(5, 'Desk', 'Furniture', 12000.00, TRUE),
(6, 'Keyboard', 'Accessories', 1500.00, TRUE),
(7, 'Monitor', 'Electronics', 15000.00, TRUE),
(8, 'Mouse', 'Accessories', 800.00, TRUE),
(9, 'Printer', 'Electronics', 18000.00, TRUE),
(10, 'Bookshelf', 'Furniture', 6500.00, TRUE);

INSERT INTO orders
(order_id, customer_id, order_date, order_status, shipping_fee)
VALUES
(1, 1, '2025-10-01', 'DELIVERED', 100.00),
(2, 1, '2025-10-05', 'DELIVERED', 100.00),
(3, 1, '2025-10-10', 'DELIVERED', 100.00),
(4, 1, '2025-10-15', 'DELIVERED', 100.00),
(5, 2, '2025-10-03', 'DELIVERED', 100.00),
(6, 2, '2025-11-02', 'DELIVERED', 100.00),
(7, 3, '2025-11-05', 'DELIVERED', 100.00),
(8, 3, '2025-11-10', 'DELIVERED', 100.00),
(9, 4, '2025-11-15', 'DELIVERED', 100.00),
(10, 5, '2025-12-01', 'DELIVERED', 100.00),
(11, 5, '2025-12-05', 'DELIVERED', 100.00),
(12, 6, '2025-12-10', 'DELIVERED', 100.00),
(13, 7, '2025-12-12', 'PENDING', 100.00),
(14, 8, '2025-12-15', 'DELIVERED', 100.00),
(15, 9, '2025-12-18', 'DELIVERED', 100.00),
(16, 10, '2025-12-20', 'DELIVERED', 100.00),
(17, 11, '2025-12-22', 'PENDING', 100.00);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 1, 55000.00),
(2, 1, 3, 2, 2000.00),
(3, 2, 2, 1, 25000.00),
(4, 2, 6, 2, 1500.00),
(5, 3, 1, 1, 55000.00),
(6, 3, 7, 1, 15000.00),
(7, 4, 4, 2, 8000.00),
(8, 5, 2, 1, 25000.00),
(9, 5, 8, 2, 800.00),
(10, 6, 5, 1, 12000.00),
(11, 7, 1, 1, 55000.00),
(12, 7, 3, 1, 2000.00),
(13, 8, 7, 2, 15000.00),
(14, 9, 9, 1, 18000.00),
(15, 10, 2, 2, 25000.00),
(16, 11, 4, 1, 8000.00),
(17, 12, 6, 3, 1500.00),
(18, 13, 1, 1, 55000.00),
(19, 14, 5, 1, 12000.00),
(20, 15, 3, 2, 2000.00),
(21, 16, 7, 1, 15000.00),
(22, 17, 2, 1, 25000.00);

INSERT INTO payments
(payment_id, order_id, payment_date, payment_method, amount, payment_status)
VALUES
(1, 1, '2025-10-01', 'UPI', 59100.00, 'PAID'),
(2, 2, '2025-10-05', 'CARD', 28100.00, 'PAID'),
(3, 3, '2025-10-10', 'UPI', 70100.00, 'PAID'),
(4, 4, '2025-10-15', 'CASH', 16100.00, 'PAID'),
(5, 5, '2025-10-03', 'CARD', 26700.00, 'PAID'),
(6, 6, '2025-11-02', 'UPI', 12100.00, 'PAID'),
(7, 7, '2025-11-05', 'CARD', 57100.00, 'PAID'),
(8, 8, '2025-11-10', 'UPI', 30100.00, 'PAID'),
(9, 9, '2025-11-15', 'CASH', 18100.00, 'PAID'),
(10, 10, '2025-12-01', 'UPI', 50100.00, 'PAID'),
(11, 11, '2025-12-05', 'CARD', 8100.00, 'PAID'),
(12, 12, '2025-12-10', 'UPI', 4600.00, 'PAID'),
(13, 14, '2025-12-15', 'CARD', 12100.00, 'PAID'),
(14, 15, '2025-12-18', 'UPI', 4100.00, 'PAID'),
(15, 16, '2025-12-20', 'CARD', 15100.00, 'PAID');
