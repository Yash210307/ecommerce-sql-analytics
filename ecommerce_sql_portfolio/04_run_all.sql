-- COMPLETE SETUP SCRIPT: E-commerce Sales & Customer Analytics


-- E-commerce Sales & Customer Analytics
-- MySQL 8.0+
CREATE DATABASE IF NOT EXISTS ecommerce_analytics;
USE ecommerce_analytics;

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    city VARCHAR(80) NOT NULL,
    signup_date DATE NOT NULL
);

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(120) NOT NULL,
    category_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id) REFERENCES categories(category_id),
    CONSTRAINT chk_product_price CHECK (price >= 0),
    CONSTRAINT chk_product_stock CHECK (stock_quantity >= 0)
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status ENUM('Pending','Processing','Shipped','Delivered','Cancelled') NOT NULL DEFAULT 'Pending',
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_items_product
        FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_item_price CHECK (unit_price >= 0)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    payment_date DATE,
    payment_method ENUM('UPI','Card','Net Banking','Cash on Delivery') NOT NULL,
    payment_status ENUM('Paid','Pending','Failed','Refunded') NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT chk_payment_amount CHECK (amount >= 0)
);

CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);


-- SAMPLE DATA


USE ecommerce_analytics;

INSERT INTO customers (full_name, email, city, signup_date) VALUES
('Aarav Sharma','aarav.sharma@example.com','Nagpur','2025-01-10'),
('Ananya Patel','ananya.patel@example.com','Mumbai','2025-01-15'),
('Rohan Verma','rohan.verma@example.com','Pune','2025-02-02'),
('Priya Deshmukh','priya.d@example.com','Nagpur','2025-02-18'),
('Kabir Khan','kabir.khan@example.com','Hyderabad','2025-03-05'),
('Meera Joshi','meera.joshi@example.com','Pune','2025-03-20'),
('Ishaan Gupta','ishaan.gupta@example.com','Delhi','2025-04-01'),
('Sara Thomas','sara.thomas@example.com','Mumbai','2025-04-12'),
('Dev Kulkarni','dev.k@example.com','Nagpur','2025-05-08'),
('Nisha Rao','nisha.rao@example.com','Bengaluru','2025-05-22');

INSERT INTO categories (category_name) VALUES
('Electronics'),('Fashion'),('Home & Kitchen'),('Books');

INSERT INTO products (product_name, category_id, price, stock_quantity) VALUES
('Wireless Mouse',1,799.00,45),
('Bluetooth Headphones',1,1999.00,25),
('USB-C Charger',1,999.00,60),
('Cotton T-Shirt',2,599.00,80),
('Running Shoes',2,2499.00,20),
('Desk Lamp',3,1299.00,18),
('Water Bottle',3,399.00,100),
('SQL for Beginners',4,499.00,35),
('Clean Code',4,699.00,22),
('Mechanical Keyboard',1,2999.00,12);

INSERT INTO orders (customer_id, order_date, order_status) VALUES
(1,'2025-06-01','Delivered'),
(2,'2025-06-03','Delivered'),
(3,'2025-06-05','Shipped'),
(1,'2025-06-12','Delivered'),
(4,'2025-06-15','Delivered'),
(5,'2025-07-02','Processing'),
(6,'2025-07-05','Delivered'),
(7,'2025-07-09','Cancelled'),
(8,'2025-07-12','Delivered'),
(2,'2025-07-18','Delivered'),
(9,'2025-08-01','Pending'),
(10,'2025-08-04','Delivered'),
(3,'2025-08-10','Delivered'),
(4,'2025-08-15','Shipped'),
(5,'2025-08-20','Delivered');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,1,1,799.00),(1,8,1,499.00),
(2,2,1,1999.00),(2,7,2,399.00),
(3,5,1,2499.00),(3,4,2,599.00),
(4,3,1,999.00),(4,9,1,699.00),
(5,6,1,1299.00),(5,7,2,399.00),
(6,10,1,2999.00),(6,1,1,799.00),
(7,4,2,599.00),(7,8,1,499.00),
(8,2,1,1999.00),
(9,5,1,2499.00),(9,7,1,399.00),
(10,3,2,999.00),
(11,1,1,799.00),
(12,6,1,1299.00),(12,9,1,699.00),
(13,10,1,2999.00),(13,2,1,1999.00),
(14,4,3,599.00),
(15,5,1,2499.00),(15,8,2,499.00);

INSERT INTO payments (order_id, payment_date, payment_method, payment_status, amount) VALUES
(1,'2025-06-01','UPI','Paid',1298.00),
(2,'2025-06-03','Card','Paid',2797.00),
(3,'2025-06-05','UPI','Pending',3697.00),
(4,'2025-06-12','Card','Paid',1698.00),
(5,'2025-06-15','UPI','Paid',2097.00),
(6,'2025-07-02','Net Banking','Pending',3798.00),
(7,'2025-07-05','UPI','Paid',1697.00),
(8,NULL,'Card','Failed',1999.00),
(9,'2025-07-12','Cash on Delivery','Paid',2898.00),
(10,'2025-07-18','UPI','Paid',1998.00),
(11,NULL,'UPI','Pending',799.00),
(12,'2025-08-04','Card','Paid',1998.00),
(13,'2025-08-10','Net Banking','Paid',4998.00),
(14,'2025-08-15','UPI','Pending',1797.00),
(15,'2025-08-20','Card','Paid',3497.00);
