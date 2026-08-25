USE your_database_name;

SELECT SUM(TotalPrice) AS TotalSales
FROM sales;

SELECT AVG(TotalPrice) AS AverageOrderValue
FROM sales;

SELECT Product, COUNT(*) AS NumberOfOrders
FROM sales
GROUP BY Product
ORDER BY NumberOfOrders DESC;

SELECT CustomerID, COUNT(*) AS NumberOfOrders
FROM sales
GROUP BY CustomerID
ORDER BY NumberOfOrders DESC
LIMIT 5;

SELECT ShippingAddress, COUNT(*) AS NumberOfOrders
FROM sales
GROUP BY ShippingAddress
ORDER BY NumberOfOrders DESC
LIMIT 5;

SELECT PaymentMethod, COUNT(*) AS NumberOfOrders
FROM sales
GROUP BY PaymentMethod
ORDER BY NumberOfOrders DESC;

SELECT OrderStatus, COUNT(*) AS NumberOfOrders
FROM sales
GROUP BY OrderStatus
ORDER BY NumberOfOrders DESC;

SELECT ReferralSource, COUNT(*) AS NumberOfOrders
FROM sales
GROUP BY ReferralSource
ORDER BY NumberOfOrders DESC;