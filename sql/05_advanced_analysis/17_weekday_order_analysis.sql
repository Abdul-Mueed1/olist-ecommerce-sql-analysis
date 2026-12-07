
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 17_weekday_order_analysis.sql
PURPOSE  : Analyze customer purchasing patterns by weekday
CONCEPTS : DAYOFWEEK(), CASE, CTE, JOIN, GROUP BY, RANK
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

weekday_orders AS (
    SELECT
        CASE DAYOFWEEK(o.order_purchase_timestamp)
            WHEN 1 THEN 'Sunday'
            WHEN 2 THEN 'Monday'
            WHEN 3 THEN 'Tuesday'
            WHEN 4 THEN 'Wednesday'
            WHEN 5 THEN 'Thursday'
            WHEN 6 THEN 'Friday'
            WHEN 7 THEN 'Saturday'
        END AS weekday_name,

        DAYOFWEEK(o.order_purchase_timestamp) AS weekday_number,
        o.order_id,
        p.order_payment_total

    FROM vw_orders_clean o

    INNER JOIN order_payment_totals p
        ON o.order_id = p.order_id

    WHERE o.order_purchase_timestamp IS NOT NULL
)

SELECT
    weekday_name,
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

FROM weekday_orders

GROUP BY weekday_name, weekday_number

ORDER BY weekday_number;
