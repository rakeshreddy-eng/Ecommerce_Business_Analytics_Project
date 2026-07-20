/*==========================================================
 Project : E-Commerce Business Analysis
 File    : 02_Filtering_Data.sql
 Author  : Rakesh Reddy R
 Purpose : Filtering Data using WHERE Clause
==========================================================*/

USE Ecommerce_Business_Analysis;
GO

-- Show only customers from São Paulo.
SELECT *
FROM customers
WHERE customer_city = 'sao paulo';

--- Show products weighing more than 5000 grams.
SELECT *
FROM products
WHERE product_weight_g > 5000;

-- Customers from São Paulo and state SP.
SELECT *
FROM customers
WHERE customer_city = 'sao paulo'
AND customer_state = 'SP';
GO

-- Customers from São Paulo or Rio de Janeiro.
SELECT *
FROM customers
WHERE customer_city = 'sao paulo'
OR customer_city = 'rio de janeiro';
GO

-- IN
SELECT *
FROM customers
WHERE customer_state IN ('SP','RJ','MG');
GO

SELECT *
FROM customers
WHERE customer_state IN ('SP','RJ','MG');
GO

-- Show customers not from SP.
SELECT *
FROM customers
WHERE customer_state NOT IN ('SP');
GO

-- Show products weighing between 500 g and 1000 g.
SELECT *
FROM products
WHERE product_weight_g BETWEEN 500 AND 1000;
GO

--- Find cities starting with sao.
SELECT *
FROM customers
WHERE customer_city LIKE 'sao%';
GO

-- Cities ending with "paulo"
SELECT *
FROM customers
WHERE customer_city LIKE '%paulo';
GO

-- Cities containing "rio"
SELECT *
FROM customers
WHERE customer_city LIKE '%rio%';
GO

-- Find products without category.
SELECT *
FROM products
WHERE product_category_name IS NULL;
GO