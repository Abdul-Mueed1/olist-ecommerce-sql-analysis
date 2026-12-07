/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 08_top_selling_products.sql
PURPOSE  : Identify top-selling products by quantity sold
SOURCE   : vw_order_items_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    product_id,
    COUNT(*) AS total_items_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(price), 2) AS total_product_revenue,
    ROUND(AVG(price), 2) AS average_item_price

FROM vw_order_items_clean

GROUP BY product_id

ORDER BY total_items_sold DESC

LIMIT 20;