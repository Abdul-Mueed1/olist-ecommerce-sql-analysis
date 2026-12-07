
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 06_moving_average_revenue.sql
PURPOSE  : Calculate 3-month moving average revenue
CONCEPTS : CTE, AVG() OVER(), Window Functions
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS revenue_month,
        SUM(p.order_payment_total) AS monthly_revenue
    FROM vw_orders_clean o
    INNER JOIN (
        SELECT
            order_id,
            SUM(payment_value) AS order_payment_total
        FROM vw_payments_clean
        GROUP BY order_id
    ) p
        ON o.order_id = p.order_id
    WHERE o.order_purchase_timestamp IS NOT NULL
    GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
)

SELECT
    revenue_month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,

    ROUND(
        AVG(monthly_revenue) OVER (
            ORDER BY revenue_month
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS three_month_moving_average

FROM monthly_revenue
ORDER BY revenue_month;
