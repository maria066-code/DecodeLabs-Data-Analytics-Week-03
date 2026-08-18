-- DecodeLabs Data Analytics Project 3
-- SQL Data Analysis
-- Dataset: Dataset for Data Analytics (4).xlsx
-- Table name used below: orders

CREATE TABLE orders (
    OrderID VARCHAR(50),
    Date DATE,
    CustomerID VARCHAR(50),
    Product VARCHAR(100),
    Quantity INT,
    UnitPrice DECIMAL(12,2),
    ShippingAddress VARCHAR(255),
    PaymentMethod VARCHAR(50),
    OrderStatus VARCHAR(50),
    TrackingNumber VARCHAR(100),
    ItemsInCart INT,
    CouponCode VARCHAR(50),
    ReferralSource VARCHAR(50),
    TotalPrice DECIMAL(12,2)
);

-- Import the Excel dataset into the table above before running the analysis queries.
-- The queries below demonstrate the required SQL skills:
-- SELECT, WHERE, ORDER BY, GROUP BY, COUNT, SUM, AVG, and HAVING.


==============================================================================
-- Q1 Select Recent Orders
==============================================================================
SELECT OrderID, Date, Product, Quantity, UnitPrice, TotalPrice, OrderStatus
FROM orders
ORDER BY Date DESC;

==============================================================================
-- Q2 Where High Value Shipped
==============================================================================
SELECT OrderID, Date, CustomerID, Product, Quantity, TotalPrice
FROM orders
WHERE OrderStatus = 'Shipped'
  AND TotalPrice > 1000
ORDER BY TotalPrice DESC;

==============================================================================
-- Q3 Avg Price By Product
==============================================================================
SELECT Product,
       COUNT(*) AS OrderCount,
       AVG(UnitPrice) AS AverageUnitPrice
FROM orders
GROUP BY Product
ORDER BY AverageUnitPrice DESC;

==============================================================================
-- Q4 Order Count By Status
==============================================================================
SELECT OrderStatus,
       COUNT(*) AS OrderCount
FROM orders
GROUP BY OrderStatus
ORDER BY OrderCount DESC;

==============================================================================
-- Q5 Revenue By Product
==============================================================================
SELECT Product,
       SUM(TotalPrice) AS TotalRevenue,
       SUM(Quantity) AS TotalQuantity
FROM orders
GROUP BY Product
ORDER BY TotalRevenue DESC;

==============================================================================
-- Q6 Avg Order Value By Payment
==============================================================================
SELECT PaymentMethod,
       COUNT(*) AS OrderCount,
       AVG(TotalPrice) AS AverageOrderValue
FROM orders
GROUP BY PaymentMethod
ORDER BY AverageOrderValue DESC;

==============================================================================
-- Q7 Orders By Referral Source
==============================================================================
SELECT ReferralSource,
       COUNT(*) AS OrderCount,
       SUM(TotalPrice) AS TotalRevenue
FROM orders
GROUP BY ReferralSource
ORDER BY OrderCount DESC;

==============================================================================
-- Q8 Product Performance
==============================================================================
SELECT Product,
       COUNT(*) AS OrderCount,
       SUM(Quantity) AS UnitsSold,
       AVG(TotalPrice) AS AverageOrderValue,
       SUM(TotalPrice) AS TotalRevenue
FROM orders
GROUP BY Product
ORDER BY TotalRevenue DESC;

==============================================================================
-- Q9 Coupon Performance
==============================================================================
SELECT COALESCE(CouponCode, 'No Coupon') AS CouponCode,
       COUNT(*) AS OrderCount,
       AVG(TotalPrice) AS AverageOrderValue,
       SUM(TotalPrice) AS TotalRevenue
FROM orders
GROUP BY COALESCE(CouponCode, 'No Coupon')
ORDER BY TotalRevenue DESC;

==============================================================================
-- Q10 Revenue By Order Status
==============================================================================
SELECT OrderStatus,
       COUNT(*) AS OrderCount,
       SUM(TotalPrice) AS TotalRevenue,
       AVG(TotalPrice) AS AverageOrderValue
FROM orders
GROUP BY OrderStatus
ORDER BY TotalRevenue DESC;

==============================================================================
-- Q11 Top 10 Orders By Value
==============================================================================
SELECT OrderID, Date, CustomerID, Product, TotalPrice, OrderStatus
FROM orders
ORDER BY TotalPrice DESC
LIMIT 10;

==============================================================================
-- Q12 Repeat Customers
==============================================================================
SELECT CustomerID,
       COUNT(*) AS OrderCount,
       SUM(TotalPrice) AS CustomerRevenue,
       AVG(TotalPrice) AS AverageOrderValue
FROM orders
GROUP BY CustomerID
HAVING COUNT(*) > 1
ORDER BY CustomerRevenue DESC;
