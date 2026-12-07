
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 15_product_price_vs_freight_analysis.sql
PURPOSE  : Compare product prices and freight charges by category
CONCEPTS : JOIN, GROUP BY, SUM, AVG, ROUND
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    COALESCE(p.product_category_name, 'Unknown') AS product_category,

    COUNT(*) AS total_items_sold,

    ROUND(SUM(oi.price), 2) AS total_product_revenue,

    ROUND(SUM(oi.freight_value), 2) AS total_freight_charges,

    ROUND(AVG(oi.price), 2) AS average_product_price,

    ROUND(AVG(oi.freight_value), 2) AS average_freight_per_item,

    ROUND(
        SUM(oi.freight_value) * 100.0 /
        NULLIF(SUM(oi.price), 0),
        2
    ) AS freight_percentage_of_product_price

FROM vw_order_items_clean oi

INNER JOIN vw_products_clean p
    ON oi.product_id = p.product_id

INNER JOIN vw_orders_clean o
    ON oi.order_id = o.order_id

WHERE o.order_status = 'delivered'

GROUP BY COALESCE(p.product_category_name, 'Unknown')

ORDER BY freight_percentage_of_product_price DESC;
