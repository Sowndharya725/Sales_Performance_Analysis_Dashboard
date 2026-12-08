-- Sales Performance Analysis (SQLite-compatible)
SELECT Region, ROUND(SUM(Sales),2) AS TotalSales, ROUND(SUM(Profit),2) AS TotalProfit
FROM sales_data GROUP BY Region ORDER BY TotalSales DESC;

SELECT Category, ROUND(SUM(Sales),2) AS TotalSales
FROM sales_data GROUP BY Category ORDER BY TotalSales DESC;

SELECT strftime('%Y-%m', OrderDate) AS SalesMonth, ROUND(SUM(Sales),2) AS MonthlySales
FROM sales_data GROUP BY SalesMonth ORDER BY SalesMonth;

SELECT Product, SUM(Quantity) AS UnitsSold, ROUND(SUM(Sales),2) AS Revenue
FROM sales_data GROUP BY Product ORDER BY Revenue DESC LIMIT 5;
