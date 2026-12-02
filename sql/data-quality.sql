-- Rule 1: Every order must belong to an existing customer.
-- Find orders whose customer_id does not exist in customers.

SELECT o.id, o.customer_id
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.id
WHERE c.id IS NULL;


-- Rule 2: No two customers should share an email address.
-- Find email addresses used by more than one customer.

SELECT email, COUNT(*)
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;

-- Rule 3: Every order item must have a quantity of at least 1.
-- Find order items with zero or negative quantities.

SELECT *
FROM order_items
WHERE quantity < 1;

-- Rule 4: Products must not have negative stock.
-- Find products with stock values below zero.

SELECT *
FROM products
WHERE stock < 0;

-- Rule 5: Every order must contain at least one order item.
-- Find orders that have no associated order items.

SELECT o.id
FROM orders o
LEFT JOIN order_items oi
    ON o.id = oi.order_id
WHERE oi.id IS NULL;

