/*==============================================================================
                        OLIST CUSTOMER RETENTION ANALYSIS
==============================================================================

Phase      : SQL Analysis
File       : 06_Product_Analysis.sql

Purpose
-------
Analyze product performance to understand marketplace inventory, customer
demand, pricing, shipping costs, and revenue contribution across product
categories.

This analysis focuses on business insights derived from SQL queries.
Trend analysis, visual exploration, feature engineering, and statistical
analysis will be performed in later phases.

==============================================================================

Contents

1. Product Inventory Distribution
2. Most Frequently Ordered Product Categories
3. Revenue by Product Category
4. Average Selling Price by Product Category
5. Average Freight Cost by Product Category

==============================================================================*/



/*==============================================================================
Analysis 1 : Product Inventory Distribution

Business Question
-----------------
Which product categories contain the largest number of products?

Business Purpose
----------------
Understand the composition of Olist's product catalog and identify categories
with the largest inventory.

==============================================================================*/

SELECT
    pct.product_category_name_english AS product_category,
    COUNT(*) AS total_products
FROM products p
LEFT JOIN product_category_translation pct
       ON p.product_category_name = pct.product_category_name
GROUP BY pct.product_category_name_english
ORDER BY total_products DESC;



/*==============================================================================
Analysis 2 : Most Frequently Ordered Product Categories

Business Question
-----------------
Which product categories receive the highest number of customer orders?

Business Purpose
----------------
Identify the most popular product categories based on customer demand.

==============================================================================*/

SELECT
    pct.product_category_name_english AS product_category,
    COUNT(oi.order_id) AS total_orders
FROM order_items oi
JOIN products p
     ON oi.product_id = p.product_id
LEFT JOIN product_category_translation pct
       ON p.product_category_name = pct.product_category_name
GROUP BY pct.product_category_name_english
ORDER BY total_orders DESC;



/*==============================================================================
Analysis 3 : Revenue by Product Category

Business Question
-----------------
Which product categories generate the highest sales revenue?

Business Purpose
----------------
Identify high-performing product categories that contribute the most to
marketplace revenue.

==============================================================================*/

SELECT
    pct.product_category_name_english AS product_category,
    ROUND(SUM(oi.price),2) AS total_revenue
FROM order_items oi
JOIN products p
     ON oi.product_id = p.product_id
LEFT JOIN product_category_translation pct
       ON p.product_category_name = pct.product_category_name
GROUP BY pct.product_category_name_english
ORDER BY total_revenue DESC;



/*==============================================================================
Analysis 4 : Average Selling Price by Product Category

Business Question
-----------------
Which product categories have the highest average selling price?

Business Purpose
----------------
Understand category pricing and identify premium product segments.

==============================================================================*/

SELECT
    pct.product_category_name_english AS product_category,
    ROUND(AVG(oi.price),2) AS average_selling_price
FROM order_items oi
JOIN products p
     ON oi.product_id = p.product_id
LEFT JOIN product_category_translation pct
       ON p.product_category_name = pct.product_category_name
GROUP BY pct.product_category_name_english
ORDER BY average_selling_price DESC;



/*==============================================================================
Analysis 5 : Average Freight Cost by Product Category

Business Question
-----------------
Which product categories incur the highest shipping costs?

Business Purpose
----------------
Identify categories with higher logistics expenses to support pricing and
shipping optimization decisions.

==============================================================================*/

SELECT
    pct.product_category_name_english AS product_category,
    ROUND(AVG(oi.freight_value),2) AS average_freight_cost
FROM order_items oi
JOIN products p
     ON oi.product_id = p.product_id
LEFT JOIN product_category_translation pct
       ON p.product_category_name = pct.product_category_name
GROUP BY pct.product_category_name_english
ORDER BY average_freight_cost DESC;
