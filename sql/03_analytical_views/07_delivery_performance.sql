/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
PHASE    : 03 - Analytical Views
SCRIPT   : 07_delivery_performance.sql
PURPOSE  : Analyze monthly delivery performance and late deliveries
DBMS     : MySQL 8.0
===============================================================================
*/

CREATE OR REPLACE VIEW olist_analytics.vw_delivery_performance AS

SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,

    COUNT(*) AS total_delivered_orders,

    ROUND(
        AVG(
            CASE
                WHEN order_delivered_customer_date IS NOT NULL
                THEN DATEDIFF(
                    order_delivered_customer_date,
                    order_purchase_timestamp
                )
            END
        ),
        2
    ) AS average_delivery_days,

    SUM(
        CASE
            WHEN order_delivered_customer_date IS NOT NULL
             AND order_estimated_delivery_date IS NOT NULL
             AND order_delivered_customer_date > order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS late_deliveries

FROM olist_analytics.vw_orders_clean

WHERE order_status = 'delivered'
  AND order_purchase_timestamp IS NOT NULL

GROUP BY
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m');
