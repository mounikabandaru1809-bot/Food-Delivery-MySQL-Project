use food_delivery_db;

SELECT
    COUNT(*) AS total_customers
FROM customers;

SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;

SELECT
    gender,
    COUNT(*) AS total_customers
FROM customers
GROUP BY gender;

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_orders DESC
LIMIT 10;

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
ORDER BY total_orders DESC
LIMIT 10;

SELECT
    r.restaurant_name,
    SUM(o.total_amount) AS total_revenue
FROM restaurants r
INNER JOIN orders o
    ON r.restaurant_id = o.restaurant_id
GROUP BY
    r.restaurant_id,
    r.restaurant_name
ORDER BY total_revenue DESC;

SELECT
    restaurant_name,
    city,
    rating
FROM restaurants
ORDER BY rating DESC;

SELECT
    SUM(total_amount) AS total_revenue
FROM orders;

SELECT
    AVG(total_amount) AS average_order_value
FROM orders;

SELECT
    order_date,
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS daily_revenue
FROM orders
GROUP BY order_date
ORDER BY order_date;

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS order_month,
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS monthly_revenue
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY order_month;

SELECT
    payment_method,
    COUNT(*) AS total_orders
FROM orders
GROUP BY payment_method
ORDER BY total_orders DESC;

SELECT
    payment_status,
    COUNT(*) AS total_orders,
    SUM(total_amount) AS total_amount
FROM orders
GROUP BY payment_status;

SELECT
    SUM(total_amount) AS successful_payment_revenue
FROM orders
WHERE payment_status = 'SUCCESS';

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

SELECT
    delivery_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY delivery_status
ORDER BY total_orders DESC;

SELECT
    COUNT(*) AS total_orders,
    SUM(
        CASE
            WHEN order_status = 'CANCELLED' THEN 1
            ELSE 0
        END
    ) AS cancelled_orders,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN order_status = 'CANCELLED' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS cancellation_percentage
FROM orders;

SELECT
    m.menu_item_id,
    m.item_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM menu_items m
INNER JOIN order_items oi
    ON m.menu_item_id = oi.menu_item_id
GROUP BY
    m.menu_item_id,
    m.item_name
ORDER BY total_quantity_sold DESC
LIMIT 10;

SELECT
    m.item_name,
    SUM(oi.subtotal) AS total_revenue
FROM menu_items m
INNER JOIN order_items oi
    ON m.menu_item_id = oi.menu_item_id
GROUP BY
    m.menu_item_id,
    m.item_name
ORDER BY total_revenue DESC;

SELECT
    m.vegetarian,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.subtotal) AS total_revenue
FROM menu_items m
INNER JOIN order_items oi
    ON m.menu_item_id = oi.menu_item_id
GROUP BY m.vegetarian;

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(o.total_amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_spending DESC
LIMIT 10;

WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(total_amount) AS total_spending
    FROM orders
    GROUP BY customer_id
)
SELECT
    customer_id,
    total_spending,
    CASE
        WHEN total_spending >= 5000 THEN 'High Value'
        WHEN total_spending >= 2000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM customer_spending
ORDER BY total_spending DESC;

WITH restaurant_sales AS (
    SELECT
        r.restaurant_id,
        r.restaurant_name,
        r.city,
        SUM(o.total_amount) AS total_sales
    FROM restaurants r
    INNER JOIN orders o
        ON r.restaurant_id = o.restaurant_id
    GROUP BY
        r.restaurant_id,
        r.restaurant_name,
        r.city
),
ranked_restaurants AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY city
            ORDER BY total_sales DESC
        ) AS city_rank
    FROM restaurant_sales
)
SELECT *
FROM ranked_restaurants
WHERE city_rank <= 3;

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS total_orders,
    CASE
        WHEN COUNT(o.order_id) >= 10 THEN 'Frequent Customer'
        WHEN COUNT(o.order_id) >= 5 THEN 'Regular Customer'
        ELSE 'Occasional Customer'
    END AS customer_category
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_orders DESC;