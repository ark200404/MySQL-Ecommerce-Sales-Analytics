use ecommerce_analytics;

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * from products;

SELECT o.order_id,
       c.first_name,
       c.last_name,
       o.order_date
FROM customers as c
JOIN orders as o
ON o.customer_id=c.customer_id;

SELECT * FROM orders;
SELECT * from products;

-- The sales team wants to see which product was ordered in each order, along with the product price.

SELECT	o.order_id,
		p.product_name,
		p.price,
		o.quantity
FROM orders as o 
JOIN products as p
ON o.product_id=p.product_id;

-- Expected result: Display the customer's name, ordered product name,
-- and quantity purchased for each order.
SELECT * FROM orders;
SELECT * from products;
SELECT * FROM customers;
SELECT * from employees;
select * from categories;

SELECT c.first_name,
       c.last_name,
       p.product_name,
       o.quantity
FROM products as p
JOIN orders as o
on o.product_id = p.product_id
JOIN customers as c
ON c.customer_id=o.customer_id;
       
-- Expected result: Display the order details, customer's name, and assigned employee's name for each order.
SELECT o.order_id,
       c.first_name AS customer_first_name,
       c.last_name AS customer_last_name,
       e.first_name AS employee_first_name,
       e.last_name AS employee_last_name
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN employees AS e
    ON e.employee_id = o.employee_id;
    
-- Expected result: Display the order ID, customer details,
-- ordered product, and employee details for each order.

SELECT o.order_id,
       c.first_name AS customer_first_name,
       c.last_name AS customer_last_name,
       e.first_name AS employee_first_name,
       e.last_name AS employee_last_name,
       p.product_name
FROM customers as c  
JOIN orders as o
ON o.customer_id=c.customer_id
JOIN products as p 
ON p.product_id=o.product_id
JOIN employees as e
ON e.employee_id=o.employee_id;

-- Expected result: Display every customer along with their order details.
-- Customers who have not placed any order should still appear in the result,
-- with NULL values for the order-related columns.

SELECT c.customer_id,
       c.first_name,
       c.last_name,
       o.order_id
FROM customers as c
LEFT JOIN orders as o
ON o.customer_id=c.customer_id;

-- Expected result: Display customers who have never placed an order.
-- Only customers without a matching order should appear in the result.
-- Their order_id should be NULL.

SELECT c.customer_id,
	   c.first_name,
       c.last_name,
       o.order_id
FROM  customers as c
LEFT JOIN orders as o 
ON o.customer_id=c.customer_id
WHERE order_id is null;

-- Expected result: Display every order along with the
-- corresponding customer details.
-- All orders should appear in the result, including orders
-- that do not have a matching customer record.

SELECT o.order_id,
       c.customer_id,
       c.first_name,
       c.last_name
FROM customers as c
RIGHT JOIN orders as o
ON o.customer_id=c.customer_id;

-- Expected result: Display products that have never appeared
-- in any order. Only products without a matching order
-- should be included in the result.

select * from products;
select * from orders;
SELECT p.product_id,
       p.product_name,
       o.order_id
FROM products as p
LEFT JOIN orders  as o 
ON p.product_id=o.product_id
WHERE o.product_id is null;

-- Expected result: Display every category along with the
-- products belonging to that category.
-- Categories without any products should still appear,
-- with NULL values for the product columns.

SELECT * from products;
select * from categories;
SELECT c.category_id,
        c.category_name,
        p.product_id,
        p.product_name
FROM categories as c
LEFT JOIN products as p
ON c.category_id=p.category_id;
       
-- Expected result: Display pairs of employees who belong to the same department.
-- Each row should show two different employees from the same department.
-- An employee should not be matched with themselves.

SELECT * FROM EMPLOYEES;

SELECT e.first_name AS employee_1,
       em.first_name AS employee_2,
       e.department
FROM employees AS e
INNER JOIN employees AS em
    ON e.department = em.department
   AND e.employee_id < em.employee_id;

SELECT o.order_id,
       c.first_name AS customer_name,
       p.product_name,
       o.quantity,
       p.price,
       o.quantity * p.price AS total_amount
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
INNER JOIN products AS p
    ON o.product_id = p.product_id;
    
SELECT
    c.category_id,
    c.category_name,
    SUM(o.quantity * p.price) AS total_revenue
FROM categories c
JOIN products p
    ON c.category_id = p.category_id
JOIN orders o
    ON p.product_id = o.product_id
GROUP BY
    c.category_id,
    c.category_name
ORDER BY
    total_revenue DESC;
    
SELECT * FROM PRODUCTS;
SELECT * FROM ORDERS;

SELECT
    P.Product_name,
    SUM(O.Quantity * P.Price) AS Total_Revenue
FROM Products AS P
INNER JOIN Orders AS O
    ON P.Product_id = O.Product_id
GROUP BY
    P.Product_id,
    P.Product_name
ORDER BY
    Total_Revenue DESC;

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS revenue_month,
    SUM(o.quantity * p.price) AS total_revenue
FROM orders AS o
JOIN products AS p
    ON o.product_id = p.product_id
GROUP BY
    DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY
    revenue_month ASC;
    
SELECT
    o.order_date,
    SUM(o.quantity * p.price) AS total_revenue
FROM orders AS o
JOIN products AS p
    ON o.product_id = p.product_id
GROUP BY
    o.order_date
ORDER BY
    o.order_date ASC;

SELECT * FROM PRODUCTS;
SELECT * FROM ORDERS;
select * FROM EMPLOYEES;

SELECT e.first_name,
	   e.last_name,
       sum(o.quantity*p.price) AS total_revenue
FROM employees as e
INNER JOIN orders as o 
ON e.employee_id = o.employee_id
INNER JOIN Products as P 
ON P.Product_id=o.product_id
GROUP BY e.employee_id
ORDER BY total_revenue desc;

SELECT * FROM PRODUCTS;
SELECT * FROM ORDERS;
select * FROM PAYMENTS;

SELECT Q.Payment_Method,
	SUM(O.Quantity * P.Price) AS Total_Revenue
FROM Payments as Q
INNER JOIN Orders as o 
ON Q.Order_id=O.Order_id
INNER JOIN Products as p
ON p.product_id=o.product_id
GROUP BY Q.Payment_method 
ORDER BY Total_Revenue DESC ;

       





















































































































































































































































































































