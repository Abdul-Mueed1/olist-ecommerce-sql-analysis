/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 11_customer_value_analysis.sql
PURPOSE  : Analyze customer lifetime value and revenue segments
SOURCE   : vw_customers_clean, vw_orders_clean, vw_payments_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH customer_revenue AS (
    SELECT
        c.customer_unique_id,
        SUM(p.order_payment_total) AS lifetime_value

    FROM vw_customers_clean c

    INNER JOIN vw_orders_clean o
        ON c.customer_id = o.customer_id

    INNER JOIN (
        SELECT
            order_id,
            SUM(payment_value) AS order_payment_total
        FROM vw_payments_clean
        GROUP BY order_id
    ) p
        ON o.order_id = p.order_id

    WHERE c.customer_unique_id IS NOT NULL
      AND o.order_status = 'delivered'

    GROUP BY c.customer_unique_id
),

customer_segments AS (
    SELECT
        customer_unique_id,
        lifetime_value,
        CASE
            WHEN lifetime_value < 100 THEN 'Low Value'
            WHEN lifetime_value < 500 THEN 'Medium Value'
            ELSE 'High Value'
        END AS customer_segment
    FROM customer_revenue
)

SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    ROUND(SUM(lifetime_value), 2) AS total_revenue,
    ROUND(AVG(lifetime_value), 2) AS average_customer_value

FROM customer_segments

GROUP BY customer_segment

ORDER BY
    CASE customer_segment
        WHEN 'High Value' THEN 1
        WHEN 'Medium Value' THEN 2
        WHEN 'Low Value' THEN 3
    END;