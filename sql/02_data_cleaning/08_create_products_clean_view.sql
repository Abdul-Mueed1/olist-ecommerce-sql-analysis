/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 08_create_products_clean_view.sql
PURPOSE  : Create a cleaned analytical view for products
SOURCE   : olist_ecommerce.olist_products_dataset
TARGET  : olist_analytics.vw_products_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

CREATE OR REPLACE VIEW vw_products_clean AS
SELECT
    TRIM(product_id) AS product_id,
    NULLIF(TRIM(product_category_name), '') AS product_category_name,
    product_name_lenght,
    product_description_lenght,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm

FROM olist_ecommerce.olist_products_dataset;
