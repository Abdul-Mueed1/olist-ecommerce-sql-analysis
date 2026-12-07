
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 04_product_category_performance.sql
PURPOSE  : Analyze sales performance by product category
SOURCE   : vw_order_items_clean, vw_products_clean, vw_orders_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    COALESCE(p.product_category_name, 'Unknown') AS product_category,
    COUNT(*) AS total_items_sold,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_product_revenue,
    ROUND(AVG(oi.price), 2) AS average_item_price

FROM vw_order_items_clean oi

INNER JOIN vw_products_clean p
    ON oi.product_id = p.product_id

INNER JOIN vw_orders_clean o
    ON oi.order_id = o.order_id

WHERE o.order_status = 'delivered'

GROUP BY COALESCE(p.product_category_name, 'Unknown')

ORDER BY total_product_revenue DESC;
