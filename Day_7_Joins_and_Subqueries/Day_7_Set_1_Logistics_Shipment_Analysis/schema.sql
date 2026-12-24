CREATE DATABASE IF NOT EXISTS logistics_shipment_db;

USE logistics_shipment_db;

CREATE TABLE hubs (
    hub_id INT AUTO_INCREMENT PRIMARY KEY,
    hub_name VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE carriers (
    carrier_id INT AUTO_INCREMENT PRIMARY KEY,
    carrier_name VARCHAR(100) NOT NULL UNIQUE,
    contact_number VARCHAR(15) NOT NULL UNIQUE
) ENGINE = InnoDB;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    city VARCHAR(100) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    designation VARCHAR(60) NOT NULL,
    supervisor_id INT NULL,

    CONSTRAINT fk_employee_supervisor
        FOREIGN KEY (supervisor_id)
        REFERENCES employees(employee_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE shipments (
    shipment_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    carrier_id INT NOT NULL,
    origin_hub_id INT NOT NULL,
    destination_hub_id INT NOT NULL,
    employee_id INT NOT NULL,
    shipment_date DATE NOT NULL,
    promised_delivery DATE NOT NULL,
    actual_delivery DATE NULL,
    shipping_cost DECIMAL(10,2) NOT NULL,
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'In Transit',

    CONSTRAINT chk_shipping_cost
        CHECK (shipping_cost >= 0),

    CONSTRAINT chk_shipment_dates
        CHECK (promised_delivery >= shipment_date),

    CONSTRAINT chk_shipment_status
        CHECK (
            shipment_status IN (
                'Booked',
                'In Transit',
                'Delivered',
                'Delayed'
            )
        ),

    CONSTRAINT fk_shipment_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_shipment_carrier
        FOREIGN KEY (carrier_id)
        REFERENCES carriers(carrier_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_shipment_origin
        FOREIGN KEY (origin_hub_id)
        REFERENCES hubs(hub_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_shipment_destination
        FOREIGN KEY (destination_hub_id)
        REFERENCES hubs(hub_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_shipment_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE delivery_events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    shipment_id INT NOT NULL,
    hub_id INT NOT NULL,
    event_type VARCHAR(60) NOT NULL,
    event_date DATETIME NOT NULL,
    event_description VARCHAR(255),

    CONSTRAINT fk_event_shipment
        FOREIGN KEY (shipment_id)
        REFERENCES shipments(shipment_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_event_hub
        FOREIGN KEY (hub_id)
        REFERENCES hubs(hub_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE = InnoDB;
