/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 02_inspect_source_schema.sql
PURPOSE  : Inspect source table columns and data types
SOURCE   : olist_ecommerce
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_ecommerce;

-- Inspect columns, data types, and nullability of all source tables.
SELECT
    TABLE_NAME,
    ORDINAL_POSITION,
    COLUMN_NAME,
    DATA_TYPE,
    COLUMN_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'olist_ecommerce'
  AND TABLE_NAME IN (
      'olist_customers_dataset',
      'olist_geolocation_dataset',
      'olist_order_items_dataset',
      'olist_order_payments_dataset',
      'olist_order_reviews_dataset',
      'olist_orders_dataset',
      'olist_products_dataset',
      'olist_sellers_dataset'
  )
ORDER BY
    TABLE_NAME,
    ORDINAL_POSITION;
