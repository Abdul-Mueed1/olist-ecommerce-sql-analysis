/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 10_state_sales_analysis.sql
PURPOSE  : Analyze sales performance across customer states
SOURCE   : vw_orders_clean, vw_customers_clean, vw_payments_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT c.customer_unique_id) AS total_customers,
    ROUND(SUM(p.order_payment_total), 2) AS total_revenue,
    ROUND(
        SUM(p.order_payment_total) / NULLIF(COUNT(DISTINCT o.order_id), 0),
        2
    ) AS average_order_value

FROM vw_orders_clean o

INNER JOIN vw_customers_clean c
    ON o.customer_id = c.customer_id

INNER JOIN (
    SELECT
        order_id,
        SUM(payment_value) AS order_payment_total
    FROM vw_payments_clean
    GROUP BY order_id
) p
    ON o.order_id = p.order_id

WHERE o.order_status = 'delivered'
  AND c.customer_state IS NOT NULL

GROUP BY c.customer_state

ORDER BY total_revenue DESC;