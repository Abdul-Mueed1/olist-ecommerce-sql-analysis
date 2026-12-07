
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
PHASE    : 03 - Analytical Views
SCRIPT   : 03_customer_order_summary.sql
PURPOSE  : Summarize customer order activity
DBMS     : MySQL 8.0
===============================================================================
*/

CREATE OR REPLACE VIEW olist_analytics.vw_customer_order_summary AS

SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    MIN(o.order_purchase_timestamp) AS first_order_date,
    MAX(o.order_purchase_timestamp) AS last_order_date

FROM olist_analytics.vw_orders_clean AS o

INNER JOIN olist_analytics.vw_customers_clean AS c
    ON o.customer_id = c.customer_id

WHERE c.customer_unique_id IS NOT NULL

GROUP BY
    c.customer_unique_id;
