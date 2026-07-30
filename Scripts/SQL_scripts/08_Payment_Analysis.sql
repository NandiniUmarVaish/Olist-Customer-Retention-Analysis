/*==============================================================================
                        OLIST CUSTOMER RETENTION ANALYSIS
==============================================================================

Phase      : SQL Analysis
File       : 08_Payment_Analysis.sql

Purpose
-------
Analyze customer payment behavior to understand preferred payment methods,
payment values, and installment usage across the Olist marketplace.

This analysis focuses only on payment-related business insights using SQL.
Trend analysis, visualizations, statistical analysis, and retention analysis
will be performed in later phases.

==============================================================================

Contents

1. Payment Method Distribution
2. Revenue by Payment Method
3. Average Order Value by Payment Method
4. Installment Usage by Payment Method
5. Average Installments by Payment Method

==============================================================================*/



/*==============================================================================
Analysis 1 : Payment Method Distribution

Business Question
-----------------
Which payment methods are most frequently used by customers?

Business Purpose
----------------
Identify customer payment preferences to support payment strategy and improve
customer checkout experience.

==============================================================================*/

SELECT
    payment_type,
    COUNT(DISTINCT order_id) AS total_orders
FROM order_payments
GROUP BY payment_type
ORDER BY total_orders DESC;



/*==============================================================================
Analysis 2 : Revenue by Payment Method

Business Question
-----------------
Which payment methods generate the highest marketplace revenue?

Business Purpose
----------------
Understand the revenue contribution of each payment method and identify the
most valuable payment channels.

==============================================================================*/

SELECT
    payment_type,
    ROUND(SUM(payment_value),2) AS total_revenue
FROM order_payments
GROUP BY payment_type
ORDER BY total_revenue DESC;



/*==============================================================================
Analysis 3 : Average Order Value by Payment Method

Business Question
-----------------
How much does a customer spend on average when using each payment method?

Business Purpose
----------------
Compare customer spending behavior across different payment methods.

==============================================================================*/

SELECT
    payment_type,
    ROUND(AVG(order_total),2) AS average_order_value
FROM
(
    SELECT
        order_id,
        payment_type,
        SUM(payment_value) AS order_total
    FROM order_payments
    GROUP BY
        order_id,
        payment_type
) AS payment_summary
GROUP BY payment_type
ORDER BY average_order_value DESC;



/*==============================================================================
Analysis 4 : Installment Usage by Payment Method

Business Question
-----------------
How are installment plans used across different payment methods?

Business Purpose
----------------
Understand financing preferences associated with each payment method.

==============================================================================*/

SELECT
    payment_type,
    ROUND(AVG(payment_installments),2) AS average_installments,
    MAX(payment_installments) AS maximum_installments
FROM order_payments
GROUP BY payment_type
ORDER BY average_installments DESC;



/*==============================================================================
Analysis 5 : Average Installments by Payment Method

Business Question
-----------------
What is the typical number of installments selected for each payment method?

Business Purpose
----------------
Measure customers' installment preferences across payment options and identify
payment methods commonly associated with financing.

==============================================================================*/

SELECT
    payment_type,
    payment_installments,
    COUNT(*) AS total_transactions
FROM order_payments
GROUP BY
    payment_type,
    payment_installments
ORDER BY
    payment_type,
    payment_installments;