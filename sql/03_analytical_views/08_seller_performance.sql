
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
PHASE    : 03 - Analytical Views
SCRIPT   : 08_seller_performance.sql
PURPOSE  : Analyze seller sales and order performance
DBMS     : MySQL 8.0
===============================================================================
*/

CREATE OR REPLACE VIEW olist_analytics.vw_seller_performance AS

SELECT
    seller_id,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(price), 2) AS total_product_revenue,
    ROUND(AVG(price), 2) AS average_item_price

FROM olist_analytics.vw_order_items_clean

GROUP BY
    seller_id;
