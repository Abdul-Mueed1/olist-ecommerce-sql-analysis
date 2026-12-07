
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
PHASE    : 03 - Analytical Views
SCRIPT   : 11_customer_value_distribution.sql
PURPOSE  : Analyze customer lifetime payment value distribution
DBMS     : MySQL 8.0
===============================================================================
*/

CREATE OR REPLACE VIEW olist_analytics.vw_customer_value_distribution AS

WITH order_payment_totals AS
(
    SELECT
        order_id,
        SUM(payment_value) AS order_payment_total

    FROM olist_analytics.vw_payments_clean

    GROUP BY
        order_id
),

customer_lifetime_value AS
(
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(p.order_payment_total) AS lifetime_payment_value

    FROM olist_analytics.vw_customers_clean AS c

    INNER JOIN olist_analytics.vw_orders_clean AS o
        ON c.customer_id = o.customer_id

    INNER JOIN order_payment_totals AS p
        ON o.order_id = p.order_id

    WHERE c.customer_unique_id IS NOT NULL

    GROUP BY
        c.customer_unique_id
)

SELECT
    CASE
        WHEN lifetime_payment_value < 100
            THEN 'Low Value'
        WHEN lifetime_payment_value < 500
            THEN 'Medium Value'
        ELSE 'High Value'
    END AS customer_value_category,

    COUNT(*) AS total_customers,
    SUM(total_orders) AS total_orders,
    ROUND(SUM(lifetime_payment_value), 2) AS total_lifetime_value,
    ROUND(AVG(lifetime_payment_value), 2) AS average_lifetime_value

FROM customer_lifetime_value

GROUP BY
    customer_value_category;
