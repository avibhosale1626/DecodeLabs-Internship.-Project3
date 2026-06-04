CREATE DATABASE decodelabs;

select * from cleaned_data;

SELECT * 
FROM cleaned_data
LIMIT 10;


SELECT *
FROM cleaned_data
WHERE Quantity > 4;

SELECT *
FROM cleaned_data
ORDER BY Quantity DESC;

SELECT SUM(TotalPrice) AS Total_Revenue
FROM cleaned_data;

SELECT AVG(TotalPrice) AS Average_Revenue
FROM cleaned_data;


SELECT CustomerID,
       SUM(TotalPrice) AS Total_Spent
FROM cleaned_data
GROUP BY CustomerID
ORDER BY Total_Spent DESC
LIMIT 10;

SELECT Product,
       SUM(TotalPrice) AS Revenue
FROM cleaned_data
GROUP BY Product
ORDER BY Revenue DESC;

SELECT PaymentMethod,
       COUNT(*) AS Total_Orders
FROM cleaned_data
GROUP BY PaymentMethod
ORDER BY Total_Orders DESC;

SELECT OrderStatus,
       COUNT(*) AS Total_Orders
FROM cleaned_data
GROUP BY OrderStatus
ORDER BY Total_Orders DESC;

SELECT *
FROM cleaned_data
WHERE TotalPrice > 2000
ORDER BY TotalPrice DESC;

SELECT Product,
       COUNT(*) AS Orders_Count,
       SUM(TotalPrice) AS Revenue,
       AVG(TotalPrice) AS Avg_Order_Value
FROM cleaned_data
WHERE Quantity > 2
GROUP BY Product
HAVING Revenue > 10000
ORDER BY Revenue DESC;