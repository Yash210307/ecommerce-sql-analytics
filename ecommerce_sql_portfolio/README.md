# E-commerce Sales & Customer Analytics (MySQL)

A beginner-friendly SQL portfolio project that models a small online store and answers practical business questions using MySQL.

## Project objectives
- Design a relational database with primary and foreign keys.
- Store customers, categories, products, orders, order items and payments.
- Analyze revenue, customer spending, product sales, payment methods and stock.

## Tech stack
- MySQL 8.0+
- MySQL Workbench
- SQL

## Database schema
`customers` 1-to-many `orders`  
`categories` 1-to-many `products`  
`orders` 1-to-many `order_items`  
`products` 1-to-many `order_items`  
`orders` 1-to-1 `payments`

## Repository files
- `01_schema.sql` — creates the database and tables, constraints and indexes.
- `02_sample_data.sql` — inserts sample customers, products and transactions.
- `03_analysis_queries.sql` — 15 business analysis queries.
- `04_run_all.sql` — combined script to create and populate the database.

## How to run in MySQL Workbench
1. Install MySQL Server 8.0+ and MySQL Workbench.
2. Open MySQL Workbench and connect to your local MySQL server.
3. Open `04_run_all.sql`.
4. Click the lightning bolt (Execute) to run the complete script.
5. Refresh the Schemas panel and expand `ecommerce_analytics`.
6. Open `03_analysis_queries.sql` and execute individual queries to explore the results.

You can also run the three numbered SQL files in order: schema, sample data, analysis queries.

## SQL concepts demonstrated
- CREATE DATABASE and CREATE TABLE
- Primary keys and foreign keys
- NOT NULL, UNIQUE, CHECK and ENUM constraints
- INSERT, SELECT, WHERE and ORDER BY
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate functions: COUNT, SUM and AVG
- CASE expressions
- Date formatting and monthly grouping
- Indexes

## Business questions answered
1. Which products sell the most?
2. What is the monthly paid revenue?
3. Which customers spend the most?
4. Which categories generate the most revenue?
5. Which products have low stock?
6. Which payment methods are most used?
7. What is the average paid order value?
8. Which customers have never ordered?

## Important assumptions
- The sample dataset is fictional and intended for learning.
- Revenue queries use payments marked `Paid` and exclude cancelled orders.
- The monthly revenue query groups by payment date.
- The sample data is small and is not intended to represent a real company's performance.

## Future improvements
- Add product reviews and delivery tracking.
- Create views for reusable reports.
- Add stored procedures and triggers.
- Connect the database to a Power BI dashboard or a React application.

## Author
Yash Vinchurkar

Built as a SQL learning and portfolio project.
