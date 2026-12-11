-- Superstore SQL analysis
-- Table: sales (SQLite, created from the cleaned Superstore data)

-- Q1: Sales, profit and margin by category
SELECT Category,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit,
       ROUND(SUM(Profit) * 100.0 / SUM(Sales), 1) AS margin_pct
FROM sales
GROUP BY Category
ORDER BY margin_pct DESC;

-- Q2: Profit by sub-category (finds the loss-makers)
SELECT Category, Sub_Category,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY Category, Sub_Category
ORDER BY total_profit ASC;

-- Q3: Does discount hurt profit?
SELECT CASE WHEN Discount = 0 THEN '0%'
            WHEN Discount <= 0.2 THEN '1-20%'
            WHEN Discount <= 0.4 THEN '21-40%'
            ELSE 'Above 40%' END AS discount_band,
       COUNT(*) AS orders,
       ROUND(SUM(Profit), 2) AS total_profit,
       ROUND(AVG(Profit), 2) AS avg_profit_per_order
FROM sales
GROUP BY discount_band
ORDER BY MIN(Discount);

-- Q4: Sales and profit by region
SELECT Region,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY Region
ORDER BY total_profit DESC;

-- Q5: Top 10 products by profit (use ASC for the bottom 10)
SELECT Product_Name, ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY Product_Name
ORDER BY total_profit DESC
LIMIT 10;

-- Q6: Yearly sales and profit trend
SELECT strftime('%Y', Order_Date) AS year,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY year
ORDER BY year;

-- Q7: Top 10 customers by sales
SELECT Customer_Name, ROUND(SUM(Sales), 2) AS total_sales
FROM sales
GROUP BY Customer_Name
ORDER BY total_sales DESC
LIMIT 10;

-- Q8: Sub-categories with above-average profit (subquery)
SELECT Sub_Category, ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY Sub_Category
HAVING SUM(Profit) > (SELECT SUM(Profit) / COUNT(DISTINCT Sub_Category) FROM sales)
ORDER BY total_profit DESC;

-- Q9: Average discount and profit by sub-category
SELECT Category, Sub_Category,
       ROUND(AVG(Discount) * 100, 1) AS avg_discount_pct,
       ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY Category, Sub_Category
ORDER BY avg_discount_pct DESC;

-- Q10: Orders with discount above 20% by category
SELECT Category,
       COUNT(*) AS orders_over_20pct_discount,
       ROUND(SUM(Profit), 2) AS profit
FROM sales
WHERE Discount > 0.2
GROUP BY Category
ORDER BY profit;

-- Q11: Share of heavy-discount orders by category
SELECT Category,
       COUNT(*) AS total_orders,
       SUM(CASE WHEN Discount > 0.2 THEN 1 ELSE 0 END) AS heavy_discount_orders,
       ROUND(SUM(CASE WHEN Discount > 0.2 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS heavy_discount_pct
FROM sales
GROUP BY Category;
