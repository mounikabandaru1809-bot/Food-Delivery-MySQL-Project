use food_delivery_db;
SELECT 'customers' AS table_name,COUNT(*) AS total_records FROM customers
UNION ALL
SELECT 'restaurants',COUNT(*) FROM restaurants
UNION ALL
SELECT 'menu_items',COUNT(*) FROM menu_items
UNION ALL 
SELECT 'orders',COUNT(*) FROM orders
UNION ALL 
SELECT 'order_items',COUNT(*) FROM order_items;


SELECT
    (SELECT COUNT(*) FROM customers) +
    (SELECT COUNT(*) FROM restaurants) +
    (SELECT COUNT(*) FROM menu_items) +
    (SELECT COUNT(*) FROM orders) +
    (SELECT COUNT(*) FROM order_items)
    AS total_no_of_records;