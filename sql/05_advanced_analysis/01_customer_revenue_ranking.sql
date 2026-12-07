
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 01_customer_revenue_ranking.sql
PURPOSE  : Rank customers by total payment value
CONCEPTS : CTE, GROUP BY, RANK(), DENSE_RANK()
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH order_payments AS (
    SELECT
        order_id,
        SUM(payment_value) AS order_total_payment
    FROM vw_payments_clean
    GROUP BY order_id
),

customer_revenue AS (
    SELECT
        c.customer_unique_id,
        SUM(p.order_total_payment) AS total_spending
    FROM vw_customers_clean c
    INNER JOIN vw_orders_clean o
        ON c.customer_id = o.customer_id
    INNER JOIN order_payments p
        ON o.order_id = p.order_id
    WHERE c.customer_unique_id IS NOT NULL
    GROUP BY c.customer_unique_id
),

customer_rankings AS (
    SELECT
        customer_unique_id,
        ROUND(total_spending, 2) AS total_spending,

        RANK() OVER (
            ORDER BY total_spending DESC
        ) AS spending_rank,

        DENSE_RANK() OVER (
            ORDER BY total_spending DESC
        ) AS dense_spending_rank

    FROM customer_revenue
)

SELECT *
FROM customer_rankings
ORDER BY spending_rank
LIMIT 20;
