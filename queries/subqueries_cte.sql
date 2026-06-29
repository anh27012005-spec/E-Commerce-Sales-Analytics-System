USE ecommercesalesanalytics;

#Khách hàng có doanh thu lớn hơn doanh thu trung bình
SELECT
    c.customerId,
    c.fullName,
    SUM(o.total_amount) AS total_revenue
FROM customer c
JOIN orders o
    ON c.customerId = o.customer_id
GROUP BY c.customerId, c.fullName
HAVING SUM(o.total_amount) > (
    SELECT AVG(total_revenue)
    FROM (
        SELECT SUM(total_amount) AS total_revenue
        FROM orders
        GROUP BY customer_id
    ) AS t
);

#Những sản phẩm bán chạy hơn mức trung bình
SELECT
    p.productId,
    p.productName,
    SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_item oi
    ON p.productId = oi.productId
GROUP BY p.productId, p.productName
HAVING SUM(oi.quantity) > (
    SELECT AVG(total_sold)
    FROM (
        SELECT SUM(quantity) AS total_sold
        FROM order_item
        GROUP BY productId
    ) AS t
);

#Category có doanh thu cao nhất
SELECT
    p.categoryId,
    SUM(oi.quantity * oi.price) AS revenue
FROM order_item oi
JOIN products p
    ON p.productId = oi.productId
GROUP BY p.categoryId
ORDER BY revenue DESC
LIMIT 1;

#CTE tính doanh thu từng tháng
WITH monthly_revenue AS (
    SELECT
        YEAR(o.order_date) AS year,
        MONTH(o.order_date) AS month,
        SUM(o.total_amount) AS revenue
    FROM orders o
    GROUP BY YEAR(o.order_date), MONTH(o.order_date)
)
SELECT *
FROM monthly_revenue
ORDER BY year, month;

#CTE tính doanh thu từng khách hàng
WITH customer_revenue AS (
    SELECT
        c.customerId,
        c.fullName,
        SUM(o.total_amount) AS revenue
    FROM customer c
    JOIN orders o
        ON c.customerId = o.customer_id
    GROUP BY c.customerId, c.fullName
)
SELECT *
FROM customer_revenue
ORDER BY revenue DESC;

#Top khách hàng mỗi tháng
WITH monthly_customer_revenue AS (
    SELECT
        c.customerId,
        c.fullName,
        YEAR(o.order_date) AS year,
        MONTH(o.order_date) AS month,
        SUM(o.total_amount) AS revenue
    FROM customer c
    JOIN orders o
        ON c.customerId = o.customer_id
    GROUP BY c.customerId, c.fullName, YEAR(o.order_date), MONTH(o.order_date)
),
ranked AS (
    SELECT *,
           RANK() OVER (
               PARTITION BY year, month
               ORDER BY revenue DESC
           ) AS rnk
    FROM monthly_customer_revenue
)
SELECT *
FROM ranked
WHERE rnk = 1;