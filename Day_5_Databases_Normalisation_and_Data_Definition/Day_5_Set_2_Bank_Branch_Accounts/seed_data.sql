
USE bank_branch_accounts_db;

-- 1. Insert Branches
INSERT INTO branches (branch_name, branch_address) VALUES
('Chennai Main Branch', 'Anna Salai, Chennai'),
('Coimbatore Branch', 'Gandhipuram, Coimbatore'),
('Bangalore Branch', 'MG Road, Bangalore'),
('Madurai Branch', 'KK Nagar, Madurai'),
('Salem Branch', 'Five Roads, Salem');

-- 2. Insert Customers
INSERT INTO customers (customer_name, customer_address) VALUES
('Arun Kumar', 'T Nagar, Chennai'),
('Priya Sharma', 'RS Puram, Coimbatore'),
('Rahul Verma', 'Indiranagar, Bangalore'),
('Divya Raj', 'Anna Nagar, Madurai'),
('Karthik S', 'Fairlands, Salem'),
('Meena Devi', 'Velachery, Chennai'),
('Sanjay Kumar', 'Peelamedu, Coimbatore'),
('Anitha R', 'Jayanagar, Bangalore'),
('Vijay Anand', 'KK Nagar, Madurai'),
('Lakshmi P', 'Hasthampatti, Salem');

-- 3. Insert Relationship Managers
INSERT INTO relationship_managers (manager_name, branch_id) VALUES
('Ramesh', 1),
('Kavitha', 1),
('Suresh', 2),
('Deepa', 2),
('Manoj', 3),
('Nithya', 3),
('Prakash', 4),
('Revathi', 4),
('Gokul', 5),
('Swetha', 5);

-- 4. Insert Bank Accounts
INSERT INTO accounts
(account_number, customer_id, account_type, branch_id, manager_id, balance, opened_date)
VALUES
('ACC100001', 1, 'Savings', 1, 1, 75000.00, '2026-07-10'),
('ACC100002', 2, 'Current', 2, 3, 125000.00, '2026-08-15'),
('ACC100003', 3, 'Fixed Deposit', 3, 5, 200000.00, '2026-09-05'),
('ACC100004', 4, 'Savings', 4, 7, 45000.00, '2026-07-20'),
('ACC100005', 5, 'Current', 5, 9, 90000.00, '2026-09-18'),
('ACC100006', 6, 'Savings', 1, 2, 15000.00, '2026-06-12'),
('ACC100007', 7, 'Fixed Deposit', 2, 4, 175000.00, '2026-10-05'),
('ACC100008', 8, 'Savings', 3, 6, 65000.00, '2026-08-25'),
('ACC100009', 9, 'Current', 4, 8, 30000.00, '2026-05-14'),
('ACC100010', 10, 'Savings', 5, 10, 110000.00, '2026-07-28');

-- 5. Verify Inserted Records
SELECT * FROM branches;
SELECT * FROM customers;
SELECT * FROM relationship_managers;
SELECT * FROM accounts;
