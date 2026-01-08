-- ============================================
-- FlexiMart Business Queries
-- ============================================

USE fleximart;

-- ------------------------------------------------
-- Query 1: Customer Purchase History
-- Business Question:
-- Generate a report showing each customer's name,
-- email, total number of orders, and total amount spent.
-- Include only customers who placed at least 2 orders
-- AND spent more than ₹5000.
-- ------------------------------------------------

SELECT
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.email
HAVING COUNT(DISTINCT o.order_id) >= 2
   AND SUM(o.total_amount) > 5000
ORDER BY total_spent DESC;


-- ------------------------------------------------
-- Query 2: Product Sales Analysis
-- Business Question:
-- For each product category, show category name,
-- number of different products sold, total quantity sold,
-- and total revenue generated.
-- Include only categories with revenue > ₹10000.
-- ------------------------------------------------

SELECT
    p.category,
    COUNT(DISTINCT p.product_id) AS num_products,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.subtotal) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.category
HAVING SUM(oi.subtotal) > 10000
ORDER BY total_revenue DESC;


-- ------------------------------------------------
-- Query 3: Monthly Sales Trend (2024)
-- Business Question:
-- Show monthly sales trends for 2024 including:
-- total orders, monthly revenue, and cumulative revenue.
-- ------------------------------------------------

SELECT
    MONTHNAME(order_date) AS month_name,
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS monthly_revenue,
    SUM(SUM(total_amount)) OVER (
        ORDER BY MONTH(order_date)
    ) AS cumulative_revenue
FROM orders
WHERE YEAR(order_date) = 2024
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date);
