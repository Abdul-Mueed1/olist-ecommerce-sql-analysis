
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 10_customer_cohort_analysis.sql
PURPOSE  : Analyze monthly customer retention using cohort analysis
CONCEPTS : CTE, MIN(), DATE_FORMAT(), TIMESTAMPDIFF(), COUNT(DISTINCT)
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH customer_first_purchase AS (
    SELECT
        c.customer_unique_id,
        MIN(o.order_purchase_timestamp) AS first_purchase_date
    FROM vw_customers_clean c
    INNER JOIN vw_orders_clean o
        ON c.customer_id = o.customer_id
    WHERE c.customer_unique_id IS NOT NULL
      AND o.order_purchase_timestamp IS NOT NULL
    GROUP BY c.customer_unique_id
),

customer_cohorts AS (
    SELECT
        customer_unique_id,
        DATE_FORMAT(first_purchase_date, '%Y-%m') AS cohort_month
    FROM customer_first_purchase
),

customer_activity AS (
    SELECT DISTINCT
        c.customer_unique_id,
        cc.cohort_month,
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS activity_month,

        TIMESTAMPDIFF(
            MONTH,
            STR_TO_DATE(
                CONCAT(cc.cohort_month, '-01'),
                '%Y-%m-%d'
            ),
            STR_TO_DATE(
                DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m-01'),
                '%Y-%m-%d'
            )
        ) AS cohort_index

    FROM vw_customers_clean c
    INNER JOIN vw_orders_clean o
        ON c.customer_id = o.customer_id
    INNER JOIN customer_cohorts cc
        ON c.customer_unique_id = cc.customer_unique_id

    WHERE o.order_purchase_timestamp IS NOT NULL
)

SELECT
    cohort_month,
    cohort_index,
    COUNT(DISTINCT customer_unique_id) AS active_customers

FROM customer_activity

GROUP BY
    cohort_month,
    cohort_index

ORDER BY
    cohort_month,
    cohort_index;
