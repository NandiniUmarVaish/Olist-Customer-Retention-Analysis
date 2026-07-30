/*==============================================================================
                        OLIST CUSTOMER RETENTION ANALYSIS
==============================================================================

Phase      : SQL Analysis
File       : 04_Customer_Analysis.sql

Purpose
-------
Analyze customer distribution, purchasing activity, and customer value to
understand who Olist's customers are, where they are located, and which
customer markets contribute the most to the business.

This analysis focuses only on extracting business insights using SQL.

==============================================================================

Contents

1. Customer Distribution by State
2. Customer Distribution by City
3. Order Distribution by State
4. Order Distribution by City
5. Average Orders per Customer by State
6. Revenue Contribution by State
7. Average Order Value by State

==============================================================================*/


/*==============================================================================
Analysis 1 : Customer Distribution by State

Business Question
-----------------
Which states have the largest customer base?

Business Purpose
----------------
Identify Olist's strongest customer markets to support regional expansion,
marketing investment, and logistics planning.

==============================================================================*/

SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;



/*==============================================================================
Analysis 2 : Customer Distribution by City

Business Question
-----------------
Which cities have the largest customer base?

Business Purpose
----------------
Identify major customer hubs for localized marketing campaigns and operational
planning.

==============================================================================*/

SELECT
    customer_city,
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM customers
GROUP BY customer_city
ORDER BY total_customers DESC
LIMIT 10;


/*==============================================================================
Analysis 3 : Order Distribution by State

Business Question
-----------------
Which states generate the highest number of customer orders?

Business Purpose
----------------
Determine which regional markets are the most active in terms of purchasing
behavior.

==============================================================================*/

SELECT
    c.customer_state,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC;



/*==============================================================================
Analysis 4 : Order Distribution by City

Business Question
-----------------
Which cities generate the highest number of customer orders?

Business Purpose
----------------
Identify cities with the highest purchasing activity to support localized
business strategies.

==============================================================================*/

SELECT
    c.customer_city,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_city
ORDER BY total_orders DESC
LIMIT 10;



/*==============================================================================
Analysis 5 : Average Orders per Customer by State

Business Question
-----------------
Which states have the most engaged customers based on average purchasing
frequency?

Business Purpose
----------------
Identify regional markets where customers place orders more frequently,
indicating stronger customer engagement.

==============================================================================*/

SELECT
    customer_state,
    ROUND(AVG(total_orders),2) AS avg_orders_per_customer
FROM
(
    SELECT
        c.customer_unique_id,
        c.customer_state,
        COUNT(o.order_id) AS total_orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY
        c.customer_unique_id,
        c.customer_state
) AS customer_orders
GROUP BY customer_state
ORDER BY avg_orders_per_customer DESC;



/*==============================================================================
Analysis 6 : Revenue Contribution by State

Business Question
-----------------
Which states generate the highest marketplace revenue?

Business Purpose
----------------
Identify the most valuable customer markets based on total customer spending.

==============================================================================*/

SELECT
    c.customer_state,
    ROUND(SUM(op.payment_value),2) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_payments op
    ON o.order_id = op.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC;



/*==============================================================================
Analysis 7 : Average Order Value by State

Business Question
-----------------
Which states have the highest average order value?

Business Purpose
----------------
Identify customer markets where shoppers spend more per order, helping support
regional pricing strategies and targeted marketing initiatives.

==============================================================================*/

SELECT
    customer_state,
    ROUND(AVG(order_total),2) AS average_order_value
FROM
(
    SELECT
        o.order_id,
        c.customer_state,
        SUM(op.payment_value) AS order_total
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_payments op
        ON o.order_id = op.order_id
    GROUP BY
        o.order_id,
        c.customer_state
) AS state_orders
GROUP BY customer_state
ORDER BY average_order_value DESC;