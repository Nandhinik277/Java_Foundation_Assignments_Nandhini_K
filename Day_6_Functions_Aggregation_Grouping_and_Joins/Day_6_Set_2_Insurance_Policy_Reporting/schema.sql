
-- Database: insurance_policy_reporting_db

CREATE DATABASE IF NOT EXISTS insurance_policy_reporting_db;

USE insurance_policy_reporting_db;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    city VARCHAR(60) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE agents (
    agent_id INT AUTO_INCREMENT PRIMARY KEY,
    agent_name VARCHAR(100) NOT NULL,
    branch VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE
) ENGINE = InnoDB;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL UNIQUE,
    product_type VARCHAR(50) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE policies (
    policy_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_number VARCHAR(30) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    agent_id INT NOT NULL,
    start_date DATE NOT NULL,
    expiry_date DATE NOT NULL,
    premium_amount DECIMAL(12,2) NOT NULL,
    policy_status ENUM('ACTIVE', 'EXPIRED', 'CANCELLED') NOT NULL DEFAULT 'ACTIVE',

    CONSTRAINT chk_policy_premium
        CHECK (premium_amount >= 0),

    CONSTRAINT chk_policy_dates
        CHECK (expiry_date >= start_date),

    CONSTRAINT fk_policy_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_policy_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_policy_agent
        FOREIGN KEY (agent_id)
        REFERENCES agents(agent_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE premiums (
    premium_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    payment_date DATE NOT NULL,
    premium_amount DECIMAL(12,2) NOT NULL,
    payment_status ENUM('PAID', 'PENDING', 'OVERDUE') NOT NULL DEFAULT 'PENDING',

    CONSTRAINT chk_premium_amount
        CHECK (premium_amount >= 0),

    CONSTRAINT fk_premium_policy
        FOREIGN KEY (policy_id)
        REFERENCES policies(policy_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE claims (
    claim_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    claim_date DATE NOT NULL,
    claim_amount DECIMAL(12,2) NOT NULL,
    claim_status ENUM('SUBMITTED', 'APPROVED', 'REJECTED') NOT NULL DEFAULT 'SUBMITTED',

    CONSTRAINT chk_claim_amount
        CHECK (claim_amount >= 0),

    CONSTRAINT fk_claim_policy
        FOREIGN KEY (policy_id)
        REFERENCES policies(policy_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE = InnoDB;
