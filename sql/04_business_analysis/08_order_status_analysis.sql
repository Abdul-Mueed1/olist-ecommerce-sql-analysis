
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 08_order_status_analysis.sql
PURPOSE  : Analyze order distribution by status
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage_of_orders
FROM vw_orders_clean
GROUP BY order_status
ORDER BY total_orders DESC;
