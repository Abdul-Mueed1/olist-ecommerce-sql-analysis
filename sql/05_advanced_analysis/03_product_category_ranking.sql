
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 03_product_category_ranking.sql
PURPOSE  : Rank product categories by total sales revenue
CONCEPTS : CTE, GROUP BY, RANK(), DENSE_RANK()
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

WITH category_revenue AS (
    SELECT
        COALESCE(p.product_category_name, 'Unknown') AS product_category,
        COUNT(*) AS total_items_sold,
        COUNT(DISTINCT oi.order_id) AS total_orders,
        SUM(oi.price) AS total_revenue
    FROM vw_order_items_clean oi
    INNER JOIN vw_products_clean p
        ON oi.product_id = p.product_id
    INNER JOIN vw_orders_clean o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY COALESCE(p.product_category_name, 'Unknown')
),

category_rankings AS (
    SELECT
        product_category,
        total_items_sold,
        total_orders,
        ROUND(total_revenue, 2) AS total_revenue,

        RANK() OVER (
            ORDER BY total_revenue DESC
        ) AS revenue_rank,

        DENSE_RANK() OVER (
            ORDER BY total_revenue DESC
        ) AS dense_revenue_rank

    FROM category_revenue
)

SELECT *
FROM category_rankings
ORDER BY revenue_rank;
