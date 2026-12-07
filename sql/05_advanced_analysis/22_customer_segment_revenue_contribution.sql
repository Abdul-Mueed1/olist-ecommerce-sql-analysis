
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 22_customer_segment_revenue_contribution.sql
PURPOSE  : Measure each customer segment's contribution to total payments
CONCEPTS : CTE, CASE, JOIN, GROUP BY, Window Functions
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

customer_metrics AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders,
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
        total_orders,
        lifetime_payment_value,
        CASE
            WHEN lifetime_payment_value < 100
                THEN 'Low Value'
            WHEN lifetime_payment_value < 500
                THEN 'Medium Value'
            ELSE 'High Value'
        END AS customer_segment
    FROM customer_metrics
),

segment_summary AS (
    SELECT
        customer_segment,
        COUNT(*) AS total_customers,
        SUM(total_orders) AS total_orders,
        SUM(lifetime_payment_value) AS total_payment_value
    FROM customer_segments
    GROUP BY customer_segment
)

SELECT
    customer_segment,
    total_customers,
    total_orders,

    ROUND(total_payment_value, 2) AS total_payment_value,

    ROUND(
        total_payment_value * 100.0
        / SUM(total_payment_value) OVER (),
        2
    ) AS revenue_contribution_percentage,

    ROUND(
        total_customers * 100.0
        / SUM(total_customers) OVER (),
        2
    ) AS customer_percentage

FROM segment_summary
ORDER BY
    CASE customer_segment
        WHEN 'High Value' THEN 1
        WHEN 'Medium Value' THEN 2
        WHEN 'Low Value' THEN 3
    END;
