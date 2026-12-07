
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 07_customer_rfm_analysis.sql
PURPOSE  : Customer segmentation using RFM analysis
CONCEPTS : CTE, DATEDIFF(), NTILE(), Window Functions
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH order_payments AS (
    SELECT
        order_id,
        SUM(payment_value) AS order_payment_total
    FROM vw_payments_clean
    GROUP BY order_id
),

reference_date AS (
    SELECT
        MAX(order_purchase_timestamp) AS analysis_date
    FROM vw_orders_clean
),

customer_metrics AS (
    SELECT
        c.customer_unique_id,

        DATEDIFF(
            r.analysis_date,
            MAX(o.order_purchase_timestamp)
        ) AS recency_days,

        COUNT(DISTINCT o.order_id) AS frequency,

        ROUND(
            SUM(COALESCE(p.order_payment_total, 0)),
            2
        ) AS monetary

    FROM vw_customers_clean c
    INNER JOIN vw_orders_clean o
        ON c.customer_id = o.customer_id
    CROSS JOIN reference_date r
    LEFT JOIN order_payments p
        ON o.order_id = p.order_id

    WHERE c.customer_unique_id IS NOT NULL
      AND o.order_purchase_timestamp IS NOT NULL

    GROUP BY
        c.customer_unique_id,
        r.analysis_date
),

rfm_scores AS (
    SELECT
        customer_unique_id,
        recency_days,
        frequency,
        monetary,

        NTILE(5) OVER (
            ORDER BY recency_days DESC
        ) AS recency_score,

        NTILE(5) OVER (
            ORDER BY frequency ASC
        ) AS frequency_score,

        NTILE(5) OVER (
            ORDER BY monetary ASC
        ) AS monetary_score

    FROM customer_metrics
)

SELECT
    customer_unique_id,
    recency_days,
    frequency,
    monetary,
    recency_score,
    frequency_score,
    monetary_score,

    CONCAT(
        recency_score,
        frequency_score,
        monetary_score
    ) AS rfm_score,

    recency_score
        + frequency_score
        + monetary_score AS total_rfm_score

FROM rfm_scores
ORDER BY
    total_rfm_score DESC,
    monetary DESC
LIMIT 20;
