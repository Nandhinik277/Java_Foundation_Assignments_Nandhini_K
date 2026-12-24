USE bank_loan_db;

INSERT INTO branches (branch_id, branch_name, city) VALUES
(1, 'Chennai Main Branch', 'Chennai'),
(2, 'Coimbatore Branch', 'Coimbatore'),
(3, 'Bangalore Branch', 'Bangalore'),
(4, 'Madurai Branch', 'Madurai');

INSERT INTO customers
(customer_id, customer_name, phone, age) VALUES
(1, 'Arun Kumar', '9876500001', 35),
(2, 'Priya Sharma', '9876500002', 29),
(3, 'Karthik Raj', '9876500003', 42),
(4, 'Divya Suresh', '9876500004', 31),
(5, 'Rahul Verma', '9876500005', 45),
(6, 'Meena Lakshmi', '9876500006', 38),
(7, 'Vijay Anand', '9876500007', 27),
(8, 'Anitha Devi', '9876500008', 33);

INSERT INTO loans
(loan_id, customer_id, branch_id, loan_type,
 principal_amount, interest_rate, loan_date,
 loan_status, overdue_installments) VALUES
(101, 1, 1, 'Home Loan', 2500000, 8.50, '2025-01-10', 'ACTIVE', 4),
(102, 2, 1, 'Personal Loan', 300000, 11.00, '2025-03-15', 'ACTIVE', 1),
(103, 1, 2, 'Car Loan', 800000, 9.00, '2025-06-20', 'ACTIVE', 0),
(104, 3, 2, 'Business Loan', 1500000, 10.00, '2024-11-05', 'ACTIVE', 5),
(105, 4, 3, 'Education Loan', 600000, 7.50, '2025-08-12', 'ACTIVE', 2),
(106, 5, 3, 'Home Loan', 3200000, 8.25, '2024-09-01', 'ACTIVE', 0),
(107, 6, 1, 'Personal Loan', 450000, 12.00, '2025-10-10', 'ACTIVE', 0),
(108, 7, 2, 'Car Loan', 900000, 9.25, '2025-12-01', 'ACTIVE', 4),
(109, 8, 3, 'Business Loan', 1100000, 10.50, '2026-01-15', 'ACTIVE', 0),
(110, 3, 1, 'Personal Loan', 200000, 11.50, '2026-03-10', 'ACTIVE', 0);

INSERT INTO repayments
(repayment_id, loan_id, repayment_date, amount, payment_mode) VALUES
(1, 101, DATE_SUB(CURDATE(), INTERVAL 20 DAY), 25000, 'Online'),
(2, 101, DATE_SUB(CURDATE(), INTERVAL 90 DAY), 25000, 'Cash'),
(3, 102, DATE_SUB(CURDATE(), INTERVAL 15 DAY), 10000, 'Online'),
(4, 103, DATE_SUB(CURDATE(), INTERVAL 100 DAY), 18000, 'UPI'),
(5, 104, DATE_SUB(CURDATE(), INTERVAL 80 DAY), 30000, 'Online'),
(6, 105, DATE_SUB(CURDATE(), INTERVAL 25 DAY), 12000, 'UPI'),
(7, 106, DATE_SUB(CURDATE(), INTERVAL 10 DAY), 35000, 'Online'),
(8, 107, DATE_SUB(CURDATE(), INTERVAL 120 DAY), 15000, 'Cash'),
(9, 108, DATE_SUB(CURDATE(), INTERVAL 75 DAY), 20000, 'UPI'),
(10, 109, DATE_SUB(CURDATE(), INTERVAL 30 DAY), 22000, 'Online');

INSERT INTO loan_guarantors
(loan_id, guarantor_customer_id, relationship_type) VALUES
(101, 2, 'Spouse'),
(102, 1, 'Friend'),
(104, 5, 'Relative'),
(105, 3, 'Sibling'),
(106, 4, 'Spouse'),
(108, 6, 'Relative'),
(109, 7, 'Friend'),
(110, 8, 'Sibling');
