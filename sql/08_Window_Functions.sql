/*==========================================================
 Project : E-Commerce Business Analysis
 File    : 08_Window_Functions.sql
 Author  : Rakesh Reddy R
 Purpose : Analyze data using SQL Window Functions
==========================================================*/

USE Ecommerce_Business_Analysis;
GO

-- ROW_NUMBER()

-- Assign Row Numbers

SELECT
    order_id,
    customer_id,
    ROW_NUMBER() OVER(ORDER BY order_purchase_timestamp) AS Row_Number
FROM orders;
GO


-- RANK()

-- Product Price Ranking

SELECT
    product_id,
    price,
    RANK() OVER(ORDER BY price DESC) AS Price_Rank
FROM order_items;
GO

-- DENSE_RANK()

-- Dense Ranking

SELECT
    product_id,
    price,
    DENSE_RANK() OVER(ORDER BY price DESC) AS Dense_Rank
FROM order_items;
GO

-- PARTITION BY

-- Rank Sellers by State

SELECT
    seller_state,
    seller_city,
    ROW_NUMBER() OVER
    (
        PARTITION BY seller_state
        ORDER BY seller_city
    ) AS State_Rank
FROM sellers;
GO

--- Running Total

-- Running Total of Payments

SELECT
    order_id,
    payment_value,
    SUM(payment_value)
    OVER(ORDER BY order_id) AS Running_Total
FROM order_payments;
GO


--- Average Using Window Function

-- Average Payment

SELECT
    order_id,
    payment_value,
    AVG(payment_value)
    OVER() AS Overall_Average
FROM order_payments;
GO


-- Maximum Payment

SELECT
    order_id,
    payment_value,
    MAX(payment_value)
    OVER() AS Maximum_Payment
FROM order_payments;
GO

-- Minimum Payment

SELECT
    order_id,
    payment_value,
    MIN(payment_value)
    OVER() AS Minimum_Payment
FROM order_payments;
GO

-- Customer Spending Rank

-- Rank Customers by Total Spending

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
    customer_id,
    TotalSpent,
    RANK() OVER(ORDER BY TotalSpent DESC) AS Spending_Rank
FROM CustomerSales;
GO