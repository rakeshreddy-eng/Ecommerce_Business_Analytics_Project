/*==========================================================
 Project : E-Commerce Business Analysis
 File    : 10_Advanced_Business_Case_Study.sql
 Author  : Rakesh Reddy R
 Purpose : Real Business Case Study Queries
==========================================================*/

USE Ecommerce_Business_Analysis;
GO

-- Monthly Sales Trend

-- How is revenue changing month by month?

SELECT
    YEAR(o.order_purchase_timestamp) AS Order_Year,
    MONTH(o.order_purchase_timestamp) AS Order_Month,
    SUM(op.payment_value) AS Revenue
FROM orders o
INNER JOIN order_payments op
ON o.order_id = op.order_id
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY
    Order_Year,
    Order_Month;
GO

---  Top 10 Revenue States

SELECT TOP 10
    c.customer_state,
    SUM(op.payment_value) AS Revenue
FROM customers c
INNER JOIN orders o
ON c.customer_id=o.customer_id
INNER JOIN order_payments op
ON o.order_id=op.order_id
GROUP BY c.customer_state
ORDER BY Revenue DESC;
GO

--  Top 10 Customer Cities

SELECT TOP 10
    customer_city,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY customer_city
ORDER BY Total_Customers DESC;
GO

-- Best Selling Product Categories

SELECT TOP 10
    p.product_category_name,
    COUNT(*) AS Products_Sold
FROM order_items oi
INNER JOIN products p
ON oi.product_id=p.product_id
GROUP BY p.product_category_name
ORDER BY Products_Sold DESC;
GO

--  Highest Revenue Sellers

SELECT TOP 10
    seller_id,
    SUM(price) AS Revenue
FROM order_items
GROUP BY seller_id
ORDER BY Revenue DESC;
GO

-- Average Delivery Time

SELECT
AVG(
DATEDIFF(day,
order_purchase_timestamp,
order_delivered_customer_date)
) AS Average_Delivery_Days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;
GO

--  Late Deliveries

SELECT
COUNT(*) AS Late_Deliveries
FROM orders
WHERE order_delivered_customer_date >
order_estimated_delivery_date;
GO

-- Order Status Distribution

SELECT
order_status,
COUNT(*) AS Total_Orders
FROM orders
GROUP BY order_status
ORDER BY Total_Orders DESC;
GO

-- Payment Method Analysis

SELECT
payment_type,
COUNT(*) AS Orders,
SUM(payment_value) AS Revenue
FROM order_payments
GROUP BY payment_type
ORDER BY Revenue DESC;
GO

-- Average Review by Payment Method

SELECT
op.payment_type,
AVG(r.review_score) AS Average_Rating
FROM order_payments op
INNER JOIN order_reviews r
ON op.order_id=r.order_id
GROUP BY op.payment_type
ORDER BY Average_Rating DESC;
GO

-- Top 10 Expensive Products Sold

SELECT TOP 10
product_id,
price
FROM order_items
ORDER BY price DESC;
GO

-- Top Selling Sellers

SELECT TOP 10
seller_id,
COUNT(*) AS Products_Sold
FROM order_items
GROUP BY seller_id
ORDER BY Products_Sold DESC;
GO

-- Revenue by Seller State

SELECT
s.seller_state,
SUM(oi.price) AS Revenue
FROM sellers s
INNER JOIN order_items oi
ON s.seller_id=oi.seller_id
GROUP BY s.seller_state
ORDER BY Revenue DESC;
GO

--- Customers Giving 1-Star Reviews

SELECT
customer_id,
review_score
FROM orders o
INNER JOIN order_reviews r
ON o.order_id=r.order_id
WHERE review_score=1;
GO

-- Top 10 Customers by Spending

SELECT TOP 10
o.customer_id,
SUM(op.payment_value) AS Total_Spent
FROM orders o
INNER JOIN order_payments op
ON o.order_id=op.order_id
GROUP BY o.customer_id
ORDER BY Total_Spent DESC;
GO