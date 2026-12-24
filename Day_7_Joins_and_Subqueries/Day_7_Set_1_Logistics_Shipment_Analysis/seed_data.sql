USE logistics_shipment_db;

INSERT INTO hubs (hub_id, hub_name, city, region) VALUES
(1, 'Chennai Central Hub', 'Chennai', 'South'),
(2, 'Coimbatore Hub', 'Coimbatore', 'South'),
(3, 'Bangalore Hub', 'Bangalore', 'South'),
(4, 'Hyderabad Hub', 'Hyderabad', 'South'),
(5, 'Mumbai Hub', 'Mumbai', 'West');

INSERT INTO carriers
(carrier_id, carrier_name, contact_number) VALUES
(1, 'BlueDart Logistics', '9876500001'),
(2, 'DTDC Express', '9876500002'),
(3, 'Delhivery Services', '9876500003');

INSERT INTO customers
(customer_id, customer_name, email, city) VALUES
(1, 'Arun Kumar', 'arun@gmail.com', 'Chennai'),
(2, 'Priya Sharma', 'priya@gmail.com', 'Coimbatore'),
(3, 'Rahul Verma', 'rahul@gmail.com', 'Bangalore'),
(4, 'Divya Nair', 'divya@gmail.com', 'Hyderabad'),
(5, 'Karthik Raj', 'karthik@gmail.com', 'Mumbai');

INSERT INTO employees
(employee_id, employee_name, designation, supervisor_id) VALUES
(1, 'Ramesh Kumar', 'Regional Manager', NULL),
(2, 'Suresh Babu', 'Hub Manager', 1),
(3, 'Meena Devi', 'Shipment Coordinator', 2),
(4, 'Vijay Anand', 'Delivery Supervisor', 2),
(5, 'Anitha Raj', 'Operations Executive', 1);

INSERT INTO shipments
(shipment_id, customer_id, carrier_id, origin_hub_id,
 destination_hub_id, employee_id, shipment_date,
 promised_delivery, actual_delivery, shipping_cost,
 shipment_status) VALUES

(1, 1, 1, 1, 1, 2, '2026-11-01', '2026-11-03',
 '2026-11-07', 850.00, 'Delayed'),

(2, 1, 2, 1, 2, 3, '2026-11-02', '2026-11-05',
 '2026-11-06', 650.00, 'Delivered'),

(3, 1, 3, 1, 3, 4, '2026-11-03', '2026-11-06',
 '2026-11-11', 1200.00, 'Delayed'),

(4, 1, 1, 1, 4, 2, '2026-11-04', '2026-11-07',
 '2026-11-07', 950.00, 'Delivered'),

(5, 1, 2, 1, 5, 3, '2026-11-05', '2026-11-09',
 '2026-11-12', 1500.00, 'Delayed'),

(6, 2, 1, 2, 1, 4, '2026-11-06', '2026-11-09',
 '2026-11-09', 700.00, 'Delivered'),

(7, 2, 2, 2, 3, 3, '2026-11-07', '2026-11-10',
 '2026-11-14', 1100.00, 'Delayed'),

(8, 3, 3, 3, 2, 5, '2026-11-08', '2026-11-12',
 '2026-11-13', 900.00, 'Delivered'),

(9, 3, 1, 3, 4, 4, '2026-11-09', '2026-11-12',
 '2026-11-17', 1350.00, 'Delayed'),

(10, 4, 2, 4, 1, 2, '2026-11-10', '2026-11-14',
 '2026-11-14', 800.00, 'Delivered'),

(11, 5, 3, 4, 3, 5, '2026-11-11', '2026-11-15',
 '2026-11-18', 1250.00, 'Delayed'),

(12, 5, 1, 2, 4, 3, '2026-11-12', '2026-11-16',
 NULL, 1000.00, 'In Transit');

INSERT INTO delivery_events
(event_id, shipment_id, hub_id, event_type,
 event_date, event_description) VALUES

(1, 1, 1, 'Shipment Booked', '2026-11-01 09:00:00',
 'Shipment registered at Chennai'),

(2, 1, 2, 'In Transit', '2026-11-04 10:00:00',
 'Shipment reached transit hub'),

(3, 1, 1, 'Delivered', '2026-11-07 15:00:00',
 'Shipment delivered'),

(4, 2, 2, 'Delivered', '2026-11-06 12:00:00',
 'Shipment delivered at Coimbatore'),

(5, 3, 3, 'Delayed', '2026-11-11 14:00:00',
 'Shipment delayed during transit'),

(6, 4, 4, 'Delivered', '2026-11-07 11:00:00',
 'Shipment delivered at Hyderabad'),

(7, 5, 5, 'Delivered', '2026-11-12 16:00:00',
 'Shipment delivered at Mumbai'),

(8, 6, 1, 'Delivered', '2026-11-09 13:00:00',
 'Shipment delivered at Chennai'),

(9, 7, 3, 'Delayed', '2026-11-14 10:00:00',
 'Shipment delayed during transit'),

(10, 8, 2, 'Delivered', '2026-11-13 12:00:00',
 'Shipment delivered at Coimbatore'),

(11, 9, 4, 'Delayed', '2026-11-17 17:00:00',
 'Shipment delayed during transit'),

(12, 10, 1, 'Delivered', '2026-11-14 11:00:00',
 'Shipment delivered at Chennai'),

(13, 11, 3, 'Delayed', '2026-11-18 15:00:00',
 'Shipment delayed during transit'),

(14, 12, 2, 'In Transit', '2026-11-15 10:00:00',
 'Shipment currently in transit');
