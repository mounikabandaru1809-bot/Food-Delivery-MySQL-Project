use food_delivery_db;

SELECT order_id,customer_id,restaurant_id,order_date,order_status,total_amount
FROM orders
WHERE order_status = "Delivered";

SELECT order_id,customer_id,restaurant_id,order_date,order_status,total_amount
FROM orders
WHERE total_amount > 500;

SELECT DISTINCT payment_status FROM orders;

SELECT order_id,customer_id,payment_status,total_amount,payment_method
FROM orders
WHERE payment_status = "Success";

SELECT DISTINCT order_status FROM orders;

SELECT order_id,customer_id,order_status,total_amount,restaurant_id,order_date
FROM orders
WHERE  order_status = "Cancelled";

SELECT DISTINCT city FROM customers;

SELECT customer_id,first_name,last_name,email,city,state
FROM customers
WHERE city = "Hyderabad";

SELECT restaurant_id,restaurant_name,cuisine_type,city,rating
FROM restaurants
WHERE  rating > 4.0;

SELECT order_id,customer_id,order_date,total_amount
FROM orders
ORDER BY total_amount DESC 
LIMIT 10;

SELECT  order_id,customer_id,restaurant_id,order_date,total_amount
FROM orders
ORDER BY order_date DESC 
LIMIT 10;

SELECT DISTINCT payment_method FROM orders;

SELECT order_id,customer_id,payment_method,payment_status,total_amount
FROM orders
WHERE payment_method = "UPI";

SELECT order_id,customer_id,order_date,total_amount
FROM orders
WHERE total_amount BETWEEN 200 AND 1000;

