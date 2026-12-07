
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 07_seller_performance.sql
PURPOSE  : Summarize overall seller performance and sales metrics
SOURCE   : olist_analytics.vw_seller_performance
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    COUNT(*) AS total_sellers_with_sales,
    SUM(total_orders) AS total_seller_order_count,
    SUM(total_items_sold) AS total_items_sold,
    ROUND(SUM(total_product_revenue), 2) AS total_product_revenue,
    ROUND(
        AVG(total_product_revenue), 2
    ) AS average_revenue_per_seller,
    ROUND(
        AVG(total_orders), 2
    ) AS average_orders_per_seller,
    ROUND(
        AVG(total_items_sold), 2
    ) AS average_items_per_seller,
    ROUND(
        SUM(total_product_revenue) / NULLIF(SUM(total_items_sold), 0),
        2
    ) AS average_selling_price_per_item

FROM vw_seller_performance;
