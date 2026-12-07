
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 12_business_performance_summary.sql
PURPOSE  : Generate an overall business KPI summary
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    (SELECT COUNT(*)
     FROM vw_orders_clean) AS total_orders,

    (SELECT COUNT(DISTINCT customer_unique_id)
     FROM vw_customers_clean) AS total_customers,

    (SELECT COUNT(*)
     FROM vw_sellers_clean) AS total_sellers,

    (SELECT COUNT(*)
     FROM vw_orders_clean
     WHERE order_status = 'delivered') AS delivered_orders,

    (SELECT COUNT(*)
     FROM vw_orders_clean
     WHERE order_status = 'canceled') AS canceled_orders,

    (SELECT ROUND(SUM(payment_value), 2)
     FROM vw_payments_clean) AS total_payment_revenue,

    (SELECT ROUND(AVG(payment_value), 2)
     FROM vw_payments_clean) AS average_payment_record_value,

    (SELECT ROUND(AVG(review_score), 2)
     FROM vw_reviews_clean
     WHERE review_score IS NOT NULL) AS average_review_score;
