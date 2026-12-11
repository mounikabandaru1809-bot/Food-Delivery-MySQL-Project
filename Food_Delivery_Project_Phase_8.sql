use food_delivery_db;

SELECT
    order_id,
    customer_id,
    total_amount
FROM orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM orders
);

SELECT
    order_id,
    customer_id,
    total_amount
FROM orders
WHERE total_amount < (
    SELECT AVG(total_amount)
    FROM orders
);

SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);

SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
    WHERE customer_id IS NOT NULL
);

SELECT
    restaurant_id,
    restaurant_name,
    rating
FROM restaurants
WHERE rating > (
    SELECT AVG(rating)
    FROM restaurants
);


SELECT
    order_id,
    customer_id,
    total_amount
FROM orders
WHERE customer_id IN (
    SELECT customer_id
    FROM customers
    WHERE city = 'Hyderabad'
);

SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

SELECT
    r1.restaurant_id,
    r1.restaurant_name,
    r1.city,
    r1.rating
FROM restaurants r1
WHERE r1.rating > (
    SELECT AVG(r2.rating)
    FROM restaurants r2
    WHERE r2.city = r1.city
);

WITH average_order AS (
    SELECT
        AVG(total_amount) AS avg_amount
    FROM orders
)
SELECT
    o.order_id,
    o.customer_id,
    o.total_amount
FROM orders o
WHERE o.total_amount > (
    SELECT avg_amount
    FROM average_order
);

WITH restaurant_orders AS (
    SELECT
        restaurant_id,
        COUNT(order_id) AS total_orders,
        SUM(total_amount) AS total_sales
    FROM orders
    GROUP BY restaurant_id
),
restaurant_details AS (
    SELECT
        restaurant_id,
        restaurant_name
    FROM restaurants
)
SELECT
    rd.restaurant_name,
    ro.total_orders,
    ro.total_sales
FROM restaurant_orders ro
INNER JOIN restaurant_details rd
    ON ro.restaurant_id = rd.restaurant_id
ORDER BY ro.total_sales DESC;

WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(total_amount) AS total_spending
    FROM orders
    GROUP BY customer_id
)
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    cs.total_spending
FROM customer_spending cs
INNER JOIN customers c
    ON cs.customer_id = c.customer_id
WHERE cs.total_spending > (
    SELECT AVG(total_spending)
    FROM customer_spending
)
ORDER BY cs.total_spending DESC;

