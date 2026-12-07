
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
PHASE    : 03 - Analytical Views
SCRIPT   : 06_review_score_summary.sql
PURPOSE  : Summarize customer review scores
DBMS     : MySQL 8.0
===============================================================================
*/

CREATE OR REPLACE VIEW olist_analytics.vw_review_score_summary AS

SELECT
    review_score,
    COUNT(*) AS total_reviews,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS review_percentage

FROM olist_analytics.vw_reviews_clean

WHERE review_score IS NOT NULL

GROUP BY
    review_score;
