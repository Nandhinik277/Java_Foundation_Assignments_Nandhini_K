

-- Sample data for insurance_policy_reporting_db

USE insurance_policy_reporting_db;

INSERT INTO customers
(customer_name, date_of_birth, phone, city)
VALUES
('Arun Kumar', '1985-04-12', '9000000001', 'Chennai'),
('Priya Sharma', '1992-08-20', '9000000002', 'Coimbatore'),
('Rahul Raj', '1978-02-15', '9000000003', 'Madurai'),
('Divya S', '1998-11-05', '9000000004', 'Chennai'),
('Karthik M', '1965-06-18', '9000000005', 'Salem'),
('Meena R', '1989-09-25', '9000000006', 'Trichy'),
('Vijay Kumar', '1972-01-10', '9000000007', 'Chennai'),
('Anitha P', '2000-03-14', '9000000008', 'Coimbatore'),
('Suresh B', '1982-12-30', '9000000009', 'Erode'),
('Lakshmi N', '1995-07-22', '9000000010', 'Madurai'),
('Ramesh K', '1958-05-16', '9000000011', 'Salem'),
('Nithya V', '1990-10-08', '9000000012', 'Chennai');

INSERT INTO agents
(agent_name, branch, phone)
VALUES
('Senthil Kumar', 'Chennai Central', '9100000001'),
('Mohan Raj', 'Coimbatore', '9100000002'),
('Kavitha S', 'Madurai', '9100000003'),
('Prakash R', 'Salem', '9100000004'),
('Deepa M', 'Trichy', '9100000005'),
('Arun Prasad', 'Chennai South', '9100000006'),
('Geetha P', 'Erode', '9100000007'),
('Manoj K', 'Coimbatore North', '9100000008'),
('Revathi N', 'Madurai East', '9100000009'),
('Sathish V', 'Chennai West', '9100000010');

INSERT INTO products
(product_name, product_type)
VALUES
('Life Secure', 'Life Insurance'),
('Health Plus', 'Health Insurance'),
('Vehicle Protect', 'Motor Insurance'),
('Home Shield', 'Property Insurance'),
('Travel Safe', 'Travel Insurance');

INSERT INTO policies
(policy_number, customer_id, product_id, agent_id,
 start_date, expiry_date, premium_amount, policy_status)
VALUES
('POL1001', 1, 1, 1, '2026-01-10', '2027-01-09', 25000.00, 'ACTIVE'),
('POL1002', 1, 2, 2, '2026-03-15', '2027-03-14', 12000.00, 'ACTIVE'),
('POL1003', 2, 2, 2, '2026-02-01', '2026-12-30', 15000.00, 'ACTIVE'),
('POL1004', 3, 3, 3, '2026-04-10', '2027-04-09', 18000.00, 'ACTIVE'),
('POL1005', 4, 1, 4, '2026-05-05', '2027-05-04', 22000.00, 'ACTIVE'),
('POL1006', 5, 4, 5, '2026-06-12', '2027-06-11', 30000.00, 'ACTIVE'),
('POL1007', 6, 2, 6, '2026-07-01', '2027-07-01', 14000.00, 'ACTIVE'),
('POL1008', 7, 3, 7, '2026-08-20', '2027-01-05', 16000.00, 'ACTIVE'),
('POL1009', 8, 5, 8, '2026-09-10', '2027-09-09', 8000.00, 'ACTIVE'),
('POL1010', 9, 1, 9, '2026-10-01', '2027-09-30', 28000.00, 'ACTIVE'),
('POL1011', 10, 4, 10, '2026-11-01', '2027-10-31', 35000.00, 'ACTIVE'),
('POL1012', 2, 3, 1, '2026-11-15', '2027-11-14', 19000.00, 'ACTIVE'),
('POL1013', 11, 1, 3, '2025-01-01', '2026-01-01', 20000.00, 'EXPIRED'),
('POL1014', 12, 5, 5, '2026-12-01', '2027-01-15', 9000.00, 'ACTIVE'),
('POL1015', 3, 2, 2, '2026-12-10', '2027-12-09', 17000.00, 'ACTIVE');

INSERT INTO premiums
(policy_id, payment_date, premium_amount, payment_status)
VALUES
(1, '2026-01-10', 25000.00, 'PAID'),
(2, '2026-03-15', 12000.00, 'PAID'),
(3, '2026-02-01', 15000.00, 'PAID'),
(4, '2026-04-10', 18000.00, 'PAID'),
(5, '2026-05-05', 22000.00, 'PAID'),
(6, '2026-06-12', 30000.00, 'PAID'),
(7, '2026-07-01', 14000.00, 'PAID'),
(8, '2026-08-20', 16000.00, 'PAID'),
(9, '2026-09-10', 8000.00, 'PENDING'),
(10, '2026-10-01', 28000.00, 'PAID'),
(11, '2026-11-01', 35000.00, 'PAID'),
(12, '2026-11-15', 19000.00, 'PAID'),
(13, '2025-01-01', 20000.00, 'PAID'),
(14, '2026-12-01', 9000.00, 'PENDING'),
(15, '2026-12-10', 17000.00, 'PAID'),
(1, '2026-07-10', 25000.00, 'PAID'),
(2, '2026-09-15', 12000.00, 'PAID'),
(3, '2026-08-01', 15000.00, 'OVERDUE'),
(4, '2026-10-10', 18000.00, 'PAID'),
(5, '2026-11-05', 22000.00, 'PAID');

INSERT INTO claims
(policy_id, claim_date, claim_amount, claim_status)
VALUES
(1, '2026-06-10', 5000.00, 'APPROVED'),
(2, '2026-08-15', 3000.00, 'APPROVED'),
(3, '2026-09-01', 12000.00, 'APPROVED'),
(4, '2026-10-10', 9000.00, 'SUBMITTED'),
(6, '2026-09-12', 10000.00, 'APPROVED'),
(7, '2026-11-01', 4000.00, 'REJECTED'),
(8, '2026-11-20', 6000.00, 'APPROVED'),
(10, '2026-12-01', 7000.00, 'SUBMITTED'),
(11, '2026-12-05', 15000.00, 'APPROVED'),
(13, '2025-08-01', 8000.00, 'APPROVED');
