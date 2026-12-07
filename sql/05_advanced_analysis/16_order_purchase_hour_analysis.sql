
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 16_order_purchase_hour_analysis.sql
PURPOSE  : Analyze order purchasing patterns by hour of day
CONCEPTS : CTE, HOUR(), JOIN, GROUP BY, SUM, AVG, RANK
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH order_payment_totals AS (
    SELECT
        order_id,
        SUM(payment_value) AS order_payment_total
    FROM vw_payments_clean
    GROUP BY order_id
),

hourly_orders AS (
    SELECT
        HOUR(o.order_purchase_timestamp) AS purchase_hour,
        o.order_id,
        p.order_payment_total
    FROM vw_orders_clean o
    INNER JOIN order_payment_totals p
        ON o.order_id = p.order_id
    WHERE o.order_purchase_timestamp IS NOT NULL
)

SELECT
    purchase_hour,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(order_payment_total), 2) AS total_payment_revenue,
    ROUND(AVG(order_payment_total), 2) AS average_order_value,

    ROUND(
        COUNT(DISTINCT order_id) * 100.0 /
        SUM(COUNT(DISTINCT order_id)) OVER (),
        2
    ) AS order_percentage,

    RANK() OVER (
        ORDER BY COUNT(DISTINCT order_id) DESC
    ) AS order_volume_rank

FROM hourly_orders
GROUP BY purchase_hour
ORDER BY purchase_hour;
