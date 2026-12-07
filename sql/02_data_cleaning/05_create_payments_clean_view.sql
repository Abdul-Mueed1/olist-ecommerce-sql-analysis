/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 05_create_payments_clean_view.sql
PURPOSE  : Create a cleaned analytical view for payments
SOURCE   : olist_ecommerce.olist_order_payments_dataset
TARGET   : olist_analytics.vw_payments_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

CREATE OR REPLACE VIEW vw_payments_clean AS
SELECT
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    CAST(payment_value AS DECIMAL(12,2)) AS payment_value

FROM olist_ecommerce.olist_order_payments_dataset;
