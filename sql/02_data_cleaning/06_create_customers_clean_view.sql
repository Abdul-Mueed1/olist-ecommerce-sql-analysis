/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 06_create_customers_clean_view.sql
PURPOSE  : Create a cleaned analytical view for customers
SOURCE   : olist_ecommerce.olist_customers_dataset
TARGET   : olist_analytics.vw_customers_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

CREATE OR REPLACE VIEW vw_customers_clean AS
SELECT
    TRIM(customer_id) AS customer_id,
    TRIM(customer_unique_id) AS customer_unique_id,
    TRIM(customer_zip_code_prefix) AS customer_zip_code_prefix,
    TRIM(customer_city) AS customer_city,
    UPPER(TRIM(customer_state)) AS customer_state

FROM olist_ecommerce.olist_customers_dataset;
