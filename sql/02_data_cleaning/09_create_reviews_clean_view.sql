/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 09_create_reviews_clean_view.sql
PURPOSE  : Create a cleaned analytical view for customer reviews
SOURCE   : olist_ecommerce.olist_order_reviews_dataset
TARGET   : olist_analytics.vw_reviews_clean
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

CREATE OR REPLACE VIEW vw_reviews_clean AS
SELECT
    TRIM(review_id) AS review_id,
    TRIM(order_id) AS order_id,
    review_score,
    NULLIF(
        REGEXP_REPLACE(
            CONVERT(review_comment_title USING utf8mb4),
            '^[[:space:]]+|[[:space:]]+$',
            ''
        ),
        ''
    ) AS review_comment_title,

    NULLIF(
        REGEXP_REPLACE(
            CONVERT(review_comment_message USING utf8mb4),
            '^[[:space:]]+|[[:space:]]+$',
            ''
        ),
        ''
    ) AS review_comment_message,

    STR_TO_DATE(
        NULLIF(TRIM(review_creation_date), ''),
        '%Y-%m-%d %H:%i:%s'
    ) AS review_creation_date,

    STR_TO_DATE(
        NULLIF(TRIM(review_answer_timestamp), ''),
        '%Y-%m-%d %H:%i:%s'
    ) AS review_answer_timestamp

FROM olist_ecommerce.olist_order_reviews_dataset;
