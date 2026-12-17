USE ecommerce_analytics;

SELECT * FROM products;
SELECT * FROM orders;
CREATE OR REPLACE VIEW order_details_view AS
SELECT
    o.order_id,
    o.order_date,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    p.product_name,
    o.quantity,
    p.price,
    (o.quantity * p.price) AS total_amount
FROM orders AS o
INNER JOIN customers AS c
ON o.customer_id = c.customer_id
INNER JOIN products AS p
ON o.product_id = p.product_id;
    
SELECT *
FROM order_details_view
ORDER BY total_amount DESC, order_id ASC;

select * FROM customers;
SELECT
    customer_id,
    customer_name,
    total_orders,
    total_spending
FROM customer_order_summary
WHERE total_spending > 20000
ORDER BY total_spending DESC, customer_id ASC;

SELECT * FROM products;
SELECT * FROM orders;

CREATE OR REPLACE VIEW product_sales_summary AS
SELECT
    p.product_id,
    p.product_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.quantity) AS total_quantity_sold,
    SUM(o.quantity * p.price) AS total_revenue
FROM products AS p
INNER JOIN orders AS o
ON p.product_id = o.product_id
GROUP BY
p.product_id,
p.product_name;
    
SELECT *
FROM product_sales_summary;


