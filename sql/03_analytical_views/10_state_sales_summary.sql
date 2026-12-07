
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
PHASE    : 03 - Analytical Views
SCRIPT   : 10_state_sales_summary.sql
PURPOSE  : Analyze order volume and payment revenue by customer state
DBMS     : MySQL 8.0
===============================================================================
*/

CREATE OR REPLACE VIEW olist_analytics.vw_state_sales_summary AS

SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers,
    ROUND(SUM(p.payment_value), 2) AS total_payment_revenue

FROM olist_analytics.vw_orders_clean AS o

INNER JOIN olist_analytics.vw_customers_clean AS c
    ON o.customer_id = c.customer_id

INNER JOIN olist_analytics.vw_payments_clean AS p
    ON o.order_id = p.order_id

GROUP BY
    c.customer_state;
