
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 24_customer_segment_average_order_value.sql
PURPOSE  : Compare average order value across customer segments
CONCEPTS : CTE, JOIN, CASE, GROUP BY, Aggregate Functions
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

customer_order_values AS (
    SELECT
        c.customer_unique_id,
        o.order_id,
        p.order_payment_total
    FROM vw_customers_clean c
    INNER JOIN vw_orders_clean o
        ON c.customer_id = o.customer_id
    INNER JOIN order_payment_totals p
        ON o.order_id = p.order_id
    WHERE c.customer_unique_id IS NOT NULL
),

customer_lifetime_values AS (
    SELECT
        customer_unique_id,
        SUM(order_payment_total) AS lifetime_payment_value
    FROM customer_order_values
    GROUP BY customer_unique_id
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
)

SELECT
    s.customer_segment,

    COUNT(DISTINCT o.customer_unique_id) AS total_customers,

    COUNT(o.order_id) AS total_orders,

    ROUND(
        SUM(o.order_payment_total),
        2
    ) AS total_payment_value,

    ROUND(
        AVG(o.order_payment_total),
        2
    ) AS average_order_value,

    ROUND(
        MIN(o.order_payment_total),
        2
    ) AS minimum_order_value,

    ROUND(
        MAX(o.order_payment_total),
        2
    ) AS maximum_order_value

FROM customer_order_values o
INNER JOIN customer_segments s
    ON o.customer_unique_id = s.customer_unique_id

GROUP BY s.customer_segment

ORDER BY
    CASE s.customer_segment
        WHEN 'High Value' THEN 1
        WHEN 'Medium Value' THEN 2
        WHEN 'Low Value' THEN 3
    END;
