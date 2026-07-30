/*==============================================================================
                           OLIST CUSTOMER RETENTION ANALYSIS
==============================================================================

Phase      : SQL Analysis
File       : 02_Dataset_Overview.sql

Purpose
-------
Verify that the cleaned datasets have been successfully loaded into MySQL and
review the overall database structure before beginning business analysis.

This script provides:
• List of available tables
• Table structures
• Record counts
• Primary key validation

==============================================================================

Contents

1. Display Available Tables
2. Review Table Structure
3. Verify Record Counts
4. Validate Primary Keys

==============================================================================*/


/*==============================================================================
SECTION 1 : DISPLAY AVAILABLE TABLES
Purpose:
List all tables available in the Olist Customer Retention database.
==============================================================================*/

SHOW TABLES;



/*==============================================================================
SECTION 2 : REVIEW TABLE STRUCTURE
Purpose:
Review the schema of each table including column names, data types,
NULL constraints, and key information.
==============================================================================*/

-- Customers
DESCRIBE customers;

-- Orders
DESCRIBE orders;

-- Order Items
DESCRIBE order_items;

-- Order Payments
DESCRIBE order_payments;

-- Order Reviews
DESCRIBE order_reviews;

-- Products
DESCRIBE products;

-- Sellers
DESCRIBE sellers;

-- Geolocation
DESCRIBE geolocation;

-- Product Category Translation
DESCRIBE product_category_translation;



/*==============================================================================
SECTION 3 : VERIFY RECORD COUNTS
Purpose:
Confirm that every cleaned dataset has been successfully imported into MySQL.
==============================================================================*/

SELECT 'customers' AS table_name, COUNT(*) AS total_records
FROM customers

UNION ALL

SELECT 'orders', COUNT(*)
FROM orders

UNION ALL

SELECT 'order_items', COUNT(*)
FROM order_items

UNION ALL

SELECT 'order_payments', COUNT(*)
FROM order_payments

UNION ALL

SELECT 'order_reviews', COUNT(*)
FROM order_reviews

UNION ALL

SELECT 'products', COUNT(*)
FROM products

UNION ALL

SELECT 'sellers', COUNT(*)
FROM sellers

UNION ALL

SELECT 'geolocation', COUNT(*)
FROM geolocation

UNION ALL

SELECT 'product_category_translation', COUNT(*)
FROM product_category_translation;



/*==============================================================================
SECTION 4 : VALIDATE PRIMARY KEYS
Purpose:
Verify the primary key defined for each table to ensure entity integrity.
==============================================================================*/

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    ORDINAL_POSITION
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'olist_customer_retention'
  AND CONSTRAINT_NAME = 'PRIMARY'
ORDER BY
    TABLE_NAME,
    ORDINAL_POSITION;
    
/*------------------------------------------------------------------------------
Note

The Geolocation table is intentionally excluded from the result because it does
not have a natural primary key. It serves as a reference table where multiple
geographic coordinates can exist for the same ZIP code prefix.

------------------------------------------------------------------------------*/