-- ============================================
-- SALES DATA SQL QUERIES - MAINCRAFTS INTERNSHIP
-- Task 1: Data Analytics & Business Intelligence
-- ============================================

-- First create the table
CREATE TABLE IF NOT EXISTS sales (
    order_id VARCHAR(50),
    order_date DATE,
    customer_name VARCHAR(100),
    region VARCHAR(50),
    category VARCHAR(50),
    sales DECIMAL(10,2),
    quantity INT,
    profit DECIMAL(10,2),
    discount DECIMAL(5,2)
);

-- ============================================
-- QUERY 1: Total Sales by Region
-- ============================================
SELECT 
    Region,
    SUM(Sales) AS total_sales,
    COUNT(*) AS total_orders
FROM sales
GROUP BY Region
ORDER BY total_sales DESC;

-- ============================================
-- QUERY 2: Top 5 Profitable Categories
-- ============================================
SELECT 
    Category,
    SUM(Profit) AS total_profit,
    SUM(Sales) AS total_sales
FROM sales
GROUP BY Category
ORDER BY total_profit DESC
LIMIT 5;

-- ============================================
-- QUERY 3: Monthly Sales Trend
-- ============================================
SELECT 
    strftime('%Y-%m', order_date) AS month,
    SUM(Sales) AS total_sales,
    COUNT(*) AS total_orders
FROM sales
GROUP BY month
ORDER BY month;

-- ============================================
-- QUERY 4: Discount vs Profit Impact
-- ============================================
SELECT 
    Discount,
    COUNT(*) AS total_orders,
    ROUND(AVG(Profit), 2) AS avg_profit,
    ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY Discount
ORDER BY Discount;
