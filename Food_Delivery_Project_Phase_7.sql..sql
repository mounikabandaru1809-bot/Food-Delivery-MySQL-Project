use food_delivery_db;

SELECT 
	c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.total_amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

SELECT 
	c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.total_amount
FROM orders o 
LEFT JOIN customers c
ON o.customer_id = c.customer_id;

SELECT 
	r.restaurant_id,
    r.restaurant_name,
    o.order_id,
    o.total_amount
FROM orders o
LEFT JOIN restaurants r
ON o.restaurant_id = r.restaurant_id;


SELECT 
	r.restaurant_id,
    r.restaurant_name,
    m.menu_item_id,
    m.item_name,
    m.price
FROM restaurants r 
INNER JOIN menu_items m 
ON r.restaurant_id = m.restaurant_id;

SELECT 
	o.order_id,
    m.menu_item_id,
    m.item_name,
    oi.quantity,
    oi.unit_price,
    oi.subtotal
FROM orders o
INNER JOIN order_items oi
	ON o.order_id = oi.order_id
INNER JOIN menu_items m 
	ON oi.menu_item_id = m.menu_item_id;


SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    r.restaurant_name,
    o.order_id,
    o.total_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id;

 SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.payment_status,
    o.total_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.payment_status = 'Success';

SELECT
    r.restaurant_id,
    r.restaurant_name,
    COUNT(o.order_id) AS total_orders
FROM restaurants r
LEFT JOIN orders o
    ON r.restaurant_id = o.restaurant_id
GROUP BY
    r.restaurant_id,
    r.restaurant_name
ORDER BY total_orders DESC;

SELECT
    r.restaurant_id,
    r.restaurant_name,
    COUNT(o.order_id) AS total_orders
FROM restaurants r
INNER JOIN orders o
    ON r.restaurant_id = o.restaurant_id
GROUP BY
    r.restaurant_id,
    r.restaurant_name
HAVING COUNT(o.order_id) > 50
ORDER BY total_orders DESC;

SELECT
    c.first_name,
    c.last_name,
    o.order_id,
    r.restaurant_name,
    o.payment_method
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id;
    
SELECT
    r.restaurant_id,
    r.restaurant_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM restaurants r
INNER JOIN menu_items m
    ON r.restaurant_id = m.restaurant_id
INNER JOIN order_items oi
    ON m.menu_item_id = oi.menu_item_id
GROUP BY
    r.restaurant_id,
    r.restaurant_name
ORDER BY total_quantity_sold DESC;  

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;  