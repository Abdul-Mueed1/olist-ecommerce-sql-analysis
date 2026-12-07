
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 18_monthly_customer_acquisition.sql
PURPOSE  : Analyze monthly acquisition of new customers
CONCEPTS : CTE, MIN(), DATE_FORMAT(), JOIN, GROUP BY, RANK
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

order_payment_totals AS (
    SELECT
        order_id,
        SUM(payment_value) AS order_payment_total
    FROM vw_payments_clean
    GROUP BY order_id
),

new_customer_orders AS (
    SELECT
        c.customer_unique_id,
        c.customer_id,
        o.order_id,
        f.first_purchase_date,
        COALESCE(p.order_payment_total, 0) AS order_payment_total
    FROM customer_first_purchase f
    INNER JOIN vw_customers_clean c
        ON f.customer_unique_id = c.customer_unique_id
    INNER JOIN vw_orders_clean o
        ON c.customer_id = o.customer_id
       AND o.order_purchase_timestamp = f.first_purchase_date
    LEFT JOIN order_payment_totals p
        ON o.order_id = p.order_id
),

monthly_acquisition AS (
    SELECT
        DATE_FORMAT(first_purchase_date, '%Y-%m') AS acquisition_month,
        COUNT(DISTINCT customer_unique_id) AS new_customers,
        COUNT(DISTINCT order_id) AS first_purchase_orders,
        ROUND(SUM(order_payment_total), 2) AS first_purchase_payment_value,
        ROUND(AVG(order_payment_total), 2) AS average_first_order_value
    FROM new_customer_orders
    GROUP BY DATE_FORMAT(first_purchase_date, '%Y-%m')
)

SELECT
    acquisition_month,
    new_customers,
    first_purchase_orders,
    first_purchase_payment_value,
    average_first_order_value,
    RANK() OVER (
        ORDER BY new_customers DESC
    ) AS acquisition_rank
FROM monthly_acquisition
ORDER BY acquisition_month;
