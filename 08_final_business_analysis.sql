USE ecommerce_analytics;

SELECT * FROM products;
SELECT * FROM orders;
SELECT
    p.product_id,
    p.product_name,
    SUM(o.quantity) AS total_quantity_sold
FROM products AS p
INNER JOIN orders AS o
ON p.product_id = o.product_id
GROUP BY
p.product_id,
p.product_name
ORDER BY
total_quantity_sold DESC,
p.product_id ASC
LIMIT 5;

SELECT * FROM products;
SELECT * FROM orders;

SELECT
    p.product_id,
    p.product_name,
    SUM(o.quantity * p.price) AS total_revenue
FROM products AS p
INNER JOIN orders AS o
ON p.product_id = o.product_id
GROUP BY
p.product_id,
p.product_name
ORDER BY
total_revenue DESC,
p.product_id ASC
LIMIT 5;

SELECT * FROM categories;
select * FROM products;

SELECT
    c.category_id,
    c.category_name,
    SUM(o.quantity * p.price) AS total_revenue
FROM categories AS c
INNER JOIN products AS p
ON c.category_id = p.category_id
INNER JOIN orders AS o
ON p.product_id = o.product_id
GROUP BY
c.category_id,
c.category_name
ORDER BY
total_revenue DESC,
c.category_id ASC;

select * from products;
select * from orders;
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS revenue_month,
    SUM(o.quantity * p.price) AS total_revenue
FROM orders AS o
INNER JOIN products AS p
ON o.product_id = p.product_id
GROUP BY
revenue_month
ORDER BY
revenue_month ASC;

SELECT * FROM ORDERS;
SELECT * FROM PRODUCTS;
SELECT
    o.order_date,
    SUM(o.quantity * p.price) AS total_revenue
FROM orders AS o
INNER JOIN products AS p
ON o.product_id = p.product_id
GROUP BY
o.order_date
ORDER BY
o.order_date ASC;





