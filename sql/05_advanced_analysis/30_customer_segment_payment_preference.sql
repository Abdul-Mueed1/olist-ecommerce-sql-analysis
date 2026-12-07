
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 30_customer_segment_payment_preference.sql
PURPOSE  : Analyze payment method preference by customer value segment
CONCEPTS : CTE, JOIN, CASE, GROUP BY, Window Functions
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
        SUM(payment_value) AS payment_type_value
    FROM vw_payments_clean
    GROUP BY
        order_id,
        payment_type
),

segment_payment_revenue AS (
    SELECT
        s.customer_segment,
        p.payment_type,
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

    ROUND(total_payment_value, 2) AS total_payment_value,

    ROUND(
        SUM(total_payment_value) OVER (
            PARTITION BY customer_segment
        ),
        2
    ) AS segment_total_payment_value,

    ROUND(
        total_payment_value * 100.0 /
        NULLIF(
            SUM(total_payment_value) OVER (
                PARTITION BY customer_segment
            ),
            0
        ),
        2
    ) AS payment_revenue_percentage

FROM segment_payment_revenue

ORDER BY
    CASE customer_segment
        WHEN 'High Value' THEN 1
        WHEN 'Medium Value' THEN 2
        WHEN 'Low Value' THEN 3
    END,
    payment_revenue_percentage DESC;
