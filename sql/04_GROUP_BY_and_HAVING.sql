/*==========================================================
 Project : E-Commerce Business Analysis
 File    : 04_GROUP_BY_and_HAVING.sql
 Author  : Rakesh Reddy R
 Purpose : Group data and filter aggregated results
==========================================================*/

USE Ecommerce_Business_Analysis;
GO

-- How many customers are there in each state?

-- Count customers in each state
SELECT
    customer_state,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY customer_state;
GO

-- States with highest number of customers
SELECT
    customer_state,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY customer_state
ORDER BY Total_Customers DESC;
GO

-- How many products belong to each category?

-- Product count by category
SELECT
    product_category_name,
    COUNT(*) AS Total_Products
FROM products
GROUP BY product_category_name
ORDER BY Total_Products DESC;
GO

-- Which payment method is used the most?

-- Orders by payment type
SELECT
    payment_type,
    COUNT(*) AS Total_Orders
FROM order_payments
GROUP BY payment_type
ORDER BY Total_Orders DESC;
GO

-- Orders by payment type
SELECT
    payment_type,
    COUNT(*) AS Total_Orders
FROM order_payments
GROUP BY payment_type
ORDER BY Total_Orders DESC;
GO

-- Average review score for each rating

-- Average review score
SELECT
    review_score,
    AVG(review_score) AS Average_Rating
FROM order_reviews
GROUP BY review_score
ORDER BY review_score;
GO

-- States having more than 5000 customers
SELECT
    customer_state,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY customer_state
HAVING COUNT(*) > 5000;
GO

-- Payment methods with total payment greater than 1,000,000

-- Payment methods with high revenue
SELECT
    payment_type,
    SUM(payment_value) AS Total_Payment
FROM order_payments
GROUP BY payment_type
HAVING SUM(payment_value) > 1000000
ORDER BY Total_Payment DESC;
GO