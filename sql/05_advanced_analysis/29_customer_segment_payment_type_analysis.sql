
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 29_customer_segment_payment_type_analysis.sql
PURPOSE  : Analyze payment methods used by customer value segments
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

order_payment_methods AS (
    SELECT
        order_id,
        payment_type,
        SUM(payment_value) AS payment_type_value,
        COUNT(*) AS payment_records
    FROM vw_payments_clean
    GROUP BY
        order_id,
        payment_type
),

segment_payment_summary AS (
    SELECT
        s.customer_segment,
        p.payment_type,

        COUNT(DISTINCT c.customer_unique_id) AS total_customers,

        COUNT(DISTINCT o.order_id) AS total_orders,

        SUM(p.payment_records) AS total_payment_records,

        SUM(p.payment_type_value) AS total_payment_value

    FROM vw_orders_clean o

    INNER JOIN vw_customers_clean c
        ON o.customer_id = c.customer_id

    INNER JOIN customer_segments s
        ON c.customer_unique_id = s.customer_unique_id

    INNER JOIN order_payment_methods p
        ON o.order_id = p.order_id

    GROUP BY
        s.customer_segment,
        p.payment_type
)

SELECT
    customer_segment,
    payment_type,
    total_customers,
    total_orders,
    total_payment_records,

    ROUND(total_payment_value, 2) AS total_payment_value,

    ROUND(
        total_payment_value / NULLIF(total_orders, 0),
        2
    ) AS average_payment_per_order

FROM segment_payment_summary

ORDER BY
    CASE customer_segment
        WHEN 'High Value' THEN 1
        WHEN 'Medium Value' THEN 2
        WHEN 'Low Value' THEN 3
    END,
    total_payment_value DESC;
