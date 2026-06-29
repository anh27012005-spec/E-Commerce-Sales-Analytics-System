USE ecommercesalesanalytics;

#Doanh thu theo ngày
SELECT 
    DATE(o.order_date) AS order_day,
    SUM(o.total_amount) AS revenue
FROM orders o
GROUP BY DATE(o.order_date)
ORDER BY order_day;

#Doanh thu theo thang
SELECT 
    MONTH(o.order_date) AS order_month,
    SUM(o.total_amount) AS revenue
FROM orders o
GROUP BY MONTH(o.order_date)
ORDER BY order_month;

#doanh thu theo nam 
SELECT 
    YEAR(o.order_date) AS order_year,
    SUM(o.total_amount) AS revenue
FROM orders o
GROUP BY YEAR(o.order_date)
ORDER BY order_year;

#TOP 10 SAN PHẨM BÁN CHẠY NHẤT
SELECT
    p.productId,
    p.productName,
    SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_item oi
    ON p.productId = oi.productId
GROUP BY p.productId, p.productName
ORDER BY total_sold DESC
LIMIT 10;



#Top 10 khách hàng chi tiêu nhiều nhất.
SELECT 
	O.customer_id,
    C.customerId,
    SUM(total_amount)
FROM customer C
JOIN orders O
ON O.customer_id = C.customerId
GROUP BY O.customer_id , C.customerId
ORDER BY SUM(total_amount) DESC 
LIMIT 10;

#Giá trị đơn hàng trung bình
SELECT
    c.customerId,
    c.fullName,
    AVG(o.total_amount) AS average_order_value
FROM customer c
JOIN orders o
    ON c.customerId = o.customer_id
GROUP BY c.customerId, c.fullName;

