/*==========================================================
 Project : E-Commerce Business Analysis
 File    : 09_Business_KPI_Queries.sql
 Author  : Rakesh Reddy R
 Purpose : Business KPI Analysis using SQL
==========================================================*/

USE Ecommerce_Business_Analysis;
GO

-- Total Revenue

-- How much total revenue did the company generate?

SELECT
    SUM(payment_value) AS Total_Revenue
FROM order_payments;
GO


-- Total Orders

SELECT
    COUNT(*) AS Total_Orders
FROM orders;
GO

-- Total Customers
SELECT
    COUNT(DISTINCT customer_unique_id) AS Total_Customers
FROM customers;
GO

-- Average Order Value

SELECT
    AVG(payment_value) AS Average_Order_Value
FROM order_payments;
GO

-- Highest Order Value

SELECT
    MAX(payment_value) AS Highest_Order_Value
FROM order_payments;
GO

-- Lowest Order Value

SELECT
    MIN(payment_value) AS Lowest_Order_Value
FROM order_payments;
GO

-- Top 10 Customers by Spending

SELECT TOP 10
    o.customer_id,
    SUM(op.payment_value) AS Total_Spent
FROM orders o
INNER JOIN order_payments op
ON o.order_id = op.order_id
GROUP BY o.customer_id
ORDER BY Total_Spent DESC;
GO

-- Top 10 Sellers by Revenue

SELECT TOP 10
    seller_id,
    SUM(price) AS Revenue
FROM order_items
GROUP BY seller_id
ORDER BY Revenue DESC;
GO

-- Top 10 Product Categories

SELECT TOP 10
    p.product_category_name,
    COUNT(*) AS Total_Sold
FROM order_items oi
INNER JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY Total_Sold DESC;
GO


-- Most Used Payment Method

SELECT
    payment_type,
    COUNT(*) AS Total_Orders
FROM order_payments
GROUP BY payment_type
ORDER BY Total_Orders DESC;
GO

-- Average Review Score

SELECT
    AVG(review_score) AS Average_Review
FROM order_reviews;
GO

-- Customer Distribution by State

SELECT
    customer_state,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY customer_state
ORDER BY Total_Customers DESC;
GO

-- Seller Distribution by State

SELECT
    seller_state,
    COUNT(*) AS Total_Sellers
FROM sellers
GROUP BY seller_state
ORDER BY Total_Sellers DESC;
GO

-- Orders by Status

SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM orders
GROUP BY order_status
ORDER BY Total_Orders DESC;
GO

--- Average Product Price

SELECT
    AVG(price) AS Average_Product_Price
FROM order_items;
GO

--- Most Expensive Product

SELECT TOP 1
    product_id,
    price
FROM order_items
ORDER BY price DESC;
GO

-- Cheapest Product

SELECT TOP 1
    product_id,
    price
FROM order_items
ORDER BY price ASC;
GO

--- Total Freight Cost

SELECT
    SUM(freight_value) AS Total_Freight
FROM order_items;
GO

-- Highest Rated Orders

SELECT
    review_score,
    COUNT(*) AS Total_Reviews
FROM order_reviews
GROUP BY review_score
ORDER BY review_score DESC;
GO

-- Top 10 Cities by Customers

SELECT TOP 10
    customer_city,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY customer_city
ORDER BY Total_Customers DESC;
GO

