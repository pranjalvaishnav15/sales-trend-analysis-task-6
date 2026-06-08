-- CREATE DATABASE sales_trend_analysis;
USE sales_trend_analysis;
CREATE TABLE online_sales (
    order_id INT PRIMARY KEY,
    order_date DATE,
    amount DECIMAL(10,2),
    product_id INT
);
INSERT INTO online_sales VALUES
(1,'2024-01-05',1200,101),
(2,'2024-01-12',1500,102),
(3,'2024-02-08',2000,103),
(4,'2024-02-15',1800,101),
(5,'2024-03-03',2500,104),
(6,'2024-03-18',3000,105),
(7,'2024-04-10',2200,102),
(8,'2024-04-22',2700,103),
(9,'2024-05-05',3500,104),
(10,'2024-05-25',4000,105),
(11,'2024-06-08',2800,101),
(12,'2024-06-20',3200,102);
SELECT * FROM online_sales;
SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    SUM(amount) AS Revenue,
    COUNT(DISTINCT order_id) AS Order_Volume
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Year, Month;
SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    SUM(amount) AS Revenue
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Revenue DESC
LIMIT 3;
SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    ROUND(AVG(amount),2) AS Avg_Order_Value
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Year, Month;
SELECT
    product_id,
    SUM(amount) AS Total_Revenue
FROM online_sales
GROUP BY product_id
ORDER BY Total_Revenue DESC;
SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    SUM(amount) AS Revenue
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Revenue DESC
LIMIT 1;
SELECT
    COUNT(order_id) AS Total_Orders,
    SUM(amount) AS Total_Revenue,
    ROUND(AVG(amount),2) AS Average_Order_Value,
    MAX(amount) AS Highest_Order,
    MIN(amount) AS Lowest_Order
FROM online_sales;