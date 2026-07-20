/*==========================================================
 Project : E-Commerce Business Analysis
 File    : 05_JOINS.sql
 Author  : Rakesh Reddy R
 Purpose : Combine multiple tables using SQL JOINS
==========================================================*/

USE Ecommerce_Business_Analysis;
GO

-- Show customer city and order status

-- Customer with Order Status

SELECT
    c.customer_city,
    c.customer_state,
    o.order_id,
    o.order_status
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;
GO

--- Customer + Product

-- Customer and Purchased Product

SELECT
    c.customer_city,
    oi.product_id
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_items oi
ON o.order_id = oi.order_id;
GO

-- Customer + Product Name

-- Customer with Product Category

SELECT
    c.customer_city,
    p.product_category_name
FROM customers c
INNER JOIN orders o
ON c.customer_id=o.customer_id
INNER JOIN order_items oi
ON o.order_id=oi.order_id
INNER JOIN products p
ON oi.product_id=p.product_id;
GO

-- Customer + Payment

-- Customer Payment Method

SELECT
    c.customer_city,
    op.payment_type,
    op.payment_value
FROM customers c
INNER JOIN orders o
ON c.customer_id=o.customer_id
INNER JOIN order_payments op
ON o.order_id=op.order_id;
GO

-- Customer + Review

-- Customer Reviews

SELECT
    c.customer_city,
    r.review_score
FROM customers c
INNER JOIN orders o
ON c.customer_id=o.customer_id
INNER JOIN order_reviews r
ON o.order_id=r.order_id;
GO

-- Customer + Seller
-- Customer and Seller

SELECT
    c.customer_city,
    s.seller_city
FROM customers c
INNER JOIN orders o
ON c.customer_id=o.customer_id
INNER JOIN order_items oi
ON o.order_id=oi.order_id
INNER JOIN sellers s
ON oi.seller_id=s.seller_id;
GO


-- Complete Business Report

-- Complete Order Report

SELECT
    c.customer_city,
    c.customer_state,
    p.product_category_name,
    oi.price,
    op.payment_type,
    r.review_score,
    s.seller_city
FROM customers c
INNER JOIN orders o
ON c.customer_id=o.customer_id
INNER JOIN order_items oi
ON o.order_id=oi.order_id
INNER JOIN products p
ON oi.product_id=p.product_id
INNER JOIN sellers s
ON oi.seller_id=s.seller_id
INNER JOIN order_payments op
ON o.order_id=op.order_id
INNER JOIN order_reviews r
ON o.order_id=r.order_id;
GO