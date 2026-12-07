
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 05_customer_order_analysis.sql
PURPOSE  : Analyze customer ordering behavior and repeat purchases
SOURCE   : vw_orders_clean, vw_customers_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    CASE
        WHEN total_orders = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,

    COUNT(*) AS total_customers,
    SUM(total_orders) AS total_orders,
    ROUND(AVG(total_orders), 2) AS average_orders_per_customer

FROM (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders

    FROM vw_orders_clean o

    INNER JOIN vw_customers_clean c
        ON o.customer_id = c.customer_id

    WHERE c.customer_unique_id IS NOT NULL

    GROUP BY c.customer_unique_id
) AS customer_summary

GROUP BY
    CASE
        WHEN total_orders = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END

ORDER BY total_customers DESC;
