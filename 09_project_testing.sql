USE ecommerce_analytics;
SELECT
    SUM(category_revenue) AS total_category_revenue
FROM (
    SELECT
        c.category_id,
        SUM(o.quantity * p.price) AS category_revenue
    FROM categories AS c
    INNER JOIN products AS p
        ON c.category_id = p.category_id
    INNER JOIN orders AS o
        ON p.product_id = o.product_id
    GROUP BY c.category_id
) AS category_totals;
