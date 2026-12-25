USE ecommerce_analytics;

-- 1. View all customers
SELECT * FROM customers;

-- 2. Products with their category names
SELECT p.product_name, c.category_name, p.price, p.stock_quantity
FROM products p
JOIN categories c ON p.category_id = c.category_id
ORDER BY c.category_name, p.product_name;

-- 3. Total number of orders by status
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- 4. Total sales from successfully paid, non-cancelled orders
SELECT SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN payments pay ON pay.order_id = o.order_id
WHERE pay.payment_status = 'Paid'
  AND o.order_status <> 'Cancelled';

-- 5. Monthly revenue (paid orders only)
SELECT DATE_FORMAT(pay.payment_date, '%Y-%m') AS sales_month,
       SUM(pay.amount) AS monthly_revenue
FROM payments pay
JOIN orders o ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Paid'
  AND o.order_status <> 'Cancelled'
GROUP BY DATE_FORMAT(pay.payment_date, '%Y-%m')
ORDER BY sales_month;

-- 6. Top five best-selling products by units sold
SELECT p.product_name, SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_status <> 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC
LIMIT 5;

-- 7. Customer lifetime spend from paid orders
SELECT c.customer_id, c.full_name,
       SUM(pay.amount) AS total_spent
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN payments pay ON pay.order_id = o.order_id
WHERE pay.payment_status = 'Paid'
  AND o.order_status <> 'Cancelled'
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC;

-- 8. Customers who have placed more than one order
SELECT c.full_name, COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
HAVING COUNT(o.order_id) > 1
ORDER BY order_count DESC;

-- 9. Revenue by product category (paid orders only)
SELECT c.category_name,
       SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM categories c
JOIN products p ON p.category_id = c.category_id
JOIN order_items oi ON oi.product_id = p.product_id
JOIN orders o ON o.order_id = oi.order_id
JOIN payments pay ON pay.order_id = o.order_id
WHERE pay.payment_status = 'Paid'
  AND o.order_status <> 'Cancelled'
GROUP BY c.category_id, c.category_name
ORDER BY category_revenue DESC;

-- 10. Products running low on stock (less than 20)
SELECT product_name, stock_quantity
FROM products
WHERE stock_quantity < 20
ORDER BY stock_quantity;

-- 11. Payment method usage
SELECT payment_method, COUNT(*) AS payment_count,
       SUM(CASE WHEN payment_status = 'Paid' THEN amount ELSE 0 END) AS paid_amount
FROM payments
GROUP BY payment_method
ORDER BY payment_count DESC;

-- 12. Orders with customer and payment details
SELECT o.order_id, c.full_name, o.order_date, o.order_status,
       pay.payment_method, pay.payment_status, pay.amount
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN payments pay ON pay.order_id = o.order_id
ORDER BY o.order_date DESC;

-- 13. Average order value for paid orders
SELECT ROUND(AVG(pay.amount), 2) AS average_paid_order_value
FROM payments pay
JOIN orders o ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Paid'
  AND o.order_status <> 'Cancelled';

-- 14. Customers who have not placed any orders
SELECT c.customer_id, c.full_name
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- 15. Revenue by city
SELECT c.city, SUM(pay.amount) AS city_revenue
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN payments pay ON pay.order_id = o.order_id
WHERE pay.payment_status = 'Paid'
  AND o.order_status <> 'Cancelled'
GROUP BY c.city
ORDER BY city_revenue DESC;
