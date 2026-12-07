/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 01_revenue_overview.sql
PURPOSE  : Analyze overall payment revenue and transaction metrics
SOURCE   : olist_analytics.vw_payments_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    COUNT(*) AS total_payment_records,
    COUNT(DISTINCT order_id) AS total_orders_with_payments,
    SUM(payment_value) AS total_payment_revenue,
    ROUND(AVG(payment_value), 2) AS average_payment_value,
    MIN(payment_value) AS minimum_payment_value,
    MAX(payment_value) AS maximum_payment_value

FROM vw_payments_clean;
