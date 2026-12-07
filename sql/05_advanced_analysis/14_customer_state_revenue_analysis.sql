
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 14_customer_state_revenue_analysis.sql
PURPOSE  : Analyze customer payment revenue by Brazilian state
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

customer_order_revenue AS (
    SELECT
        c.customer_unique_id,
        c.customer_state,
        o.order_id,
        p.order_payment_total
    FROM vw_customers_clean c
    INNER JOIN vw_orders_clean o
        ON c.customer_id = o.customer_id
    INNER JOIN order_payment_totals p
        ON o.order_id = p.order_id
    WHERE c.customer_state IS NOT NULL
),

state_revenue AS (
    SELECT
        customer_state,
        COUNT(DISTINCT customer_unique_id) AS total_customers,
        COUNT(DISTINCT order_id) AS total_orders,
        ROUND(SUM(order_payment_total), 2) AS total_payment_revenue,
        ROUND(AVG(order_payment_total), 2) AS average_order_value
    FROM customer_order_revenue
    GROUP BY customer_state
)

SELECT
    customer_state,
    total_customers,
    total_orders,
    total_payment_revenue,
    average_order_value,
    RANK() OVER (
        ORDER BY total_payment_revenue DESC
    ) AS revenue_rank
FROM state_revenue
ORDER BY revenue_rank;
