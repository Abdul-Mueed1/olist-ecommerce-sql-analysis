
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
PHASE    : 03 - Analytical Views
SCRIPT   : 01_order_status_summary.sql
PURPOSE  : Create an order status summary for business reporting
DBMS     : MySQL 8.0
===============================================================================
*/

CREATE OR REPLACE VIEW olist_analytics.vw_order_status_summary AS

SELECT
    order_status,
    COUNT(*) AS total_orders

FROM olist_analytics.vw_orders_clean

GROUP BY
    order_status;
