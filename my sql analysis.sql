SELECT *
FROM data;
SELECT *
FROM data
LIMIT 10;

SELECT COUNT(*) AS Total_Orders
FROM  data;

SELECT *
FROM data
WHERE PaymentMethod IS NULL

OR CustomerID IS NULL
OR Product IS NULL
OR Quantity IS NULL
OR UnitPrice IS NULL

OR TotalPrice IS NULL;


SELECT OrderID,
COUNT(*) AS Duplicate_Count
FROM data
GROUP BY OrderID
HAVING COUNT(*) > 1;

SELECT COUNT(DISTINCT Product) AS Total_Products
FROM data;

SELECT SUM(TotalPrice) AS Total_Revenue
FROM files.data;


SELECT SUM(Quantity) AS Total_Items_Sold
FROM data;



SELECT MIN(UnitPrice) AS Minimum_Price
FROM data;



SELECT AVG(UnitPrice) AS Average_Unit_Price
FROM data;


SELECT Product,
SUM(Quantity) AS Total_Sold
FROM data
GROUP BY Product
ORDER BY Total_Sold DESC;



SELECT
YEAR(Date) AS Year,
MONTH(Date) AS Month,
SUM(TotalPrice) AS Revenue
FROM data
GROUP BY YEAR(Date), MONTH(Date)
ORDER BY Year, Month;