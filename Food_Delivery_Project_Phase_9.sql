use food_delivery_db;

SELECT
    order_id,
    customer_id,
    total_amount,
    ROW_NUMBER() OVER (
        ORDER BY total_amount DESC
    ) AS row_num
FROM orders;

SELECT
    order_id,
    total_amount,
    RANK() OVER (
        ORDER BY total_amount DESC
    ) AS order_rank
FROM orders;

SELECT
    order_id,
    total_amount,
    DENSE_RANK() OVER (
        ORDER BY total_amount DESC
    ) AS order_dense_rank
FROM orders;

SELECT
    customer_id,
    order_id,
    total_amount,
    RANK() OVER (
        PARTITION BY customer_id
        ORDER BY total_amount DESC
    ) AS customer_order_rank
FROM orders;

SELECT
    order_id,
    order_date,
    total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date, order_id
    ) AS running_sales
FROM orders;

SELECT
    order_id,
    customer_id,
    total_amount,
    AVG(total_amount) OVER () AS average_order_amount
FROM orders;

WITH ranked_orders AS (
    SELECT
        customer_id,
        order_id,
        total_amount,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY total_amount DESC
        ) AS row_num
    FROM orders
)
SELECT
    customer_id,
    order_id,
    total_amount
FROM ranked_orders
WHERE row_num = 1;

SELECT
    customer_id,
    order_id,
    order_date,
    total_amount,
    LAG(total_amount) OVER (
        PARTITION BY customer_id
        ORDER BY order_date, order_id
    ) AS previous_order_amount
FROM orders;

SELECT
    customer_id,
    order_id,
    order_date,
    total_amount,
    LEAD(total_amount) OVER (
        PARTITION BY customer_id
        ORDER BY order_date, order_id
    ) AS next_order_amount
FROM orders;

SELECT
    order_id,
    customer_id,
    total_amount,
    NTILE(4) OVER (
        ORDER BY total_amount DESC
    ) AS spending_group
FROM orders;

WITH restaurant_sales AS (
    SELECT
        r.restaurant_id,
        r.restaurant_name,
        SUM(o.total_amount) AS total_sales
    FROM restaurants r
    INNER JOIN orders o
        ON r.restaurant_id = o.restaurant_id
    GROUP BY
        r.restaurant_id,
        r.restaurant_name
),
ranked_restaurants AS (
    SELECT
        restaurant_id,
        restaurant_name,
        total_sales,
        DENSE_RANK() OVER (
            ORDER BY total_sales DESC
        ) AS sales_rank
    FROM restaurant_sales
)
SELECT
    restaurant_id,
    restaurant_name,
    total_sales,
    sales_rank
FROM ranked_restaurants
WHERE sales_rank <= 3
ORDER BY sales_rank;

WITH latest_orders AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        total_amount,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_date DESC, order_id DESC
        ) AS row_num
    FROM orders
)
SELECT
    customer_id,
    order_id,
    order_date,
    total_amount
FROM latest_orders
WHERE row_num = 1;