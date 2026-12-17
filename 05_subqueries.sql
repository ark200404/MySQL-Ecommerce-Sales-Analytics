use ecommerce_analytics;

select * from products;
SELECT product_id, product_name, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

SELECT * FROM CUSTOMERS;
SELECT * FROM ORDERS;
SELECT * FROM PRODUCTS;

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(o.quantity * p.price) AS total_spending
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN products AS p
    ON o.product_id = p.product_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING SUM(o.quantity * p.price) > (
    SELECT AVG(customer_spending)
    FROM (
        SELECT
            SUM(o2.quantity * p2.price) AS customer_spending
        FROM orders AS o2
        INNER JOIN products AS p2
            ON o2.product_id = p2.product_id
        GROUP BY o2.customer_id
    ) AS customer_totals
)
ORDER BY total_spending DESC;

select * from products;
SELECT
    p1.product_id,
    p1.product_name,
    p1.category_id,
    p1.price
FROM products AS p1
WHERE p1.price > (
    SELECT AVG(p2.price)
    FROM products AS p2
    WHERE p2.category_id = p1.category_id
)
ORDER BY
    p1.category_id ASC,
    p1.price DESC;
  select * from customers;  
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
)
ORDER BY
    c.customer_id ASC;
 
 select * from customers;
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
)
ORDER BY
    c.customer_id ASC;
    
    



 































































































































       