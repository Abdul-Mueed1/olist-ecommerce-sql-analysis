
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 11_delivery_delay_analysis.sql
PURPOSE  : Identify orders with the highest delivery delays
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    order_id,
    order_purchase_timestamp,
    order_estimated_delivery_date,
    order_delivered_customer_date,

    DATEDIFF(
        order_delivered_customer_date,
        order_estimated_delivery_date
    ) AS delay_days

FROM vw_orders_clean

WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
  AND order_delivered_customer_date > order_estimated_delivery_date

ORDER BY delay_days DESC

LIMIT 20;
