
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 28_customer_segment_geographic_analysis.sql
PURPOSE  : Analyze customer value segments across Brazilian states
CONCEPTS : CTE, JOIN, CASE, GROUP BY, COUNT DISTINCT
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH order_payment_totals AS (
    SELECT
        order_id,
        SUM(payment_value) AS order_payment_total
    FROM vw_payments_clean
    GROUP BY order_id
),

customer_lifetime_values AS (
    SELECT
        c.customer_unique_id,
        SUM(p.order_payment_total) AS lifetime_payment_value
    FROM vw_customers_clean c
    INNER JOIN vw_orders_clean o
        ON c.customer_id = o.customer_id
    INNER JOIN order_payment_totals p
        ON o.order_id = p.order_id
    WHERE c.customer_unique_id IS NOT NULL
    GROUP BY c.customer_unique_id
),

customer_segments AS (
    SELECT
        customer_unique_id,

        CASE
            WHEN lifetime_payment_value < 100
                THEN 'Low Value'
            WHEN lifetime_payment_value < 500
                THEN 'Medium Value'
            ELSE 'High Value'
        END AS customer_segment

    FROM customer_lifetime_values
),

state_segment_metrics AS (
    SELECT
        c.customer_state,
        s.customer_segment,

        COUNT(DISTINCT c.customer_unique_id) AS total_customers,

        COUNT(DISTINCT o.order_id) AS total_orders,

        SUM(p.order_payment_total) AS total_payment_value

    FROM vw_orders_clean o

    INNER JOIN vw_customers_clean c
        ON o.customer_id = c.customer_id

    INNER JOIN customer_segments s
        ON c.customer_unique_id = s.customer_unique_id

    INNER JOIN order_payment_totals p
        ON o.order_id = p.order_id

    WHERE c.customer_state IS NOT NULL

    GROUP BY
        c.customer_state,
        s.customer_segment
)

SELECT
    customer_state,
    customer_segment,
    total_customers,
    total_orders,

    ROUND(total_payment_value, 2) AS total_payment_value,

    ROUND(
        total_payment_value / NULLIF(total_orders, 0),
        2
    ) AS average_payment_per_order

FROM state_segment_metrics

ORDER BY
    customer_state,

    CASE customer_segment
        WHEN 'High Value' THEN 1
        WHEN 'Medium Value' THEN 2
        WHEN 'Low Value' THEN 3
    END;
