
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 05_customer_analysis.sql
PURPOSE  : Analyze customer purchasing behavior
SOURCE   : vw_customers_clean and vw_orders_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    COUNT(DISTINCT c.customer_unique_id) AS total_unique_customers,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT CASE
        WHEN customer_orders.total_orders > 1
        THEN c.customer_unique_id
    END) AS repeat_customers,
    ROUND(
        COUNT(DISTINCT o.order_id) /
        COUNT(DISTINCT c.customer_unique_id), 2
    ) AS orders_per_customer

FROM vw_customers_clean c

LEFT JOIN vw_orders_clean o
    ON c.customer_id = o.customer_id

LEFT JOIN (
    SELECT
        c2.customer_unique_id,
        COUNT(o2.order_id) AS total_orders
    FROM vw_customers_clean c2
    INNER JOIN vw_orders_clean o2
        ON c2.customer_id = o2.customer_id
    GROUP BY c2.customer_unique_id
) customer_orders
    ON c.customer_unique_id = customer_orders.customer_unique_id;
