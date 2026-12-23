CREATE DATABASE IF NOT EXISTS telecom_usage_billing_db;
USE telecom_usage_billing_db;

DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS data_usage;
DROP TABLE IF EXISTS call_records;
DROP TABLE IF EXISTS subscribers;
DROP TABLE IF EXISTS plans;

CREATE TABLE plans (
    plan_id INT PRIMARY KEY AUTO_INCREMENT,
    plan_name VARCHAR(80) NOT NULL UNIQUE,
    plan_type VARCHAR(30) NOT NULL,
    monthly_rental DECIMAL(10,2) NOT NULL,
    data_limit_gb DECIMAL(8,2) NOT NULL,
    CHECK (monthly_rental >= 0),
    CHECK (data_limit_gb >= 0)
);

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    circle VARCHAR(50) NOT NULL,
    plan_id INT NOT NULL,
    activation_date DATE NOT NULL,
    subscriber_status ENUM('ACTIVE', 'INACTIVE') DEFAULT 'ACTIVE',
    CONSTRAINT fk_subscriber_plan
        FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE call_records (
    call_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    call_date DATE NOT NULL,
    duration_minutes DECIMAL(8,2) NOT NULL,
    CONSTRAINT fk_call_subscriber
        FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CHECK (duration_minutes >= 0)
);

CREATE TABLE data_usage (
    usage_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    usage_date DATE NOT NULL,
    data_used_gb DECIMAL(8,2) NOT NULL,
    CONSTRAINT fk_usage_subscriber
        FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CHECK (data_used_gb >= 0)
);

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    invoice_number VARCHAR(30) NOT NULL UNIQUE,
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    invoice_amount DECIMAL(10,2) NOT NULL,
    payment_status ENUM('PAID', 'UNPAID', 'PARTIAL') DEFAULT 'UNPAID',
    paid_date DATE NULL,
    CONSTRAINT fk_invoice_subscriber
        FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CHECK (invoice_amount >= 0),
    CHECK (due_date >= invoice_date)
);
