use food_delivery_db;

SELECT 
	COUNT(*) AS total_customers,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(email IS NULL) AS missing_email,
    SUM(phone IS NULL) AS missing_phone,
    SUM(city IS NULL) AS missing_city
FROM customers;

SELECT 
	COUNT(*) AS total_restaurants,
    SUM(restaurant_id IS NULL) AS missing_restaurant_id,
    SUM(restaurant_name IS NULL) AS missing_name,
    SUM(cuisine_type IS NULL) AS missing_cuisine,
    SUM(city IS NULL) AS missing_city
FROM restaurants;


SELECT 
	COUNT(*) AS total_menu_items,
    SUM(menu_item_id IS NULL) AS missing_item_id,
    SUM(restaurant_id IS NULL) AS missing_restaurant_id,
    SUM(item_name IS NULL) AS missing_item_name,
    SUM(price IS NULL) AS missing_price
FROM menu_items;

SELECT 
	COUNT(*) AS total_orders,
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(restaurant_id IS NULL) AS missing_restaurant_id,
    SUM(total_amount IS NULL) AS missing_total_amount
FROM orders;

SELECT
    COUNT(*) AS total_order_items,
    SUM(order_item_id IS NULL) AS missing_order_item_id,
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(menu_item_id IS NULL) AS missing_menu_item_id,
    SUM(quantity IS NULL) AS missing_quantity,
    SUM(subtotal IS NULL) AS missing_subtotal
FROM order_items;

SELECT 
	 customer_id,
     COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT 
	 restaurant_id,
     COUNT(*) AS duplicate_count
FROM restaurants
GROUP BY restaurant_id
HAVING COUNT(*) > 1;

SELECT
    menu_item_id,
    COUNT(*) AS duplicate_count
FROM menu_items
GROUP BY menu_item_id
HAVING COUNT(*) > 1;

SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT
    order_item_id,
    COUNT(*) AS duplicate_count
FROM order_items
GROUP BY order_item_id
HAVING COUNT(*) > 1;

SELECT o.order_id, o.customer_id
FROM orders o 
LEFT JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT 
	o.order_id,
    o.restaurant_id
FROM orders o 
LEFT JOIN restaurants r 
ON o.restaurant_id = r.restaurant_id
WHERE r.restaurant_id IS NULL;

SELECT 
	m.menu_item_id,
    m.restaurant_id
FROM menu_items m 
LEFT JOIN restaurants r 
ON m.restaurant_id = r.restaurant_id
WHERE r.restaurant_id IS NULL;

SELECT 
	 oi.order_item_id,
     oi.order_id
FROM order_items oi
LEFT JOIN orders o 
ON oi.order_id = o.order_id
WHERE  o.order_id IS NULL;

SELECT
    oi.order_item_id,
    oi.menu_item_id
FROM order_items oi
LEFT JOIN menu_items m
ON oi.menu_item_id = m.menu_item_id
WHERE m.menu_item_id IS NULL;