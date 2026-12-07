/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 12_product_revenue_analysis.sql
PURPOSE  : Analyze product revenue and sales contribution
SOURCE   : vw_order_items_clean, vw_orders_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    oi.product_id,
    COUNT(*) AS total_items_sold,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_product_revenue,
    ROUND(AVG(oi.price), 2) AS average_item_price,
    ROUND(
        SUM(oi.price) * 100.0 /
        SUM(SUM(oi.price)) OVER (),
        2
    ) AS revenue_percentage

FROM vw_order_items_clean oi

INNER JOIN vw_orders_clean o
    ON oi.order_id = o.order_id

WHERE o.order_status = 'delivered'

GROUP BY oi.product_id

ORDER BY total_product_revenue DESC

LIMIT 20;