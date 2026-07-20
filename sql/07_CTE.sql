
/*==========================================================
 Project : E-Commerce Business Analysis
 File    : 07_CTE.sql
 Author  : Rakesh Reddy R
 Purpose : Analyze data using Common Table Expressions (CTE)
==========================================================*/

USE Ecommerce_Business_Analysis;
GO

-- Basic CTE

-- Customer Orders using CTE

WITH CustomerOrders AS
(
    SELECT
        customer_id,
        order_id
    FROM orders
)

SELECT *
FROM CustomerOrders;
GO

-- Orders Above Average Payment

-- Orders above average payment

WITH AveragePayment AS
(
    SELECT AVG(payment_value) AS AvgPayment
    FROM order_payments
)

SELECT *
FROM order_payments
WHERE payment_value >
(
    SELECT AvgPayment
    FROM AveragePayment
);
GO


-- Customer Total Spending

WITH CustomerSales AS
(
    SELECT
        o.customer_id,
        SUM(op.payment_value) AS TotalSpent
    FROM orders o
    INNER JOIN order_payments op
        ON o.order_id = op.order_id
    GROUP BY o.customer_id
)

SELECT *
FROM CustomerSales
ORDER BY TotalSpent DESC;
GO

-- Top 10 Customers by Spending

WITH CustomerSales AS
(
    SELECT
        o.customer_id,
        SUM(op.payment_value) AS TotalSpent
    FROM orders o
    INNER JOIN order_payments op
        ON o.order_id = op.order_id
    GROUP BY o.customer_id
)

SELECT TOP 10 *
FROM CustomerSales
ORDER BY TotalSpent DESC;
GO


-- Product Sales

WITH ProductSales AS
(
    SELECT
        product_id,
        COUNT(*) AS TotalSold
    FROM order_items
    GROUP BY product_id
)

SELECT TOP 10 *
FROM ProductSales
ORDER BY TotalSold DESC;
GO


-- Seller Revenue

WITH SellerRevenue AS
(
    SELECT
        seller_id,
        SUM(price) AS TotalRevenue
    FROM order_items
    GROUP BY seller_id
)

SELECT TOP 10 *
FROM SellerRevenue
ORDER BY TotalRevenue DESC;
GO


--- Customer + City + Spending

-- Customer Spending with City

WITH CustomerSales AS
(
    SELECT
        o.customer_id,
        SUM(op.payment_value) AS TotalSpent
    FROM orders o
    INNER JOIN order_payments op
        ON o.order_id = op.order_id
    GROUP BY o.customer_id
)

SELECT
    c.customer_city,
    cs.TotalSpent
FROM CustomerSales cs
INNER JOIN customers c
ON cs.customer_id = c.customer_id
ORDER BY cs.TotalSpent DESC;
GO