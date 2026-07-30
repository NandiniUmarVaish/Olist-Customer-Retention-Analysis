/*==============================================================================
                        OLIST CUSTOMER RETENTION ANALYSIS
==============================================================================

Phase      : SQL Analysis
File       : 09_Delivery_Analysis.sql

Purpose
-------
Analyze delivery performance across different customer regions to evaluate
logistics efficiency and identify areas requiring operational improvements.

This analysis focuses on delivery-related business insights using SQL.
Trend analysis, feature engineering, statistical analysis, and retention
analysis will be performed in later phases.

==============================================================================

Contents

1. Average Delivery Time by State
2. Late Delivery Rate by State
3. Average Estimated Delivery Time by State
4. Average Delivery Delay by State

==============================================================================*/



/*==============================================================================
Analysis 1 : Average Delivery Time by State

Business Question
-----------------
Which customer states experience the longest average delivery time?

Business Purpose
----------------
Evaluate regional delivery performance and identify states where customers
wait longer to receive their orders.

==============================================================================*/

SELECT
    c.customer_state,
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                DAY,
                o.order_purchase_timestamp,
                o.order_delivered_customer_date
            )
        ),
        2
    ) AS average_delivery_days
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY average_delivery_days DESC;



/*==============================================================================
Analysis 2 : Late Delivery Rate by State

Business Question
-----------------
Which customer states have the highest percentage of late deliveries?

Business Purpose
----------------
Measure delivery reliability across customer regions and identify locations
where delivery commitments are less frequently achieved.

==============================================================================*/

SELECT
    c.customer_state,
    COUNT(*) AS delivered_orders,
    SUM(
        CASE
            WHEN o.order_delivered_customer_date >
                 o.order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS late_deliveries,
    ROUND(
        SUM(
            CASE
                WHEN o.order_delivered_customer_date >
                     o.order_estimated_delivery_date
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS late_delivery_rate
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY late_delivery_rate DESC;



/*==============================================================================
Analysis 3 : Average Estimated Delivery Time by State

Business Question
-----------------
How many delivery days are promised to customers in each state?

Business Purpose
----------------
Understand regional delivery expectations established by the marketplace.

==============================================================================*/

SELECT
    c.customer_state,

    ROUND(
        AVG(
            TIMESTAMPDIFF(
                DAY,
                o.order_purchase_timestamp,
                o.order_estimated_delivery_date
            )
        ),
        2
    ) AS average_estimated_delivery_days

FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id

WHERE o.order_status = 'delivered'

GROUP BY c.customer_state

ORDER BY average_estimated_delivery_days DESC;



/*==============================================================================
Analysis 4 : Average Delivery Delay by State

Business Question
-----------------
When deliveries are late, how many days late are they on average?

Business Purpose
----------------
Measure the severity of delivery delays across customer regions.

==============================================================================*/

SELECT
    c.customer_state,
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                DAY,
                o.order_estimated_delivery_date,
                o.order_delivered_customer_date
            )
        ),
        2
    ) AS average_delay_days
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
AND o.order_delivered_customer_date >
    o.order_estimated_delivery_date
GROUP BY c.customer_state
ORDER BY average_delay_days DESC;


