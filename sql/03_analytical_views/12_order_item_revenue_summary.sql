
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
PHASE    : 03 - Analytical Views
SCRIPT   : 12_order_item_revenue_summary.sql
PURPOSE  : Summarize product prices and freight charges
DBMS     : MySQL 8.0
===============================================================================
*/

CREATE OR REPLACE VIEW olist_analytics.vw_order_item_revenue_summary AS

SELECT
    order_id,
    COUNT(*) AS total_items,
    ROUND(SUM(price), 2) AS total_product_value,
    ROUND(SUM(freight_value), 2) AS total_freight_value,
    ROUND(SUM(price + freight_value), 2) AS total_item_revenue

FROM olist_analytics.vw_order_items_clean

GROUP BY
    order_id;
