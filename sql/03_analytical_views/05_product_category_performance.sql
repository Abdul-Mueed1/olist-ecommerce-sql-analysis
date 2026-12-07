
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
PHASE    : 03 - Analytical Views
SCRIPT   : 05_product_category_performance.sql
PURPOSE  : Analyze sales performance by product category
DBMS     : MySQL 8.0
===============================================================================
*/

CREATE OR REPLACE VIEW olist_analytics.vw_product_category_performance AS

SELECT
    p.product_category_name,
    COUNT(*) AS total_items_sold,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_product_revenue,
    ROUND(AVG(oi.price), 2) AS average_product_price

FROM olist_analytics.vw_order_items_clean AS oi

INNER JOIN olist_analytics.vw_products_clean AS p
    ON oi.product_id = p.product_id

GROUP BY
    p.product_category_name;
