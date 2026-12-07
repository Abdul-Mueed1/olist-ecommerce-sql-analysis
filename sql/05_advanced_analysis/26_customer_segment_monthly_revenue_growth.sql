
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 26_customer_segment_monthly_revenue_growth.sql
PURPOSE  : Calculate monthly revenue growth by customer segment
CONCEPTS : CTE, CASE, LAG, Window Functions, DATE_FORMAT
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

monthly_segment_revenue AS (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS revenue_month,
        s.customer_segment,
        SUM(p.order_payment_total) AS total_payment_value
    FROM vw_orders_clean o
    INNER JOIN vw_customers_clean c
        ON o.customer_id = c.customer_id
    INNER JOIN customer_segments s
        ON c.customer_unique_id = s.customer_unique_id
    INNER JOIN order_payment_totals p
        ON o.order_id = p.order_id
    WHERE o.order_purchase_timestamp IS NOT NULL
    GROUP BY
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m'),
        s.customer_segment
),

revenue_growth AS (
    SELECT
        revenue_month,
        customer_segment,
        total_payment_value,

        LAG(total_payment_value) OVER (
            PARTITION BY customer_segment
            ORDER BY revenue_month
        ) AS previous_month_revenue

    FROM monthly_segment_revenue
)

SELECT
    revenue_month,
    customer_segment,

    ROUND(total_payment_value, 2) AS current_month_revenue,

    ROUND(previous_month_revenue, 2) AS previous_month_revenue,

    ROUND(
        total_payment_value - previous_month_revenue,
        2
    ) AS revenue_change,

    ROUND(
        (total_payment_value - previous_month_revenue)
        * 100.0 / NULLIF(previous_month_revenue, 0),
        2
    ) AS revenue_growth_percentage

FROM revenue_growth

ORDER BY
    revenue_month,
    CASE customer_segment
        WHEN 'High Value' THEN 1
        WHEN 'Medium Value' THEN 2
        WHEN 'Low Value' THEN 3
    END;
