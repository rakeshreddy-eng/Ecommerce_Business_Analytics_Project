/*==========================================================
 Project : E-Commerce Business Analysis
 File    : 03_Sorting_and_Aggregate_Functions.sql
 Author  : Rakesh Reddy R
 Purpose : Sort data and perform aggregate analysis
==========================================================*/

USE Ecommerce_Business_Analysis;
GO

--- Show customers in alphabetical order of city.

SELECT
    customer_city,
    customer_state
FROM customers
ORDER BY customer_city;
GO

-- Show cities from Z to A.

SELECT
    customer_city,
    customer_state
FROM customers
ORDER BY customer_city DESC;
GO

--- How many customers are there?

SELECT COUNT(*) AS Total_Customers
FROM customers;
GO

-- How many unique customer cities are there?

SELECT COUNT(DISTINCT customer_city) AS Unique_Cities
FROM customers;
GO

--- SELECT COUNT(DISTINCT customer_city) AS Unique_Cities

SELECT MIN(price) AS Minimum_Price
FROM order_items;
GO

-- What's the most expensive product?

SELECT MAX(price) AS Maximum_Price
FROM order_items;
GO

--- What's the average product price?

SELECT AVG(price) AS Average_Price
FROM order_items;
GO

-- What's the total sales amount?

SELECT SUM(price) AS Total_Sales
FROM order_items;
GO

--- Multiple Aggregate Functions
-- Real companies often calculate several KPIs in one query.

SELECT
    COUNT(*) AS Total_Orders,
    MIN(price) AS Minimum_Price,
    MAX(price) AS Maximum_Price,
    AVG(price) AS Average_Price,
    SUM(price) AS Total_Sales
FROM order_items;
GO