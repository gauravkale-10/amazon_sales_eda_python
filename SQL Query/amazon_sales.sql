USE data_analyasis_project;

SELECT * FROM amazon_sales_report;

--  KPIs
-- Total Revenue
SELECT ROUND(SUM(amount),2) AS Total_Revenue
FROM amazon_sales_report;


-- Total Orders
SELECT COUNT(DISTINCT order_id) AS Total_Orders
FROM amazon_sales_report;


--Total Quantity Sold
SELECT SUM(qty) AS Total_Qty_Sold
FROM amazon_sales_report;


--Average Unit Price
SELECT ROUND(
SUM(amount) / NULLIF(SUM(qty),0),2) AS Avg_Unit_Price
FROM amazon_sales_report;


--Average Order Value
SELECT ROUND(AVG(amount),2) AS Avg_Order_Value
FROM amazon_sales_report;


-- Revenue Per Order
SELECT
ROUND(
SUM(amount)/
COUNT(DISTINCT order_id),2) AS Revenue_Per_Order
FROM amazon_sales_report;

--------------------------------------------------------------------------------------

-- 1. Top 10 States by Revenue
SELECT TOP 10
ship_state,
ROUND(SUM(amount),2) AS Revenue
FROM amazon_sales_report
GROUP BY ship_state
ORDER BY Revenue DESC;

-- 2. Top 10 Cities by Revenue
SELECT TOP 10
ship_city,
SUM(amount) AS Revenue
FROM amazon_sales_report
GROUP BY ship_city
ORDER BY Revenue DESC;

-- 3. Revenue by Category
SELECT
category,
SUM(amount) AS Revenue
FROM amazon_sales_report
GROUP BY category
ORDER BY Revenue DESC;

-- 4. Quantity Sold by Category
SELECT
category,
SUM(qty) AS Total_Qty
FROM amazon_sales_report
GROUP BY category
ORDER BY Total_Qty DESC;

-- 5. Monthly Revenue Trend
SELECT
month_name,
ROUND(SUM(amount),2) AS Revenue
FROM amazon_sales_report
GROUP BY month_name
ORDER BY Revenue DESC;

-- 6. Daily Revenue Trend
SELECT
day_name,
SUM(amount) AS Revenue
FROM amazon_sales_report
GROUP BY day_name
ORDER BY Revenue DESC;

-- 7. Orders by Fulfilment Type
SELECT
fulfilment,
COUNT(*) AS Orders
FROM amazon_sales_report
GROUP BY fulfilment;

-- 8. Revenue by Fulfilment Type
SELECT
fulfilment,
SUM(amount) AS Revenue
FROM amazon_sales_report
GROUP BY fulfilment;

-- 9. Sales Channel Performance
SELECT
sales_channel,
SUM(amount) AS Revenue
FROM amazon_sales_report
GROUP BY sales_channel;

-- 10. B2B vs B2C Revenue
SELECT
b2b,
SUM(amount) AS Revenue
FROM amazon_sales_report
GROUP BY b2b;

-- 11. Most Sold Product Size
SELECT
size,
SUM(qty) AS Qty_Sold
FROM amazon_sales_report
GROUP BY size
ORDER BY Qty_Sold DESC;

-- 12. Return Rate by Category
SELECT
category,
COUNT(CASE WHEN status='Returned' THEN 1 END) AS Returns
FROM amazon_sales_report
GROUP BY category
ORDER BY Returns DESC;

-- 13. Revenue by Year
SELECT
year,
SUM(amount) AS Revenue
FROM amazon_sales_report
GROUP BY year;

-- 14. Top 5 Categories by Revenue
SELECT TOP 5
category,
SUM(amount) AS Revenue
FROM amazon_sales_report
GROUP BY category
ORDER BY Revenue DESC;

-- 15. State-wise Order Count
SELECT
ship_state,
COUNT(order_id) AS Orders
FROM amazon_sales_report
GROUP BY ship_state
ORDER BY Orders DESC;

-- 16. Rank States by Revenue
SELECT
ship_state,
SUM(amount) AS Revenue,
RANK() OVER(
ORDER BY SUM(amount) DESC
) AS State_Rank
FROM amazon_sales_report
GROUP BY ship_state;

--17. Dense Rank Categories
SELECT
category,
SUM(amount) AS Revenue,
DENSE_RANK() OVER(
ORDER BY SUM(amount) DESC
) AS Category_Rank
FROM amazon_sales_report
GROUP BY category;

--18. Running Revenue
SELECT
date,
SUM(amount) AS Daily_Revenue,
SUM(SUM(amount))
OVER(
ORDER BY date
) AS Running_Revenue
FROM amazon_sales_report
GROUP BY date;

--19. Revenue Contribution %
SELECT
category,
SUM(amount) AS Revenue,

ROUND(
100.0 * SUM(amount)
/
SUM(SUM(amount))
OVER(),
2
) AS Revenue_Percentage
FROM amazon_sales_report
GROUP BY category;

--20. Top Category in Each State
WITH CTE AS
(
SELECT
ship_state,
category,
SUM(amount) AS Revenue,
ROW_NUMBER() OVER(
PARTITION BY ship_state
ORDER BY SUM(amount) DESC
) AS rn
FROM amazon_sales_report
GROUP BY ship_state, category
)
SELECT *
FROM CTE
WHERE rn = 1;
---------------------------------------------------------------------------------------