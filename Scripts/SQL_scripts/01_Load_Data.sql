/*==============================================================================
                           OLIST CUSTOMER RETENTION ANALYSIS
==============================================================================

Phase      : SQL Analysis
File       : 01_Load_Data.sql

Purpose
-------
Create the Olist Customer Retention database, define all required tables,
load the cleaned datasets into MySQL, and verify that each dataset has been
successfully imported.

Input
-----
Cleaned CSV files generated after the Data Cleaning & Validation phase.

Output
------
A fully populated MySQL database ready for SQL-based business analysis.

==============================================================================

Contents

1. Create Database
2. Create Tables
3. Enable Local File Import
4. Load Cleaned Datasets
5. Validate Imported Records

==============================================================================*/



/*==============================================================================
SECTION 1 : CREATE DATABASE
==============================================================================*/

DROP DATABASE IF EXISTS olist_customer_retention;

CREATE DATABASE olist_customer_retention;

USE olist_customer_retention;



/*==============================================================================
SECTION 2 : CREATE TABLES
==============================================================================*/

/*------------------------------------------------------------------------------
Customers Table
Stores customer demographic and location information.
------------------------------------------------------------------------------*/

DROP TABLE IF EXISTS olist_customer_retention.customers;

CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50) NOT NULL,
    customer_zip_code_prefix INT,
    customer_city VARCHAR(100),
    customer_state CHAR(2)
);

/*------------------------------------------------------------------------------
Orders Table
Stores order lifecycle information from purchase to delivery.
------------------------------------------------------------------------------*/

DROP TABLE IF EXISTS olist_customer_retention.orders;

CREATE TABLE orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    order_status VARCHAR(20),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME NULL,
    order_delivered_carrier_date DATETIME NULL,
    order_delivered_customer_date DATETIME NULL,
    order_estimated_delivery_date DATETIME
);

/*------------------------------------------------------------------------------
Order Items Table
Stores individual products purchased within each order.
------------------------------------------------------------------------------*/

DROP TABLE IF EXISTS olist_customer_retention.oder_items;

CREATE TABLE order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2),
    PRIMARY KEY (order_id, order_item_id)
);

/*------------------------------------------------------------------------------
Order Payments Table
Stores payment method and payment transaction details.
------------------------------------------------------------------------------*/

DROP TABLE IF EXISTS olist_customer_retention.order_payments;

CREATE TABLE order_payments (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(30),
    payment_installments INT,
    payment_value DECIMAL(10,2),
    PRIMARY KEY(order_id,payment_sequential)
);

/*------------------------------------------------------------------------------
Order Reviews Table
Stores customer ratings and review information.
------------------------------------------------------------------------------*/

DROP TABLE IF EXISTS olist_customer_retention.order_reviews;

CREATE TABLE order_reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title TEXT NULL,
    review_comment_message TEXT NULL,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME,
    PRIMARY KEY(order_id,review_id)
);

/*------------------------------------------------------------------------------
Products Table
Stores product catalog information.
------------------------------------------------------------------------------*/

DROP TABLE IF EXISTS olist_customer_retention.products;

CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_category_name VARCHAR(100) NULL,
    product_name_length FLOAT NULL,
    product_description_length FLOAT NULL,
    product_photos_qty FLOAT NULL,
    product_weight_g FLOAT NULL,
    product_length_cm FLOAT NULL,
    product_height_cm FLOAT NULL,
    product_width_cm FLOAT NULL
);

/*------------------------------------------------------------------------------
Sellers Table
Stores seller profile and location information.
------------------------------------------------------------------------------*/

DROP TABLE IF EXISTS olist_customer_retention.sellers;

CREATE TABLE sellers (
    seller_id VARCHAR(50) PRIMARY KEY,
    seller_zip_code_prefix INT,
    seller_city VARCHAR(100),
    seller_state CHAR(2)
);
/*------------------------------------------------------------------------------
Geolocation Table
Stores geographic coordinates mapped to Brazilian ZIP codes.
------------------------------------------------------------------------------*/

DROP TABLE IF EXISTS olist_customer_retention.geolocation;

CREATE TABLE geolocation (
    geolocation_zip_code_prefix INT,
    geolocation_lat DECIMAL(10,8),
    geolocation_lng DECIMAL(11,8),
    geolocation_city VARCHAR(150),
    geolocation_state CHAR(2)
);
/*------------------------------------------------------------------------------
Product Category Translation Table
Maps Portuguese product categories to English.
------------------------------------------------------------------------------*/

DROP TABLE IF EXISTS olist_customer_retention.product_category_translation;

CREATE TABLE product_category_translation (
    product_category_name VARCHAR(100) PRIMARY KEY,
    product_category_name_english VARCHAR(100)
);



