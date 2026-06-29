USE ecommercesalesanalytics;


#Lịch sử mua hàng của khách hàng
SELECT 
    c.customerId,
    c.fullName,
    o.orderId,
    o.order_date,
    o.total_amount,
    o.status
FROM customer c
JOIN orders o 
    ON c.customerId = o.customer_id
ORDER BY c.customerId, o.order_date DESC;


#Danh sách tất cả sản phẩm cùng danh mục
SELECT
	P.productName,
    P.category_id,
    C.categoryId,
    C.categoryName
	
FROM products P 
JOIN category C
ON C.categoryId = P.category_id
order by C.categoryId , P.category_id desc


#Khách hàng chưa từng đặt đơn hàng
SELECT c.customerId, c.fullName
FROM customer c
LEFT JOIN orders o 
    ON c.customerId = o.customer_id
WHERE o.orderId IS NULL;

#Tổng số sản phẩm trong mỗi đơn hàng.
SELECT 
	O.orderId,
    OI.orderId,
    SUM(OI.quantity)
    
FROM orders O
JOIN order_item OI
ON OI.orderId = O.orderId
GROUP BY O.orderId;


