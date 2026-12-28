
CREATE DATABASE IF NOT EXISTS Day8_BankFundsTransferDB;

USE Day8_BankFundsTransferDB;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    balance DECIMAL(12,2) NOT NULL,
    account_status ENUM('ACTIVE', 'FROZEN', 'CLOSED') NOT NULL,
    CHECK (balance >= 0)
) ENGINE = InnoDB;

CREATE TABLE bank_transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    transaction_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    transaction_type ENUM('DEBIT', 'CREDIT') NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    balance_after DECIMAL(12,2) NOT NULL,
    description VARCHAR(255),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id),
    CHECK (amount > 0)
) ENGINE = InnoDB;

SHOW TABLES;
