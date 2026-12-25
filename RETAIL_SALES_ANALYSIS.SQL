-- ==========================================
-- RETAIL SALES ANALYSIS - SQL PROJECT
-- Author: Santhosh P
-- ==========================================

USE retail_project;

-- 1. Overall KPIs: Total Orders, Total Sales, and Total Profit
SELECT 
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders;

-- 2. Category & Region-wise Performance (JOINS & GROUP BY)
SELECT 
    p.Category,
    o.Region,
    ROUND(SUM(o.Sales), 2) AS Total_Sales,
    ROUND(SUM(o.Profit), 2) AS Total_Profit
FROM orders o
JOIN products p ON o.Product_ID = p.Product_ID
GROUP BY p.Category, o.Region
ORDER BY Total_Sales DESC;

-- 3. Impact of Discounts on Profit (CASE Statement)
SELECT 
    p.Category,
    CASE 
        WHEN o.Discount = 0 THEN 'No Discount'
        WHEN o.Discount <= 0.20 THEN 'Low Discount (1-20%)'
        ELSE 'High Discount (>20%)'
    END AS Discount_Tier,
    COUNT(o.Order_ID) AS Order_Count,
    ROUND(SUM(o.Sales), 2) AS Total_Sales,
    ROUND(SUM(o.Profit), 2) AS Total_Profit
FROM orders o
JOIN products p ON o.Product_ID = p.Product_ID
GROUP BY p.Category, Discount_Tier
ORDER BY p.Category, Total_Profit DESC;

-- 4. Top 3 Best-Selling Products in Each Category (CTE & RANK)
WITH Category_Product_Sales AS (
    SELECT 
        p.Category,
        p.Product_Name,
        ROUND(SUM(o.Sales), 2) AS Total_Sales,
        RANK() OVER(PARTITION BY p.Category ORDER BY SUM(o.Sales) DESC) AS Sales_Rank
    FROM orders o
    JOIN products p ON o.Product_ID = p.Product_ID
    GROUP BY p.Category, p.Product_Name
)
SELECT Category, Product_Name, Total_Sales, Sales_Rank
FROM Category_Product_Sales
WHERE Sales_Rank <= 3;
