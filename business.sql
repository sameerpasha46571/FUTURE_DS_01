-- =========================================
-- 1. Create Table
-- =========================================
CREATE TABLE sales_data (
    order_id VARCHAR(50),
    order_date DATE,
    product_name VARCHAR(255),
    category VARCHAR(100),
    region VARCHAR(100),
    sales DECIMAL(10,2),
    profit DECIMAL(10,2)
);

-- =========================================
-- 2. Total Revenue
-- =========================================
SELECT 
    SUM(sales) AS total_revenue
FROM sales_data;

-- =========================================
-- 3. Total Orders
-- =========================================
SELECT 
    COUNT(order_id) AS total_orders
FROM sales_data;

-- =========================================
-- 4. Average Order Value
-- =========================================
SELECT 
    SUM(sales) / COUNT(order_id) AS avg_order_value
FROM sales_data;

-- =========================================
-- 5. Monthly Sales Trend
-- =========================================
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(sales) AS monthly_revenue
FROM sales_data
GROUP BY month
ORDER BY month;

-- =========================================
-- 6. Top 10 Products by Revenue
-- =========================================
SELECT 
    product_name,
    SUM(sales) AS total_revenue
FROM sales_data
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 10;

-- =========================================
-- 7. Category-wise Performance
-- =========================================
SELECT 
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales_data
GROUP BY category
ORDER BY total_sales DESC;

-- =========================================
-- 8. Region-wise Performance
-- =========================================
SELECT 
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales_data
GROUP BY region
ORDER BY total_sales DESC;

-- =========================================
-- 9. Most Profitable Products
-- =========================================
SELECT 
    product_name,
    SUM(profit) AS total_profit
FROM sales_data
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- =========================================
-- 10. Low Performing Products
-- =========================================
SELECT 
    product_name,
    SUM(sales) AS total_sales
FROM sales_data
GROUP BY product_name
ORDER BY total_sales ASC
LIMIT 10;

-- =========================================
-- 11. Yearly Sales Growth
-- =========================================
SELECT 
    YEAR(order_date) AS year,
    SUM(sales) AS yearly_revenue
FROM sales_data
GROUP BY year
ORDER BY year;

-- =========================================
-- 12. Best Region (Highest Revenue)
-- =========================================
SELECT 
    region,
    SUM(sales) AS total_revenue
FROM sales_data
GROUP BY region
ORDER BY total_revenue DESC
LIMIT 1;
