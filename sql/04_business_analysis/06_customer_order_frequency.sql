
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 06_customer_order_frequency.sql
PURPOSE  : Analyze customer distribution by order frequency
SOURCE   : olist_analytics.vw_customers_clean
           olist_analytics.vw_orders_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH customer_order_counts AS (
    SELECT
        c.customer_unique_id,
        COUNT(o.order_id) AS total_orders
    FROM vw_customers_clean c
    INNER JOIN vw_orders_clean o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
),

customer_frequency_segments AS (
    SELECT
        customer_unique_id,
        total_orders,
        CASE
            WHEN total_orders = 1 THEN 'One-Time Customer'
            WHEN total_orders BETWEEN 2 AND 3 THEN 'Occasional Repeat Customer'
            WHEN total_orders BETWEEN 4 AND 5 THEN 'Frequent Customer'
            ELSE 'Very Frequent Customer'
        END AS customer_frequency_segment
    FROM customer_order_counts
)

SELECT
    customer_frequency_segment,
    COUNT(*) AS total_customers,
    SUM(total_orders) AS total_orders,
    ROUND(AVG(total_orders), 2) AS average_orders_per_customer,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage
FROM customer_frequency_segments
GROUP BY customer_frequency_segment
ORDER BY
    CASE customer_frequency_segment
        WHEN 'One-Time Customer' THEN 1
        WHEN 'Occasional Repeat Customer' THEN 2
        WHEN 'Frequent Customer' THEN 3
        WHEN 'Very Frequent Customer' THEN 4
    END;
