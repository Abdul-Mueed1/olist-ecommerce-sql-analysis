/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 10_create_geolocation_clean_view.sql
PURPOSE  : Create a cleaned analytical view for geolocation
SOURCE   : olist_ecommerce.olist_geolocation_dataset
TARGET   : olist_analytics.vw_geolocation_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

CREATE OR REPLACE VIEW vw_geolocation_clean AS
SELECT
    LPAD(TRIM(CAST(geolocation_zip_code_prefix AS CHAR)), 5, '0')
        AS geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    LOWER(TRIM(geolocation_city)) AS geolocation_city,
    UPPER(TRIM(geolocation_state)) AS geolocation_state

FROM olist_ecommerce.olist_geolocation_dataset;
