
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 19_customer_lifetime_value_analysis.sql
PURPOSE  : Calculate customer lifetime payment value
CONCEPTS : CTE, JOIN, GROUP BY, SUM, AVG, RANK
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

customer_lifetime_value AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders,
        ROUND(SUM(p.order_payment_total), 2) AS lifetime_payment_value,
        ROUND(AVG(p.order_payment_total), 2) AS average_order_value
    FROM vw_customers_clean c
    INNER JOIN vw_orders_clean o
        ON c.customer_id = o.customer_id
    INNER JOIN order_payment_totals p
        ON o.order_id = p.order_id
    WHERE c.customer_unique_id IS NOT NULL
    GROUP BY c.customer_unique_id
),

customer_rankings AS (
    SELECT
        customer_unique_id,
        total_orders,
        lifetime_payment_value,
        average_order_value,

        RANK() OVER (
            ORDER BY lifetime_payment_value DESC
        ) AS lifetime_value_rank

    FROM customer_lifetime_value
)

SELECT
    customer_unique_id,
    total_orders,
    lifetime_payment_value,
    average_order_value,
    lifetime_value_rank
FROM customer_rankings
ORDER BY lifetime_value_rank
LIMIT 20;
