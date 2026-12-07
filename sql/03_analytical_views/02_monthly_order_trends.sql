
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
PHASE    : 03 - Analytical Views
SCRIPT   : 02_monthly_order_trends.sql
PURPOSE  : Analyze monthly order volume and customer activity
DBMS     : MySQL 8.0
===============================================================================
*/

CREATE OR REPLACE VIEW olist_analytics.vw_monthly_order_trends AS

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(*) AS total_orders,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers

FROM olist_analytics.vw_orders_clean AS o

LEFT JOIN olist_analytics.vw_customers_clean AS c
    ON o.customer_id = c.customer_id

WHERE o.order_purchase_timestamp IS NOT NULL

GROUP BY
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m');
