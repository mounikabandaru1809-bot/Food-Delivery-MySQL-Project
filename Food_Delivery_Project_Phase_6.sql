use food_delivery_db;

SELECT COUNT(*) AS total_orders FROM orders;

SELECT SUM(total_amount) AS total_order_amount FROM orders;

SELECT AVG(total_amount) AS average_order_amount FROM orders;

SELECT MIN(total_amount) AS minimum_order_amount FROM orders;

SELECT MAX(total_amount) AS maximum_order_amount FROM orders;

SELECT 
	payment_method,
    COUNT(*) AS total_orders
FROM orders
GROUP BY payment_method;

SELECT 
	 order_status,
     COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

SELECT 
	payment_method,
    COUNT(*) AS total_orders
FROM orders
GROUP BY payment_method
HAVING COUNT(*) > 100;

SELECT * FROM orders 
WHERE  total_amount > 500;

SELECT 
	payment_method
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY payment_method, order_status;

SELECT 
	COUNT(*) AS total_orders,
    SUM(total_amount) AS total_amount,
    AVG(total_amount) AS average_amount,
    MIN(total_amount) AS minimum_amount,
    MAX(total_amount) AS maximum_amount
FROM orders;