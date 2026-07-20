/*==========================================================
 Project : E-Commerce Business Analysis
 File    : 06_Subqueries.sql
 Author  : Rakesh Reddy R
 Purpose : Solve Business Problems using Subqueries
==========================================================*/

USE Ecommerce_Business_Analysis;
GO

-- Products More Expensive than Average

-- Which products are priced above the average price?

SELECT *
FROM order_items
WHERE price >
(
    SELECT AVG(price)
    FROM order_items
);
GO

-- Customers from the State with Most Customers

SELECT *
FROM customers
WHERE customer_state =
(
    SELECT TOP 1 customer_state
    FROM customers
    GROUP BY customer_state
    ORDER BY COUNT(*) DESC
);
GO

--- Orders Above Average Payment

SELECT *
FROM order_payments
WHERE payment_value >
(
    SELECT AVG(payment_value)
    FROM order_payments
);
GO

-- Products Heavier than Average

SELECT *
FROM products
WHERE product_weight_g >
(
    SELECT AVG(product_weight_g)
    FROM products
);
GO

-- Highest Payment

SELECT *
FROM order_payments
WHERE payment_value =
(
    SELECT MAX(payment_value)
    FROM order_payments
);
GO

-- Lowest Product Price

SELECT *
FROM order_items
WHERE price =
(
    SELECT MIN(price)
    FROM order_items
);
GO

-- Sellers Having More Than Average Products Sold

SELECT
    seller_id,
    COUNT(*) AS Total_Products
FROM order_items
GROUP BY seller_id
HAVING COUNT(*) >
(
    SELECT AVG(ProductCount)
    FROM
    (
        SELECT COUNT(*) AS ProductCount
        FROM order_items
        GROUP BY seller_id
    ) AS SellerStats
);
GO
