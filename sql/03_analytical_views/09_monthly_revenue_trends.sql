
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
PHASE    : 03 - Analytical Views
SCRIPT   : 09_monthly_revenue_trends.sql
PURPOSE  : Analyze monthly payment revenue trends
DBMS     : MySQL 8.0
===============================================================================
*/

CREATE OR REPLACE VIEW olist_analytics.vw_monthly_revenue_trends AS

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(DISTINCT p.order_id) AS total_orders,
    ROUND(SUM(p.payment_value), 2) AS total_payment_revenue,
    ROUND(SUM(p.payment_value) / COUNT(DISTINCT p.order_id), 2) AS average_order_value

FROM olist_analytics.vw_payments_clean AS p

INNER JOIN olist_analytics.vw_orders_clean AS o
    ON p.order_id = o.order_id

WHERE o.order_purchase_timestamp IS NOT NULL

GROUP BY
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m');
