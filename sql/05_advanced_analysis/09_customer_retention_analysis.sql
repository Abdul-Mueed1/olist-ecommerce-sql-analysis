
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 09_customer_retention_analysis.sql
PURPOSE  : Analyze customer retention and repeat purchase behavior
CONCEPTS : CTE, COUNT(), CASE, GROUP BY
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM vw_customers_clean c
    INNER JOIN vw_orders_clean o
        ON c.customer_id = o.customer_id
    WHERE c.customer_unique_id IS NOT NULL
    GROUP BY c.customer_unique_id
),

retention_groups AS (
    SELECT
        customer_unique_id,
        total_orders,

        CASE
            WHEN total_orders = 1 THEN 'One-time Customers'
            WHEN total_orders >= 2 THEN 'Repeat Customers'
        END AS customer_type

    FROM customer_orders
)

SELECT
    customer_type,
    COUNT(*) AS total_customers,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage,

    SUM(total_orders) AS total_orders,

    ROUND(
        AVG(total_orders),
        2
    ) AS average_orders_per_customer

FROM retention_groups

GROUP BY customer_type
ORDER BY total_customers DESC;
