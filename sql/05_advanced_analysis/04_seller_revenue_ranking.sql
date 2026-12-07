/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 04_seller_revenue_ranking.sql
PURPOSE  : Rank sellers by total product revenue
CONCEPTS : CTE, RANK(), DENSE_RANK(), ORDER BY, LIMIT
SOURCE   : olist_analytics.vw_seller_performance
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH seller_rankings AS (
    SELECT
        seller_id,
        total_orders,
        total_items_sold,
        total_product_revenue,
        average_item_price,

        RANK() OVER (
            ORDER BY total_product_revenue DESC
        ) AS revenue_rank,

        DENSE_RANK() OVER (
            ORDER BY total_product_revenue DESC
        ) AS dense_revenue_rank

    FROM vw_seller_performance
)

SELECT
    seller_id,
    total_orders,
    total_items_sold,
    ROUND(total_product_revenue, 2) AS total_product_revenue,
    ROUND(average_item_price, 2) AS average_item_price,
    revenue_rank,
    dense_revenue_rank

FROM seller_rankings
ORDER BY revenue_rank
LIMIT 20;