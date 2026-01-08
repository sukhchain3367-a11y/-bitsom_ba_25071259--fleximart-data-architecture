-- =========================================
-- Query 1: Monthly Sales Drill-Down Analysis
-- Business Scenario:
-- CEO wants Year → Quarter → Month sales view for 2024
-- =========================================

SELECT
    d.year,
    d.quarter,
    d.month_name,
    SUM(f.total_amount) AS total_sales,
    SUM(f.quantity_sold) AS total_quantity
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
WHERE d.year = 2024
GROUP BY d.year, d.quarter, d.month_name, d.month
ORDER BY d.year, d.month;


-- =========================================
-- Query 2: Top 10 Products by Revenue
-- Business Scenario:
-- Identify best performing products by revenue
-- =========================================

SELECT
    p.product_name,
    p.category,
    SUM(f.quantity_sold) AS units_sold,
    SUM(f.total_amount) AS revenue,
    ROUND(
        SUM(f.total_amount) * 100.0 /
        SUM(SUM(f.total_amount)) OVER (),
        2
    ) AS revenue_percentage
FROM fact_sales f
JOIN dim_product p ON f.product_key = p.product_key
GROUP BY p.product_name, p.category
ORDER BY revenue DESC
LIMIT 10;


-- =========================================
-- Query 3: Customer Segmentation Analysis
-- Business Scenario:
-- Segment customers into High / Medium / Low value
-- =========================================

SELECT
    customer_segment,
    COUNT(*) AS customer_count,
    SUM(total_spent) AS total_revenue,
    ROUND(AVG(total_spent),2) AS avg_revenue
FROM (
    SELECT
        c.customer_key,
        c.customer_segment,
        SUM(f.total_amount) AS total_spent
    FROM fact_sales f
    JOIN dim_customer c ON f.customer_key = c.customer_key
    GROUP BY c.customer_key, c.customer_segment
) t
GROUP BY customer_segment
ORDER BY total_revenue DESC;
