
/*
===============================================================================
PROJECT  : Olist Brazilian E-commerce SQL Analysis
SCRIPT   : 09_review_analysis.sql
PURPOSE  : Analyze customer review scores and feedback
DBMS     : MySQL 8.0
===============================================================================
*/

USE olist_analytics;

SELECT
    review_score,
    COUNT(*) AS total_reviews,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS review_percentage
FROM vw_reviews_clean
WHERE review_score IS NOT NULL
GROUP BY review_score
ORDER BY review_score DESC;
