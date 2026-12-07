
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 13_payment_installment_analysis.sql
PURPOSE  : Analyze customer payment installment behavior
CONCEPTS : CTE, GROUP BY, COUNT, SUM, AVG
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH order_installments AS (
    SELECT
        order_id,
        MAX(payment_installments) AS payment_installments,
        SUM(payment_value) AS order_payment_total
    FROM vw_payments_clean
    GROUP BY order_id
)

SELECT
    payment_installments,
    COUNT(*) AS total_orders,
    ROUND(SUM(order_payment_total), 2) AS total_payment_value,
    ROUND(AVG(order_payment_total), 2) AS average_order_value,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS order_percentage

FROM order_installments

GROUP BY payment_installments
ORDER BY payment_installments;
