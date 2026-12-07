/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 04_create_order_items_clean_view.sql
PURPOSE  : Create a cleaned analytical view for order items
SOURCE   : olist_ecommerce.olist_order_items_dataset
TARGET   : olist_analytics.vw_order_items_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

CREATE OR REPLACE VIEW vw_order_items_clean AS
SELECT
    order_id,
    order_item_id,
    product_id,
    seller_id,

    STR_TO_DATE(
        NULLIF(TRIM(shipping_limit_date), ''),
        '%Y-%m-%d %H:%i:%s'
    ) AS shipping_limit_date,

    CAST(price AS DECIMAL(12,2)) AS price,
    CAST(freight_value AS DECIMAL(12,2)) AS freight_value

FROM olist_ecommerce.olist_order_items_dataset;
