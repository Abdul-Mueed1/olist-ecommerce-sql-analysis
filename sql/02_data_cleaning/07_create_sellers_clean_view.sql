/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 07_create_sellers_clean_view.sql
PURPOSE  : Create a cleaned analytical view for sellers
SOURCE   : olist_ecommerce.olist_sellers_dataset
TARGET   : olist_analytics.vw_sellers_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

CREATE OR REPLACE VIEW vw_sellers_clean AS
SELECT
    TRIM(seller_id) AS seller_id,
    TRIM(seller_zip_code_prefix) AS seller_zip_code_prefix,
    TRIM(seller_city) AS seller_city,
    UPPER(TRIM(seller_state)) AS seller_state

FROM olist_ecommerce.olist_sellers_dataset;
