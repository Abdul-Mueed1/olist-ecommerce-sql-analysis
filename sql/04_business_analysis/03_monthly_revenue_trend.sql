
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 03_monthly_revenue_trend.sql
PURPOSE  : Analyze monthly payment revenue trends
SOURCE   : vw_orders_clean and vw_payments_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS revenue_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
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

ORDER BY revenue_month;
