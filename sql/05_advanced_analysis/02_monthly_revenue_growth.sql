
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 02_monthly_revenue_growth.sql
PURPOSE  : Analyze month-over-month revenue growth
CONCEPTS : CTE, LAG(), Window Functions
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS revenue_month,
        SUM(p.order_payment_total) AS total_revenue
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
),

revenue_comparison AS (
    SELECT
        revenue_month,
        total_revenue,

        LAG(total_revenue) OVER (
            ORDER BY revenue_month
        ) AS previous_month_revenue

    FROM monthly_revenue
)

SELECT
    revenue_month,
    ROUND(total_revenue, 2) AS current_month_revenue,
    ROUND(previous_month_revenue, 2) AS previous_month_revenue,

    ROUND(
        total_revenue - previous_month_revenue, 2
    ) AS revenue_difference,

    ROUND(
        (total_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS growth_percentage

FROM revenue_comparison
ORDER BY revenue_month;
