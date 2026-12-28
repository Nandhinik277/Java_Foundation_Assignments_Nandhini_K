
USE Day8_BankFundsTransferDB;

INSERT INTO accounts
(account_id, customer_name, balance, account_status)
VALUES
(1001, 'Arun', 20000.00, 'ACTIVE'),
(1002, 'Priya', 10000.00, 'ACTIVE'),
(1003, 'Rahul', 5000.00, 'ACTIVE'),
(1004, 'Divya', 15000.00, 'FROZEN'),
(1005, 'Karthik', 1000.00, 'ACTIVE');

SELECT * FROM accounts;
