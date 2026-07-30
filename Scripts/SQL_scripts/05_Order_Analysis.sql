/*==============================================================================
                        OLIST CUSTOMER RETENTION ANALYSIS
==============================================================================

Phase      : SQL Analysis
File       : 05_Order_Analysis.sql

Purpose
-------
Analyze the order lifecycle to evaluate operational performance and understand
how efficiently customer orders move from purchase to successful delivery.

This analysis focuses on order processing and fulfillment using SQL.
Customer behavior, sales trends, visual exploration, and retention metrics
will be analyzed in later phases.

==============================================================================

Contents
1. Order Status Distribution
2. Average Order Approval Time
3. Average Seller Dispatch Time
4. Average Delivery Time
5. Delivery Performance Against Estimated Date
6. Orders Pending Delivery

==============================================================================*/


/*==============================================================================
Analysis 1 : Order Status Distribution

Business Question
-----------------
How are customer orders distributed across different order statuses?

Business Purpose
----------------
Understand the overall operational status of marketplace orders and identify
the proportion of completed, cancelled, unavailable, and in-progress orders.

==============================================================================*/

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;




/*==============================================================================
Analysis 2 : Average Order Approval Time

Business Question
-----------------
How long does it take for customer orders to be approved after purchase?

Business Purpose
----------------
Evaluate payment approval efficiency and identify delays in order processing.

==============================================================================*/

SELECT
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                HOUR,
                order_purchase_timestamp,
                order_approved_at
            )
        ),
        2
    ) AS avg_order_approval_hours
FROM orders
WHERE order_approved_at IS NOT NULL;



/*==============================================================================
Analysis 3 : Average Seller Dispatch Time

Business Question
-----------------
How long do sellers take to hand over approved orders to the shipping carrier?

Business Purpose
----------------
Evaluate seller responsiveness after order approval and identify operational
delays before shipment begins.

==============================================================================*/

SELECT
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                DAY,
                order_approved_at,
                order_delivered_carrier_date
            )
        ),
        2
    ) AS avg_dispatch_days
FROM orders
WHERE order_approved_at IS NOT NULL
AND order_delivered_carrier_date IS NOT NULL;



/*==============================================================================
Analysis 4 : Average Delivery Time

Business Question
-----------------
How long does it take for customers to receive their orders?

Business Purpose
----------------
Measure the overall delivery efficiency of the marketplace.

==============================================================================*/

SELECT
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                DAY,
                order_purchase_timestamp,
                order_delivered_customer_date
            )
        ),
        2
    ) AS avg_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;



/*==============================================================================
Analysis 5 : Delivery Performance Against Estimated Date

Business Question
-----------------
How many delivered orders arrive on time versus after the estimated delivery
date?

Business Purpose
----------------
Measure delivery reliability and monitor logistics performance.

==============================================================================*/

SELECT
    SUM(
        CASE
            WHEN order_delivered_customer_date <= order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS on_time_deliveries,

    SUM(
        CASE
            WHEN order_delivered_customer_date > order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS late_deliveries
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;





/*==============================================================================
Analysis 6 : Orders Pending Delivery

Business Question
-----------------
How many orders are still pending delivery?

Business Purpose
----------------
Provide visibility into orders that have not yet reached customers and may
require operational attention.

==============================================================================*/

SELECT
    COUNT(*) AS pending_orders
FROM orders
WHERE order_status
NOT IN ('delivered','canceled');
	