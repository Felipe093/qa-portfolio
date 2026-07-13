-- Data validation queries — QA-oriented SQL over the seed dataset in schema.sql/seed.sql
-- Each query has a comment explaining what it validates and why it matters for QA.
-- Actual results captured by running these against the seeded DB are in RESULTS.md.

-- Q1: Duplicate customers by email (signup/dedup bug — same shape as BUG005 in bug-reports/)
SELECT email, COUNT(*) AS duplicate_count, GROUP_CONCAT(id) AS customer_ids
FROM customers
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1;

-- Q2: Customers missing a required field (email)
SELECT id, name, email
FROM customers
WHERE email IS NULL OR TRIM(email) = '';

-- Q3: Orphaned order_items — referencing a product_id that doesn't exist (referential integrity)
SELECT oi.id AS order_item_id, oi.order_id, oi.product_id
FROM order_items oi
LEFT JOIN products p ON oi.product_id = p.id
WHERE p.id IS NULL;

-- Q4: Orders whose stored total_amount doesn't match the sum of their line items
--     (this is the "cart total is wrong" bug, but at the data layer instead of the UI)
SELECT o.id AS order_id,
       o.total_amount AS stored_total,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS calculated_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.id
GROUP BY o.id
HAVING ROUND(o.total_amount, 2) <> ROUND(SUM(oi.quantity * oi.unit_price), 2);

-- Q5: Orders with a missing customer_id (guest checkout that never got linked to an account)
SELECT id, order_date, total_amount
FROM orders
WHERE customer_id IS NULL;

-- Q6: Products with an invalid price (zero or negative — shouldn't be purchasable)
SELECT id, name, price
FROM products
WHERE price <= 0;

-- Q7: Full order detail — 3-table JOIN (customer + product names alongside line items)
SELECT o.id AS order_id, c.name AS customer, p.name AS product, oi.quantity, oi.unit_price
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON oi.order_id = o.id
JOIN products p ON oi.product_id = p.id
ORDER BY o.id;

-- Q8: Top customers by total spend (aggregation + GROUP BY + ORDER BY)
SELECT c.name, ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_spent
FROM customers c
JOIN orders o ON o.customer_id = c.id
JOIN order_items oi ON oi.order_id = o.id
GROUP BY c.id
ORDER BY total_spent DESC;

-- Q9: Products that have never been ordered (anti-join / LEFT JOIN ... IS NULL)
SELECT p.id, p.name
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.id
WHERE oi.id IS NULL;
