/*==========================================================
 Project : E-Commerce Business Analysis
 File    : 01_Basic_SQL.sql
 Author  : Rakesh Reddy R
 Purpose : Basic SQL Queries
==========================================================*/

USE Ecommerce_Business_Analysis;
GO

-- Check current database
SELECT DB_NAME() AS CurrentDatabase;
GO

-- Show all tables
SELECT name
FROM sys.tables;


-- Display all columns and rows
SELECT *
FROM customers;
GO

-- Display first 10 customer records
SELECT TOP 10 *
FROM customers;
GO

-- Display customer city and state
SELECT
    customer_city,
    customer_state
FROM customers;
GO

-- Display first 10 customer cities and states
SELECT TOP 10
    customer_city,
    customer_state
FROM customers;
GO

-- Display unique customer states
SELECT DISTINCT
    customer_state
FROM customers;
GO

-- Display unique customer cities
SELECT DISTINCT
    customer_city
FROM customers;
GO

-- Rename columns using Alias
SELECT
    customer_city AS City,
    customer_state AS State
FROM customers;
GO