-- Seed data — deliberately includes real-world data issues to validate with queries.sql
-- Each anomaly is flagged inline so it's clear which rows are "bugs" on purpose.

INSERT INTO customers (id, name, email, country) VALUES
(1, 'Ana Torres', 'ana.torres@mail.com', 'MX'),
(2, 'Luis Gomez', 'luis.gomez@mail.com', 'MX'),
(3, 'Maria Fernandez', 'maria.fernandez@mail.com', 'CO'),
(4, 'John Smith', 'john.smith@mail.com', 'US'),
(5, 'Emma Wilson', 'emma.wilson@mail.com', 'US'),
(6, 'Carlos Ruiz', 'carlos.ruiz@mail.com', 'MX'),
(7, 'Sofia Castro', 'sofia.castro@mail.com', 'AR'),
(8, 'Diego Herrera', 'diego.herrera@mail.com', 'MX'),
(9, 'Laura Jimenez', 'laura.jimenez@mail.com', 'ES'),
(10, 'Pedro Alvarez', 'pedro.alvarez@mail.com', 'MX'),
(11, 'Lucia Romero', 'lucia.romero@mail.com', 'CO'),
(12, 'Marco Rossi', 'marco.rossi@mail.com', 'IT'),
(13, 'Ana Torres', 'ana.torres@mail.com', 'MX'),  -- DUPLICATE: same email as id 1 (signup dedup bug)
(14, 'Julia Kim', NULL, 'KR'),                     -- NULL email (missing required field)
(15, 'Tomas Diaz', 'tomas.diaz@mail.com', 'MX');

INSERT INTO products (id, name, category, price) VALUES
(1, 'Wireless Mouse', 'Electronics', 19.99),
(2, 'Mechanical Keyboard', 'Electronics', 59.99),
(3, 'USB-C Hub', 'Electronics', 24.50),
(4, 'Yoga Mat', 'Fitness', 15.00),
(5, 'Water Bottle', 'Fitness', 9.99),
(6, 'Desk Lamp', 'Home', 22.75),
(7, 'Backpack', 'Accessories', 34.99),
(8, 'Notebook Set', 'Office', 8.50),
(9, 'Bluetooth Speaker', 'Electronics', 45.00),
(10, 'Phone Stand', 'Electronics', 12.00),
(11, 'Broken Listing', 'Electronics', 0.00);        -- invalid price, never ordered

INSERT INTO orders (id, customer_id, order_date, total_amount) VALUES
(1, 1, '2026-06-01', 79.98),
(2, 2, '2026-06-02', 49.00),
(3, 3, '2026-06-03', 34.98),
(4, 4, '2026-06-04', 50.00),   -- MISMATCH: real sum of items is 57.74, not 50.00
(5, 5, '2026-06-05', 25.50),
(6, 6, '2026-06-06', 45.00),
(7, 2, '2026-06-07', 31.99),
(8, 8, '2026-06-08', 71.99),
(9, NULL, '2026-06-09', 9.99), -- NULL customer_id (guest checkout not linked)
(10, 10, '2026-06-10', 39.50),
(11, 11, '2026-06-11', 69.98),
(12, 12, '2026-06-12', 62.00);

INSERT INTO order_items (id, order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 1, 19.99),
(2, 1, 2, 1, 59.99),
(3, 2, 3, 2, 24.50),
(4, 3, 4, 1, 15.00),
(5, 3, 5, 2, 9.99),
(6, 4, 6, 1, 22.75),
(7, 4, 7, 1, 34.99),
(8, 5, 8, 3, 8.50),
(9, 6, 9, 1, 45.00),
(10, 7, 1, 1, 19.99),
(11, 7, 99, 1, 12.00),  -- ORPHAN: product_id 99 doesn't exist in products
(12, 8, 10, 1, 12.00),
(13, 8, 2, 1, 59.99),
(14, 9, 5, 1, 9.99),
(15, 10, 3, 1, 24.50),
(16, 10, 4, 1, 15.00),
(17, 11, 7, 2, 34.99),
(18, 12, 9, 1, 45.00),
(19, 12, 8, 2, 8.50);
