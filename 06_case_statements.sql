use ecommerce_analytics;

select * from products;
SELECT * FROM Products;
SELECT
    product_id,
    product_name,
    price,
    CASE
        WHEN price > 50000 THEN 'High Price'
        WHEN price BETWEEN 10000 AND 50000 THEN 'Medium Price'
        ELSE 'Low Price'
    END AS price_category
FROM products
ORDER BY
    price DESC,
    product_id ASC;
  
   select * from customers;
   select * from orders;
   select * from products;
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(o.quantity * p.price) AS total_spending,
    CASE
        WHEN SUM(o.quantity * p.price) > 50000 THEN 'High Spender'
        WHEN SUM(o.quantity * p.price) BETWEEN 20000 AND 50000 THEN 'Medium Spender'
        ELSE 'Low Spender'
    END AS spending_category
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
JOIN products AS p
    ON o.product_id = p.product_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY
    total_spending DESC,
    c.customer_id ASC;
    
    select * from payments;
SELECT
    payment_id,
    order_id,
    payment_method,
    payment_status,
    CASE
        WHEN payment_status = 'Paid' THEN 'Successful'
        WHEN payment_status = 'Pending' THEN 'Awaiting Payment'
        WHEN payment_status = 'Failed' THEN 'Unsuccessful'
        ELSE 'Other'
    END AS payment_category
FROM payments
ORDER BY
    payment_id ASC;

 select  * from products;
SELECT
    product_id,
    product_name,
    stock_quantity,
    CASE
        WHEN stock_quantity > 100 THEN 'High Stock'
        WHEN stock_quantity BETWEEN 50 AND 100 THEN 'Medium Stock'
        ELSE 'Low Stock'
    END AS stock_category
FROM products
ORDER BY
stock_quantity DESC,
product_id ASC;



