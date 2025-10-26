SELECT * FROM orders
WHERE order_status = 'delivered'
ORDER BY order_purchase_timestamp DESC
LIMIT 10;
SELECT 
    customer_state, 
    COUNT(customer_unique_id) AS customer_count
FROM 
    customers
GROUP BY 
    customer_state
ORDER BY 
    customer_count DESC;
    SELECT 
    SUM(price) AS total_revenue,
    AVG(price) AS average_price,
    AVG(freight_value) AS average_freight
FROM 
    order_items;
    SELECT 
    p.product_category_name,
    oi.price
FROM 
    order_items AS oi
INNER JOIN 
    products AS p ON oi.product_id = p.product_id
LIMIT 20;
SELECT 
    c.customer_unique_id,
    o.order_id
FROM 
    customers AS c
LEFT JOIN 
    orders AS o ON c.customer_id = o.customer_id
LIMIT 20;
SELECT 
    o.order_status,
    p.product_category_name,
    oi.price
FROM 
    orders AS o
JOIN 
    order_items AS oi ON o.order_id = oi.order_id
JOIN 
    products AS p ON oi.product_id = p.product_id
LIMIT 20;
SELECT 
    order_id, 
    price
FROM 
    order_items
WHERE 
    price > (SELECT AVG(price) FROM order_items);
    SELECT 
    customer_unique_id,
    customer_city
FROM
    customers
WHERE 
    customer_city = (
        SELECT customer_city
        FROM customers
        GROUP BY customer_city
        ORDER BY COUNT(customer_id) DESC
        LIMIT 1
    );
    CREATE VIEW customer_orders_view AS
SELECT 
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    o.order_id,
    o.order_status,
    o.order_purchase_timestamp
FROM 
    customers AS c
JOIN 
    orders AS o ON c.customer_id = o.customer_id;
DROP TABLE customer_orders_view;
CREATE VIEW customer_orders_view AS
SELECT 
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    o.order_id,
    o.order_status,
    o.order_purchase_timestamp
FROM 
    customers AS c
JOIN 
    orders AS o ON c.customer_id = o.customer_id;
CREATE VIEW customer_order_details AS
SELECT 
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    o.order_id,
    o.order_status,
    o.order_purchase_timestamp
FROM 
    customers AS c
JOIN 
    orders AS o ON c.customer_id = o.customer_id;
SELECT * FROM customer_order_details
WHERE customer_state = 'SP';