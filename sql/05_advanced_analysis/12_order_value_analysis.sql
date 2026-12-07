
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 12_order_value_analysis.sql
PURPOSE  : Analyze order value and spending distribution
CONCEPTS : CTE, SUM(), AVG(), ROW_NUMBER(), CASE, GROUP BY
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH order_values AS (
    SELECT
        order_id,
        SUM(payment_value) AS order_value
    FROM vw_payments_clean
    GROUP BY order_id
),

ranked_orders AS (
    SELECT
        order_id,
        order_value,

        ROW_NUMBER() OVER (
            ORDER BY order_value
        ) AS row_asc,

        ROW_NUMBER() OVER (
            ORDER BY order_value DESC
        ) AS row_desc,

        COUNT(*) OVER () AS total_orders

    FROM order_values
),

order_summary AS (
    SELECT
        COUNT(*) AS total_orders,
        ROUND(AVG(order_value), 2) AS average_order_value,
        ROUND(MIN(order_value), 2) AS minimum_order_value,
        ROUND(MAX(order_value), 2) AS maximum_order_value,

        ROUND(
            AVG(
                CASE
                    WHEN row_asc IN (
                        FLOOR((total_orders + 1) / 2),
                        FLOOR((total_orders + 2) / 2)
                    )
                    THEN order_value
                END
            ),
            2
        ) AS median_order_value

    FROM ranked_orders
),

order_segments AS (
    SELECT
        CASE
            WHEN order_value < 100 THEN 'Low Value'
            WHEN order_value < 500 THEN 'Medium Value'
            ELSE 'High Value'
        END AS order_category

    FROM order_values
)

SELECT
    'Overall Order Summary' AS analysis_type,
    total_orders,
    average_order_value,
    minimum_order_value,
    maximum_order_value,
    median_order_value,
    NULL AS order_category,
    NULL AS category_orders,
    NULL AS category_percentage
FROM order_summary

UNION ALL

SELECT
    'Order Value Distribution' AS analysis_type,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    order_category,
    COUNT(*),
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM order_values),
        2
    )
FROM order_segments
GROUP BY order_category

ORDER BY analysis_type, order_category;
