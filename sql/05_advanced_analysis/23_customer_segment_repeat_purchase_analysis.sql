
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 23_customer_segment_repeat_purchase_analysis.sql
PURPOSE  : Analyze repeat purchasing behavior by customer segment
CONCEPTS : CTE, CASE, JOIN, GROUP BY, Conditional Aggregation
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
        END AS customer_segment,

        CASE
            WHEN total_orders > 1
                THEN 'Repeat Customer'
            ELSE 'One-Time Customer'
        END AS purchase_type

    FROM customer_metrics
)

SELECT
    customer_segment,

    COUNT(*) AS total_customers,

    SUM(
        CASE WHEN purchase_type = 'Repeat Customer'
             THEN 1 ELSE 0 END
    ) AS repeat_customers,

    SUM(
        CASE WHEN purchase_type = 'One-Time Customer'
             THEN 1 ELSE 0 END
    ) AS one_time_customers,

    ROUND(
        SUM(
            CASE WHEN purchase_type = 'Repeat Customer'
                 THEN 1 ELSE 0 END
        ) * 100.0 / COUNT(*),
        2
    ) AS repeat_customer_percentage,

    SUM(total_orders) AS total_orders,

    ROUND(
        AVG(total_orders),
        2
    ) AS average_orders_per_customer

FROM customer_segments
GROUP BY customer_segment

ORDER BY
    CASE customer_segment
        WHEN 'High Value' THEN 1
        WHEN 'Medium Value' THEN 2
        WHEN 'Low Value' THEN 3
    END;