/*==============================================================================
SECTION 3 : ENABLE LOCAL FILE IMPORT
==============================================================================*/

SET GLOBAL local_infile = 1;



/*==============================================================================
SECTION 4 : LOAD CLEANED DATASETS
==============================================================================*/

/*------------------------------------------------------------------------------
Load Customers Dataset
------------------------------------------------------------------------------*/

TRUNCATE TABLE customers;

LOAD DATA LOCAL INFILE
'D:/Nandini_Courses/Courses/Sure_Trust_G2_DA/Major_project/Dataset/Cleaned/customers_clean.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

/*------------------------------------------------------------------------------
Load Orders Dataset
------------------------------------------------------------------------------*/

TRUNCATE TABLE olist_customer_retention.orders;

LOAD DATA LOCAL INFILE
'D:/Nandini_Courses/Courses/Sure_Trust_G2_DA/Major_project/Dataset/Cleaned/orders_clean.csv'
INTO TABLE olist_customer_retention.orders
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

/*------------------------------------------------------------------------------
Load Order Items Dataset
------------------------------------------------------------------------------*/

TRUNCATE TABLE olist_customer_retention.order_items;

LOAD DATA LOCAL INFILE
'D:/Nandini_Courses/Courses/Sure_Trust_G2_DA/Major_project/Dataset/Cleaned/order_items_clean.csv'
INTO TABLE olist_customer_retention.order_items
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

/*------------------------------------------------------------------------------
Load Order Payments Dataset
------------------------------------------------------------------------------*/

TRUNCATE TABLE olist_customer_retention.order_payments;

LOAD DATA LOCAL INFILE
'D:/Nandini_Courses/Courses/Sure_Trust_G2_DA/Major_project/Dataset/Cleaned/order_payments_clean.csv'
INTO TABLE olist_customer_retention.order_payments
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

/*------------------------------------------------------------------------------
Load Order Reviews Dataset
------------------------------------------------------------------------------*/

TRUNCATE TABLE olist_customer_retention.order_reviews;

LOAD DATA LOCAL INFILE
'D:/Nandini_Courses/Courses/Sure_Trust_G2_DA/Major_project/Dataset/Cleaned/order_reviews_clean.csv'
INTO TABLE olist_customer_retention.order_reviews
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

/*------------------------------------------------------------------------------
Load Products Dataset
------------------------------------------------------------------------------*/

TRUNCATE TABLE olist_customer_retention.products;

LOAD DATA LOCAL INFILE
'D:/Nandini_Courses/Courses/Sure_Trust_G2_DA/Major_project/Dataset/Cleaned/products_clean.csv'
INTO TABLE olist_customer_retention.products
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

/*------------------------------------------------------------------------------
Load Sellers Dataset
------------------------------------------------------------------------------*/

TRUNCATE TABLE olist_customer_retention.sellers;

LOAD DATA LOCAL INFILE
'D:/Nandini_Courses/Courses/Sure_Trust_G2_DA/Major_project/Dataset/Cleaned/sellers_clean.csv'
INTO TABLE olist_customer_retention.sellers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

/*------------------------------------------------------------------------------
Load Geolocation Dataset
------------------------------------------------------------------------------*/

TRUNCATE TABLE olist_customer_retention.geolocation;

LOAD DATA LOCAL INFILE
'D:/Nandini_Courses/Courses/Sure_Trust_G2_DA/Major_project/Dataset/Cleaned/geolocation_clean.csv'
INTO TABLE olist_customer_retention.geolocation
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

/*------------------------------------------------------------------------------
Load Category Translation Dataset
------------------------------------------------------------------------------*/

TRUNCATE TABLE olist_customer_retention.product_category_translation;

LOAD DATA LOCAL INFILE
'D:/Nandini_Courses/Courses/Sure_Trust_G2_DA/Major_project/Dataset/Cleaned/category_translation_clean.csv'
INTO TABLE olist_customer_retention.product_category_translation
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;



/*==============================================================================
SECTION 5 : IMPORT VALIDATION
Verify that all datasets were successfully loaded.
==============================================================================*/

SELECT 'customers' AS table_name, COUNT(*) AS rows_loaded FROM customers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL
SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL
SELECT 'geolocation', COUNT(*) FROM geolocation
UNION ALL
SELECT 'product_category_translation', COUNT(*) FROM product_category_translation;



/*==============================================================================
IMPORT NOTE

During bulk import, two records from the Order Reviews dataset could not be
loaded because of a MySQL LOAD DATA LOCAL INFILE parsing issue.

Records in original dataset : 99,224
Records imported            : 99,222
Records skipped             : 2

Impact Assessment
-----------------
The missing records represent approximately 0.002% of the dataset and have no
material impact on the subsequent business analysis.

==============================================================================*/